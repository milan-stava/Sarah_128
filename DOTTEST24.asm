; DOTTEST24 - reconstructed from the user-tested 364-byte binary.
; SjASMPlus, ORG #2000. Build: sjasmplus DOTTEST24.asm
; Output is deliberately named differently from the tested original.
; Requires empty NextBASIC program (NEW). Not a general-purpose safe loader.
; All addresses and instruction forms preserve the original binary layout.
        DEVICE ZXSPECTRUM48
        ORG #2000
PROG    EQU #5C53
VARS    EQU #5C4B
NEWPPC  EQU #5C42
NSPPC   EQU #5C44
start:
        ld hl,menu
        call print
poll:   ld bc,#FBFE       ; Q W E R T row
        in a,(c)
        bit 0,a
        jr z,quit
        ld bc,#FBFE
        in a,(c)
        bit 4,a
        jr z,choose_tap
        ld bc,#FDFE       ; A S D F G row
        in a,(c)
        bit 1,a
        jr z,choose_sna
        ld bc,#FEFE       ; CAPS Z X C V row
        in a,(c)
        bit 1,a
        jr z,choose_z80
        jr poll
quit:   xor a             ; clear carry for successful DOT return
        ret
choose_tap:
        ld hl,tap_program
        ld (source+1),hl
        ld hl,tap_end-tap_program
        ld (room+1),hl
        ld (count+1),hl
        jr install
choose_sna:
        ld hl,sna_program
        ld (source+1),hl
        ld hl,sna_end-sna_program
        ld (room+1),hl
        ld (count+1),hl
        jr install
choose_z80:
        ld hl,z80_program
        ld (source+1),hl
        ld hl,z80_end-z80_program
        ld (room+1),hl
        ld (count+1),hl
        jr install        ; original JR +0 retained
install:
        ld hl,(PROG)
        ld de,(VARS)
        or a
        sbc hl,de
        jr nz,not_empty   ; refuse to replace an existing BASIC program
        ld hl,(PROG)
        push hl
        dec hl
room:   ld bc,0           ; patched with total program length
        rst #18           ; Next ROM call convention used by tested DOT
        dw #1655          ; MAKE_ROOM
        pop hl
        ld (PROG),hl
        push hl
        ex de,hl          ; destination = original PROG
source: ld hl,0           ; patched with selected template address
count:  ld bc,0           ; patched with total program length
        ldir
        ex de,hl          ; HL = first byte after copied program
        ld (VARS),hl
        pop hl
        ld hl,10
        ld (NEWPPC),hl    ; schedule BASIC line 10
        xor a
        ld (NSPPC),a      ; first statement
        xor a
        ret               ; interpreter takes over, no manual RUN
not_empty:
        ld hl,error_text
        call print
        xor a
        ret
print:  ld a,(hl)
        or a
        ret z
        inc hl
        push hl
        rst #10
        pop hl
        jr print
; BASIC line number big-endian, body length little-endian, includes #0D.
tap_program:
        db 0,10
        dw tap_line_end-tap_line
tap_line:
        db '.tapein ',34,'C:/AMAUR128.TAP',34,13
tap_line_end:
        db 0,20
        dw 3
        db #A3,#EF,13     ; SPECTRUM LOAD
tap_end:
sna_program:
        db 0,10
        dw sna_end-sna_line
sna_line:
        db #A3,34,'C:/wolf2004level2-KM.sna',34,13
sna_end:
z80_program:
        db 0,10
        dw z80_end-z80_line
z80_line:
        db #A3,34,'C:/GIHERO.Z80',34,13
z80_end:
menu:   db 13,'DOTTEST24',13,'T - AMAUR128.TAP',13
        db 'S - WOLF2004 SNA',13,'Z - GIHERO.Z80',13,'Q - EXIT',13,0
error_text:
        db 13,'PROGRAM NOT EMPTY. USE NEW FIRST.',13,0
end_dot:
        ASSERT install == #2061
        ASSERT print == #209F
        ASSERT tap_program == #20A8
        ASSERT sna_program == #20CD
        ASSERT z80_program == #20ED
        ASSERT menu == #2102
        ASSERT error_text == #2148
        ASSERT end_dot-start == 364
        SAVEBIN "dottest24-rebuilt",start,end_dot-start
