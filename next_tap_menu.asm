; Entry in RAM2, either directly from the NEX header or by USR 49088.
next_basic_start:
        di
        IFNDEF next_single
        ld (next_load_tap.basic_sp+1),sp
        ENDIF
        ld sp,stack
        db #ED,#91,#56,46       ; save the system variables before Sarah runs
        ld hl,#5B00
        ld de,#C000
        ld bc,#500
        ldir
        db #ED,#91,#56,42       ; low half of NEX bank 21
        db #ED,#91,#53,32       ; keep BASIC page 11 intact
        ld hl,#C000
        ld de,#6000
        ld bc,#2000
        ldir
        jp next_start

; NextZXOS M_EXECCMD takes a zero-terminated command without the leading dot.
; Keep command and return path in RAM2 while the loader owns upper memory.
next_load_nex:
        call set_3_5mhz
        ld hl,.command
        ld de,next_tap_command
        ld bc,.end-.command
        ldir
        ld hl,exp_name
        ld b,128                ; NEXLOAD v14 copies only 127 bytes
.copy:  ld a,(hl)
        or a
        jr z,.run
        dec b
        jp z,esx_launch_error
        cp 128
        jp nc,esx_launch_error
        cp ":"
        jp z,esx_launch_error
        cp 34
        jp z,esx_launch_error
        cp 32
        jp c,esx_launch_error
        ld (de),a
        inc hl
        inc de
        jr .copy
