; Next adapter below #C000. Logical 128K layout stays unchanged.
; Physical bank7 belongs to NextZXOS disk workspace: logical7 uses bank8.
next_page128:
        and 7
        or 16
        ld (PAGE128_STATE),a
        push bc
        push af
        and 7
        cp 7
        jr nz,.bank
        inc a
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
        ld bc,#1FFD
        ld a,4
        out (c),a
        ld bc,#7FFD
        ld a,16
        out (c),a               ; normal ROM3, screen5, RAM0
        ld (#5B5C),a            ; BANKM used by NextZXOS
        ld a,4
        ld (#5B67),a            ; BANK678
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
