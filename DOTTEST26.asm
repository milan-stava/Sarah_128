; Isolated NextZXOS handoff test. The RST #20 sequence follows the native
; .run source (build/run-load.asm): close its own DOT handle, allocate BASIC
; workspace, copy a stub, leave DivMMC and launch from ordinary RAM.
; Existing DT25*.BAS files in the current directory are read only.
        DEVICE ZXSPECTRUM48
        ORG #2000

ERR_SP  equ #5C3D
BC_SPACES equ #0030

start:  ld hl,menu
        call print
poll:   ld bc,#FBFE
        in a,(c)
        bit 0,a
        jr z,quit
        bit 4,a
        jr z,choose_tap
        ld bc,#FDFE
        in a,(c)
        bit 1,a
        jr z,choose_sna
        ld bc,#FEFE
        in a,(c)
        bit 1,a
        jr z,choose_z80
        ld bc,#7FFE
        in a,(c)
        bit 4,a
        jr z,choose_basic
        bit 3,a
        jr z,choose_native
        jr poll
quit:   xor a
        ret

choose_tap:
        ld hl,tap_file
        jr choose_bas
choose_sna:
        ld hl,sna_file
        jr choose_bas
choose_z80:
        ld hl,z80_file
        jr choose_bas
choose_basic:
        ld hl,basic_file
choose_bas:
        ld de,bas_stub
        ld bc,bas_stub_end-bas_stub
        jr prepare
choose_native:
        ld hl,native_file
        ld de,snap_stub
        ld bc,snap_stub_end-snap_stub
prepare:
        ld (filename),hl
        ld (stub_source),de
        ld (stub_size),bc
        ; .run closes its own handle explicitly before exit via RST #20.
        rst #08
        db #8D
        jr c,.no_handle
        rst #08
        db #9B
        jr nc,.no_handle
        cp 13                   ; small DOT may have no live payload handle
        jr z,.no_handle
        scf
        ret
.no_handle:
        ld sp,(ERR_SP)
        ld iy,#5C3A
        ld bc,(stub_size)
        ld hl,64
        add hl,bc
        ld b,h
        ld c,l
        rst #18
        dw BC_SPACES            ; DE = first byte of BASIC workspace
        push de
        ld hl,(stub_source)
        ld bc,(stub_size)
        ldir
        push de
        pop ix                  ; filename immediately after relocated stub
        ld hl,(filename)
.copy:  ld a,(hl)
        ld (de),a
        inc hl
        inc de
        or a
        jr z,.exit_dot
        cp #FF
        jr nz,.copy
.exit_dot:
        pop hl
        rst #20                 ; native clean exit, HL = new PC

; Both stubs are position independent. IX is the relocated filename.
bas_stub:
        ld a,"*"
        rst #08
        db #90                  ; M_AUTOLOAD outside DOT, IX = filename
        ld b,0
        rst #08
        db #93                  ; M_GETERR: real BASIC error on failure
bas_stub_end:

snap_stub:
        push ix
        pop hl
        exx
        ld de,#00FD
        ld c,7
        rst #08
        db #94                  ; IDE_SNAPLOAD outside DOT
        ; Report the raw +3DOS error, without treating it as esxDOS.
        ld c,a
        push ix
        pop hl
        ld de,snap_code-snap_stub_end
        add hl,de
        ld b,2
.hex:   ld a,c
        rlca
        rlca
        rlca
        rlca
        ld c,a
        and 15
        add a,"0"
        cp "9"+1
        jr c,.digit
        add a,7
.digit: ld (hl),a
        inc hl
        djnz .hex
        dec hl
        set 7,(hl)
        push ix
        pop hl
        ld de,snap_message-snap_stub_end
        add hl,de
        push hl
        pop ix
        xor a
        ld b,0
        rst #08
        db #93                  ; BASIC error with our relocated message
snap_message db 'SNAPLOAD returned '
snap_code db '00'
snap_stub_end:

print:  ld a,(hl)
        or a
        ret z
        inc hl
        push hl
        rst #10
        pop hl
        jr print

menu:   db 13,'DOTTEST26 - exit DOT first',13
        db 'B/T/S/Z - DT25 BASIC files',13
        db 'N - native SNA',13,'Q - EXIT',13,0
tap_file db 'DT25T.BAS',0
sna_file db 'DT25S.BAS',0
z80_file db 'DT25Z.BAS',0
basic_file db 'DT25B.BAS',0
native_file db 'wolf2004level2-KM.sna',#FF
filename dw 0
stub_source dw 0
stub_size dw 0
        ASSERT $ <= #4000
        SAVEBIN 'dottest26.dot',#2000,$-#2000
