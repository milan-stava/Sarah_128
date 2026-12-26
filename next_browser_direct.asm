; NextZXOS +3DOS API: ROM2, physical RAM7, fixed stack below #BFE0.
; Code, tables and saved state stay below #C000 while the OS owns RAM7.
next_browser_directory:
        ld de,.opening
        call print_ez2
        call set_3_5mhz
        di
        ld a,(PAGE128_STATE)
        push af
        db #ED,#91,#53,11       ; expose original NextBASIC page
        ld iy,#5C3A             ; ERR_NR system variable
        ; Clear extended bank bits from fixed RAM.
        ld bc,#DFFD
        xor a
        out (c),a
        ld bc,#7FFD
        ld a,7                  ; ROM2 with #1FFD=4, physical RAM7
        ld (#5B5C),a
        out (c),a
        ld hl,.filetypes
        ld de,.help
        xor a                   ; navigation only
        im 1
        ei
        call #01BA              ; IDE_BROWSER, Carry set on success
        di
        ld (.error_code),a
        ld a,0
        jr nc,.result
        inc a
.result:
        ld (.success),a
        xor a
        out (#FE),a             ; Sarah starts with a black border
        ld bc,#7FFD
        ld a,16
        ld (#5B5C),a
        out (c),a               ; restore ROM3 before using esxDOS
        db #ED,#91,#53,32       ; restore Sarah
        pop af
        call PAGE128
        ld ix,flag1
        call GetSetDrive         ; refresh the drive cached by Sarah
        ld ix,flag1
        call cls_4000
        call print_screen_layout
        call pws2               ; PWD jen pro platnou relaci a adresar
        ld c,24
        call menu_bank_call
        bit 0,(ix+1)
        call nz,resume_directory_screen.cached
        ld a,(.success)
        or a
        jr nz,.done
        ld a,(.error_code)
        ld (esx_last_error),a
        ld c,15
        call display_error
.done:  xor a
        ret
.filetypes db 2,"*:",#FF
.help db "Local folder for Sarah",13,"SPACE: Use current folder",#FF
.opening db "Opening local Browser...",0
.error_code db 0
.success db 0
