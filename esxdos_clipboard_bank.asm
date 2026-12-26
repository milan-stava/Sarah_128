; Bob Fossil Browser _CLP v1.00/1.01, system drive /tmp/clip.tmp.
; Format: operation 1 (copy), absolute local path + 8.3 name, NUL.
; C=0 manual input, 1 open file and prepared FTP name, 2 cancel.
; Read only: leave the clipboard and current working directory intact.
esx_clipboard_upload_bank:
        ld a,'$'
        ld b,FA_READ
        ld ix,esx_clipboard_path
        rst 8
        db F_OPEN
        jp c,.manual
        push af                 ; clipboard handle, not file_handle
        ld ix,INPBUFF
        ld bc,256
        rst 8
        db F_READ
        pop de                  ; D = clipboard handle
        push af
        push bc
        ld a,d
        rst 8
        db F_CLOSE
        pop bc
        ld ix,flag1
        jp c,.close_failed
        pop af
        jp c,.manual
        ld a,b
        or a
        jp nz,.manual           ; buffer filled, record possibly truncated
        ld a,c
        cp 4
        jp c,.manual
        ld hl,INPBUFF
        ld a,(hl)
        cp 1                   ; copy only, never cut
        jp nz,.manual
        inc hl
        ld a,(hl)
        cp '/'
        jp nz,.manual
        ld d,h
        ld e,l
        dec c
.scan:  ld a,(hl)
        or a
        jr z,.end
        cp 32
        jp c,.manual
        cp ':'
        jr z,.manual
        cp '*'
        jr z,.manual
        cp '?'
        jr z,.manual
        cp #5C
        jr z,.manual
        inc hl
        cp '/'
        jr nz,.next
        ld d,h
        ld e,l                 ; last component starts here
.next:  dec c
        jr nz,.scan
        jr .manual              ; no terminator within actual read length
.end:   dec c
        jp nz,.manual           ; only one record, no trailing bytes
        push hl                 ; end of full path
        or a
        sbc hl,de
        ld a,h
        or a
        jr nz,.bad_name
        ld a,l
        dec a
        cp 12
        jr nc,.bad_name
        ld c,l
        ld b,0
        ld (fuf6+1),bc
        ex de,hl
        ld de,exp_name
        inc bc                  ; include NUL in local/FTP basename
        ldir
        pop hl
        ; Show the last 63 characters of the path, always including filename.
        ld de,63
        or a
        sbc hl,de
        ld de,INPBUFF+1
        or a
        sbc hl,de
        jr c,.show
        add hl,de
        ex de,hl
.show:  push de
        ld de,esx_clipboard_prompt
        call print_ez1
        pop de
        call print_ez2
.key:   call KEYSCAN
        cp 'y'
        jr z,.open
        cp 'n'
        jr z,.manual_clear
        cp 'b'
        jr z,.cancel
        cp 1
        jr z,.cancel
        cp 7
        jr nz,.key
.cancel:
        call clear_edit_zone
        ld c,2
        ret
.manual_clear:
        call clear_edit_zone
.manual:
        ld ix,flag1
        ld c,0
        ret
.close_failed:
        pop af
        jr .manual
.bad_name:
        pop hl
        jr .manual
.open:  call GetSetDrive         ; NMI may have changed the current drive
        ld a,(DefaultDrive)
        ld b,FA_READ
        ld ix,INPBUFF+1          ; open absolute path, FTP gets basename only
        rst 8
        db F_OPEN
        ld ix,flag1
        jr c,.missing
        ld (file_handle),a
        call clear_inp_buf
        ld hl,exp_name
        ld de,INPBUFF
        ld bc,(fuf6+1)
        ldir
        ld c,1
        ret
.missing:
        ld c,14
        jp error_handler

esx_clipboard_path db "/tmp/clip.tmp",0
esx_clipboard_prompt db "Clipboard: Y-upload N-manual B-cancel",0
