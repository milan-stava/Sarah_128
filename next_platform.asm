; Next adapter below #C000. Logical 128K layout stays unchanged.
; Keep directory and transfer buffers out of NextZXOS RAMdisk banks 1,3,4,6.
        IFDEF next_browser_direct
next_ram_banks:
        IFDEF next_tap_menu
        db 22,17,2,18,19,5,20,21 ; keep BASIC's bank 0 and stack intact
        ELSE
        db 0,17,2,18,19,5,20,21
        ENDIF
        ENDIF
next_page128:
        and 7
        or 16
        ld (PAGE128_STATE),a
        push bc
        push af
        and 7
        IFDEF next_browser_direct
        push hl
        ld c,a
        ld b,0
        ld hl,next_ram_banks
        add hl,bc
        ld a,(hl)
        pop hl
        ELSE
        cp 7
        jr nz,.bank
        inc a
        ENDIF
.bank   add a,a
        ld bc,#243B
        push af
        ld a,#56
        out (c),a
        inc b
        pop af
        out (c),a
        inc a
        push af
        dec b
        ld a,#57
        out (c),a
        inc b
        pop af
        out (c),a
        pop af
        pop bc
        ret

; Entered only after bootstrap copied #6000..#7FFF, preserving sysvars.
next_start:
        di
        ld bc,#123B
        xor a
        out (c),a               ; no Layer2 writes over the disk ROM
        IFDEF next_browser_direct
        ld bc,#DFFD
        out (c),a               ; clear high bank bits before selecting RAM0
        ENDIF
        ld bc,#1FFD
        ld a,4
        out (c),a
        ld bc,#7FFD
        ld a,16
        out (c),a               ; normal ROM3, screen5, RAM0
        ld (#5B5C),a            ; BANKM used by NextZXOS
        ld a,4
        ld (#5B67),a            ; BANK678
        IFDEF next_single
        ; Hold 1 at boot to test NextZXOS before any Sarah disk or FTP call.
        ld a,#F7
        in a,(#FE)
        and 1
        jp z,next_snapshot_probe
        ENDIF
        jp start_ldir


; Recovery for startup failures before the main loop is available.
next_exit:
        di
        ld bc,#243B
        ld a,2
        out (c),a
        inc b
        out (c),a
.wait   jr .wait

        IFDEF next_browser_direct
        ASSERT $ >= #8000
        INCLUDE "next_browser_direct.asm"
        IFDEF next_tap_menu
        INCLUDE "next_tap_menu.asm"
        ENDIF
        ENDIF