.run:
        ld (de),a
        ld iy,#5C3A
        ld ix,next_tap_command
        di
        ld bc,#7FFD
        ld a,16                 ; RAM0 instead of Sarah's physical bank 20
        out (c),a
        ld (#5B5C),a
        db #ED,#91,#53,11
        rst 8
        db #8F                  ; M_EXECCMD
        jr nc,.returned
        ld (esx_last_error),a
        push hl
        pop ix                  ; custom error lives in dot-command memory
        ld de,next_tap_command
        ld b,1
        rst 8
        db #93                  ; M_GETERR, at most 32 bytes
        ld hl,next_tap_command
        ld b,32
.text:  ld a,(hl)
        and 127
        cp 32
        jr c,.endtext
        cp 127
        jr z,.endtext
        cp (hl)
        ld (hl),a
        inc hl
        jr nz,.endtext
        djnz .text
.endtext:
        ld (hl),0
        scf
.returned:
        db #ED,#91,#53,32
        di
        ld ix,flag1
        jr c,.failed
        jp next_launch_return
.failed:
        pop af
        call PAGE128
        ld de,.error
        call print_ez1
        ld de,next_tap_command
        call PRINT
        ld hl,exp_name+55
        ld (hl),0
        ld de,exp_name
        call print_ez2
        call akey
        call clear_edit_zone
        xor a
        ret
.error db "NEXLOAD error ",0
.command db "nexload "         ; v14 passes quotes literally to F_OPEN
.end:

; Browser's secondary TAP action. The command must survive LOAD replacing BASIC.
next_load_tap:
        call set_3_5mhz
        di
        ld hl,.prefix
        ld de,next_tap_command
        ld bc,.suffix-.prefix
        ldir
        ld hl,exp_name
.name:  ld a,(hl)
        or a
        jr z,.end
        cp 34
        jp z,esx_launch_error
        ldi
        jr .name
.end:   ld hl,.suffix
        ld bc,.limit-.suffix
        ldir
        IFDEF next_single
        ; LOAD may clear the screen and reuse BASIC workspace. Keep the
        ; second line beside the saved system variables in private page 46.
        ld hl,#4000
        ld de,#4001
        ld bc,#1AFF
        ld (hl),0
        ldir
        db #ED,#91,#56,46
        ld hl,next_tap_command
        ld de,#4000
        ld bc,.runline-.prefix
        ldir
        ld de,#C500
        ld bc,.runlen
        ldir
        ELSE
        db #ED,#91,#56,46
        ENDIF
        ld hl,#C000
        ld de,#5B00
        ld bc,#500
        ldir
        db #ED,#91,#53,11
        ld bc,#DFFD
        xor a
        out (c),a
        ld bc,#1FFD
        ld a,4
        out (c),a
        ld (#5B67),a
        ld bc,#7FFD
        IFDEF next_single
        xor a                   ; IDE_BASIC requires ROM2 + RAM0
        ELSE
        ld a,16
        ENDIF
        out (c),a
        ld (#5B5C),a
        ld iy,#5C3A
        IFDEF next_single
        ; Native NEX has no USR caller. RAM0 was kept free by next_ram_banks.
        ; Match CLEAR 65367 in the working BAS loader. Set a real error
        ; frame instead of relying on the discarded .nexload caller.
        ld hl,65367
        ld (#5CB2),hl
        ld sp,#FF50             ; just below RAMTOP, like CLEAR 65367
        ld hl,.report
        push hl
        ld (#5C3D),sp           ; ERR_SP
        ld a,#FF
        ld (#5C3A),a            ; ERR_NR
        ELSE
.basic_sp:
        ld sp,0
        ENDIF
        IFDEF next_single
        ld hl,#4000
        xor a
        im 1
        ei
        call #01C0
        ld a,(#5C3A)
        cp #FF
        ld a,"L"
        jr nz,.show
        di
        db #ED,#91,#56,46
        ld hl,#C500
        ld de,#4000
        ld bc,.runlen
        ldir
        db #ED,#91,#56,0        ; restore RAM0 before using the BASIC stack
        ld hl,#4000
        xor a
        ei
        call #01C0
        ld a,"R"
        jr .show
        ELSE
        ld hl,next_tap_command
        exx
        ld de,#01C0             ; IDE_BASIC, command in HL'
        ld c,0
        im 1
        ei
        rst 8
        db #94                  ; M_P3DOS
        ENDIF
        IFDEF next_single
.report:
        ld a,"E"
.show:  ld (.message),a
        di
        ld bc,#7FFD
        ld a,16                 ; ROM3 font for the error report
        out (c),a
        ld (#5B5C),a
        ld sp,#EF00
        ld a,2
        out (#FE),a
        ld hl,#5800
        ld (hl),#47
        ld de,#5801
        ld bc,31
        ldir
        ld de,#4000
        ld hl,.message
.print: ld a,(hl)
        or a
        jr z,.code
        inc hl
        push hl
        call .glyph
        pop hl
        jr .print
.code:  ld a,(#5C3A)
        rrca
        rrca
        rrca
        rrca
        call .hex
        ld a,(#5C3A)
        call .hex
        inc e
        ld a,(#5C46)            ; PPC: last BASIC line, hexadecimal
        call .byte
        ld a,(#5C45)
        call .byte
.stop:  jr .stop
.byte:  push af
        rrca
        rrca
        rrca
        rrca
        call .hex
        pop af
.hex:   and 15
        cp 10
        jr c,.digit
        add a,7
.digit: add a,"0"
.glyph: ld h,0
        ld l,a
        add hl,hl
        add hl,hl
        add hl,hl
        ld bc,#3C00
        add hl,bc
        ld b,8
.row:   ld a,(hl)
        ld (de),a
        inc hl
        inc d
        djnz .row
        ld d,#40
        inc e
        ret
.message db "R TAP BASIC CODE=",0
        ELSE
        ret
        ENDIF
.prefix:
        db #EF,34,"c:/nextzxos/tapload.bas",34
        IFDEF next_single
        db 13
        ELSE
        db ":"
        ENDIF
.runline db #F1,"f$=",34
.suffix db 34,":",#F1,"adj=1",14,0,0,1,0,0,":",#EC,"1",14,0,0,1,0,0,13
.limit:
.runlen equ .limit-.runline+255
; Scratch space below the directory history, including a full 255-byte name.
next_tap_command equ dir_list_start-(next_load_tap.limit-next_load_tap.prefix+255)
