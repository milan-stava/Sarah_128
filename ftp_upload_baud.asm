; Keep ordinary traffic at its configured baud. Only an active upload uses2304000.
; Saved byte is cleared BEFORE restoring, so a failed change cannot retry forever.
ftp_upload_baud_begin:
        IFDEF next_dot
        ld a,(ix+7)
        cp 12
        ret z                   ; already at 1152000
        cp 15
        ret nc                  ; no verified Next speed
        ld b,a
        ld a,(ix+8)
        cp 12
        ret c                   ; BIOS limit: keep verified speed
        ld a,b
        ld (ftp_upload_baud_saved),a
        ld a,12                 ; 1152000 Bd, even from a slower link
        jp ftp_upload_baud_change
        ELSE
        IFDEF zx_next
        ; BIOS Next nema get_baud a nepodporuje index15 (2304000).
        ; Zachovat rychlost overenou speed_management i pro upload.
        xor a
        ret
        ELSE
        ld      a,(ix+7)        ; last verified startup/upload UART index
        ld      (ftp_upload_baud_saved),a
        ld      a,15            ; speed_table index2304000
        jp      ftp_upload_baud_change
        ENDIF
        ENDIF

ftp_upload_baud_restore:
        ld      a,(ftp_upload_baud_saved)
        cp      #FF
        ret     z               ; also used by common download cleanup
        push    af
        ld      a,#FF
        ld      (ftp_upload_baud_saved),a
        bit     6,(ix+0)
        jr      z,.unknown      ; never send AT at an unverified UART
        pop     af
        jr      ftp_upload_baud_change
.unknown pop    af
        ret

ftp_upload_baud_change:
        push    af
        IFDEF next_dot
        ld      d,(ix+7)        ; verified at startup or after the last AT check
        ELSE
        call    find_out_speed  ; actual host UART: a previous partial change may have failed
        jr      nc,.known
        pop     af
        ld      c,32
        jp      error_handler
        ENDIF
.known  pop     af
        push    af
        IFDEF next_dot
        res     6,(ix+0)        ; do not issue commands at an uncertain baud
        ENDIF
        call    set_ud_speed_a  ; existing ESP change, host change, then AT verification
        IFDEF next_dot
        set     6,(ix+0)
        ENDIF
        pop     af
        ld      (ix+7),a
        xor     a
        ret

ftp_upload_baud_saved db #FF
