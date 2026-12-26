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

        IFDEF next_single
; Negativni kontrola: bez otevreni souboru v Sare, ocekavame rc_nofile.
next_snapshot_probe:
        ld hl,.missing
        ld de,next_tap_command
        ld bc,.end-.missing
        ldir
        jp next_load_snapshot.invoke
.missing db "SRNO7F3A.SNA",#FF
.end:

; Diagnostika IDE_SNAPLOAD. M_P3DOS s C=7 pouzije TSTACK sam.
; Vstup: exp_name je skutecne ulozene jmeno. Uspech se nevraci.
next_load_snapshot:
        call set_3_5mhz
        di
        ld hl,exp_name
        ld de,next_tap_command
.name:  ld a,(hl)
        or a
        jr z,.end
        ldi
        jr .name
.end:   ld a,#FF
        ld (de),a
.invoke:
        ld bc,#243B
        ld a,8
        out (c),a
        inc b
        in a,(c)
        ld (.restore+1),a
        or #80
        out (c),a
        xor a
        ld bc,#123B
        out (c),a
        db #ED,#91,#52,10
        db #ED,#91,#56,46
        call next_restore_os
        ; Po startu z NEX uz nelze vratit chybu do puvodniho BASICu.
        ; Vlastni ramec v pevne RAM rozlisi ERR_SP od navratu M_P3DOS.
        ld sp,stack
        ld hl,.basic_error
        push hl
        ld (#5C3D),sp
        ld a,#FF
        ld (#5C3A),a
        ld hl,next_tap_command
        exx
        ld de,#00FD
        ld c,7
        ld a,5
        out (#FE),a             ; azurovy okraj pred vstupem do OS
        xor a
        im 1
        ei
        rst 8
        db #94
        di                       ; DI ani LD nemeni A ani Carry
        ld (next_load_tap.status+1),a
        ld a,"0"
        jr nc,.saved
        inc a
.saved: ld (.carry),a
        ld hl,.message
        jr .report
.basic_error:
        di
        ld a,(#5C3A)
        ld (next_load_tap.status+1),a
        ld hl,.basic_message
.report:
        ld a,2
        out (#FE),a
        ld bc,#243B
        ld a,8
        out (c),a
        inc b
.restore:
        ld a,0
        out (c),a
        jp next_load_tap.display
.basic_message db "BASIC ERR=",0
.message db "SNAP C="
.carry db "0 A=",0
.message_end:
        ENDIF

; RAM2, SP pod #BFE0, MMU6=46. Obnovi ROM3/RAM5/RAM2/RAM0 pro M_P3DOS.
next_restore_os:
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
        ld a,16                 ; ROM3 + RAM0 before M_P3DOS
        out (c),a
        ld (#5B5C),a
        ld iy,#5C3A
        ret

; Browser's secondary TAP action. The command must survive LOAD replacing BASIC.
next_load_tap:
        call set_3_5mhz
        di
        IFDEF next_single
        ld a,#7F
        in a,(#FE)
        and 4                   ; M po downloadu zachova nabidku tapload.bas
        jr z,.menu
        call ftp_control_ready
        call nz,logoff_current
        di
        xor a
        ld bc,#123B
        out (c),a
        db #ED,#91,#52,10
        db #ED,#91,#56,46
        call next_restore_os
        ld ix,exp_name          ; skutecne lokalni ASCIIZ jmeno v RAM2
        ld a,"*"
        ld b,0
        im 1
        ei
        rst 8
        db M_TAPEIN
        ld hl,.mount_error
        jr c,.failed
        xor a
        rst 8
        db M_AUTOLOAD
        ld hl,.load_error
.failed:
        di
        ld (.status+1),a
        jp .display
.mount_error db "TAPEIN A=",0
.load_error db "AUTOLOAD A=",0
.menu:
        ENDIF
        ; NextZXOS 2.08 tapload.bas mounts the tape itself (line 750).
        ld hl,.prefix
        ld de,next_basic_line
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
        db #ED,#91,#56,46
        IFNDEF next_single
        ; Keep the second command safe while LOAD replaces the BASIC program.
        ld hl,next_basic_line+(.runline-.prefix)
        ld de,#C500
        ld bc,.limit-.runline+255
        ldir
        ENDIF
        call next_restore_os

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
        ld hl,next_basic_line
        exx
        ld de,#01C0
        ld c,0
        im 1
        ei
        rst 8
        db #94
        ld a,(#5C3A)
        cp #FF
        ld a,"L"
        jr nz,.show
        di
        db #ED,#91,#56,46
        ld hl,#C500
        ld de,next_basic_line
        ld bc,.limit-.runline+255
        ldir
        db #ED,#91,#56,0
        ld iy,#5C3A
        ENDIF
        ld hl,next_basic_line
        exx
        ld de,#01C0             ; IDE_BASIC, command in HL'
        ld c,0
        im 1
        ei
        rst 8
        db #94                  ; M_P3DOS
        ; LOAD replaces the caller's BASIC program. Returning to the old
        ; USR statement here can mask the original result with Statement lost.
        ld a,"R"
        jr .show
.report:
        ld a,"E"
.show:  ld (.message),a
        di
        ld a,(#5C3A)
        ld (.status+1),a
        ld hl,.message
.display:
        ld bc,#7FFD
        ld a,16                 ; ROM3 font for the error report
        out (c),a
        ld (#5B5C),a
        ld sp,#EF00
        ld a,2
        out (#FE),a
        push hl
        ld hl,#5800
        ld (hl),#47
        ld de,#5801
        ld bc,31
        ldir
        ld de,#4000
        pop hl
.print: ld a,(hl)
        or a
        jr z,.code
        inc hl
        push hl
        call .glyph
        pop hl
        jr .print
.code:
.status: ld a,0
        call .byte
        IFDEF next_single
        ld a,e
        cp 19                   ; pouze hlaska TAP BASIC obsahuje take PPC
        jr nz,.stop
        ENDIF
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
.prefix:
        db #EF,34,"c:/nextzxos/tapload.bas",34
        IFDEF next_single
        db ":"
        ELSE
        db 13
        ENDIF
.runline db #F1,"f$=",34
.suffix db 34,":",#F1,"adj=1",14,0,0,1,0,0,":",#EC,"1",14,0,0,1,0,0,13
.limit:

; Scratch space below the directory history, including a full 255-byte name.
next_tap_command equ dir_list_start-(next_load_tap.limit-next_load_tap.prefix+255)
        IFDEF next_single
next_basic_line equ next_tap_command
        ELSE
next_basic_line equ #4000       ; original paired loader tested with Amaurote
        ENDIF
