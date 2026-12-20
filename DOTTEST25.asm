; NextZXOS DOTTEST25: disk BASIC autoload through documented M_AUTOLOAD.
; Build: sjasmplus DOTTEST25.asm. Run in the directory containing the games.
; Each test creates its own BASIC file exclusively; existing files are safe.
        DEVICE ZXSPECTRUM48
        ORG #2000

start:
        ld hl,menu
        call print
poll:   ld bc,#FBFE
        in a,(c)
        bit 0,a                 ; Q
        jr z,quit
        bit 4,a                 ; T
        jr z,choose_tap
        ld bc,#FDFE
        in a,(c)
        bit 1,a                 ; S
        jr z,choose_sna
        IFDEF dottest27
        bit 2,a                 ; D - native direct TAP loader
        jp z,choose_direct
        ENDIF
        ld bc,#FEFE
        in a,(c)
        bit 1,a                 ; Z
        jr z,choose_z80
        ld bc,#7FFE
        in a,(c)
        bit 4,a                 ; B
        jr z,choose_basic
        jr poll
quit:   xor a
        ret

choose_tap:
        ld hl,tap_program
        ld bc,tap_end-tap_program
        ld de,tap_file
        jr prepare
choose_sna:
        ld hl,sna_program
        ld bc,sna_end-sna_program
        ld de,sna_file
        jr prepare
choose_z80:
        ld hl,z80_program
        ld bc,z80_end-z80_program
        ld de,z80_file
        jr prepare
choose_basic:
        ld hl,basic_program
        ld bc,basic_end-basic_program
        ld de,basic_file

prepare:
        ld (filename),de
        ld (header_length),bc
        ld (header_variables),bc
        ld de,file_data
        ldir
        ex de,hl
        ld de,file_header
        or a
        sbc hl,de
        ld (header_size),hl
        ld (file_size),hl
        ld hl,file_header
        ld b,127
        xor a
.checksum:
        add a,(hl)
        inc hl
        djnz .checksum
        ld (hl),a

        ld hl,(filename)
        ld a,"*"
        ld b,#06                ; F_WRITE | F_CREATE_NEW
        rst #08
        db #9A                  ; F_OPEN
        ld hl,error_open
        jp c,report
        ld (handle),a
        ld hl,file_header
        ld bc,(file_size)
        rst #08
        db #9E                  ; F_WRITE
        jr c,write_error
        ld hl,(file_size)
        or a
        sbc hl,bc
        jr nz,short_write
        ld a,(handle)
        rst #08
        db #9B                  ; F_CLOSE before M_AUTOLOAD
        ld hl,error_close
        jr c,report
        ld hl,loading
        call print
        IFDEF dottest27
        ld hl,(filename)
        ld de,bas_stub
        ld bc,bas_stub_end-bas_stub
        jp exit_launch
        ELSE
        ld hl,(filename)
        ld a,"*"
        ld iy,#5C3A
        rst #08
        db #90                  ; M_AUTOLOAD: loads BASIC incl. autostart
        ld hl,error_load        ; successful call never returns
        jr report
        ENDIF

short_write:
        ld a,#FF
write_error:
        push af
        ld a,(handle)
        rst #08
        db #9B
        jr c,.closed
        ld hl,(filename)
        ld a,"*"
        rst #08
        db #AD                  ; only delete our own incomplete file
.closed:
        pop af
        ld hl,error_write
report:
        push af
        call print
        pop af
        push af
        rrca
        rrca
        rrca
        rrca
        call hex
        pop af
        call hex
        ld a,13
        rst #10
        xor a
        ret
hex:    and 15
        add a,"0"
        cp "9"+1
        jr c,.digit
        add a,7
.digit: rst #10
        ret
print:  ld a,(hl)
        or a
        ret z
        inc hl
        push hl
        rst #10
        pop hl
        jr print

; Reference templates, using the current directory rather than C:/.
tap_program:
        db 0,10
        dw tap_line_end-tap_line
tap_line:
        db '.tapein ',34,'AMAUR128.TAP',34,13
tap_line_end:
        db 0,20
        dw 3
        db #A3,#EF,13
tap_end:
sna_program:
        db 0,10
        dw sna_end-sna_line
sna_line:
        db #A3,34,'wolf2004level2-KM.sna',34,13
sna_end:
z80_program:
        db 0,10
        dw z80_end-z80_line
z80_line:
        db #A3,34,'GIHERO.Z80',34,13
z80_end:
basic_program:
        db 0,10
        dw basic_end-basic_line
basic_line:
        db #F5,34,'DOT25 AUTOSTART OK',34,13
basic_end:

        IFDEF dottest27
menu:   db 13,'DOTTEST27 - clean DOT exit',13
        db 'D - native TAP loader',13
        ELSE
menu:   db 13,'DOTTEST25 - disk autostart',13
        ENDIF
        db 'B - BASIC test',13,'T - AMAUR128.TAP',13
        db 'S - WOLF2004 SNA',13,'Z - GIHERO.Z80',13,'Q - EXIT',13,0
loading db 13,'M_AUTOLOAD...',13,0
error_open db 13,'OPEN error ',0
error_write db 13,'WRITE error ',0
error_close db 13,'CLOSE error ',0
error_load db 13,'AUTOLOAD returned ',0
        IFDEF dottest27
tap_file db 'DT27T.BAS',0
sna_file db 'DT27S.BAS',0
z80_file db 'DT27Z.BAS',0
basic_file db 'DT27B.BAS',0
        ELSE
tap_file db 'DT25T.BAS',0
sna_file db 'DT25S.BAS',0
z80_file db 'DT25Z.BAS',0
basic_file db 'DT25B.BAS',0
        ENDIF
filename dw 0
file_size dw 0
handle db 0

; Standard +3DOS BASIC header. The variable area is empty, the autostart
; line is 10, and the checksum includes the first 127 header bytes.
file_header:
        db 'PLUS3DOS',#1A,1,0
header_size dd 0
        db 0                    ; BASIC program
header_length dw 0
        dw 10
header_variables dw 0
        ds 127-($-file_header),0
        db 0
file_data:
        ds 64,0
        ASSERT tap_end-tap_program <= 64
        ASSERT sna_end-sna_program <= 64
        ASSERT z80_end-z80_program <= 64
        ASSERT basic_end-basic_program <= 64
        ASSERT file_data-file_header == 128
        IFDEF dottest27
        INCLUDE 'dottest27_exit.asm'
        ASSERT $ <= #4000
        SAVEBIN 'dottest27.dot',#2000,$-#2000
        ELSE
        ASSERT $ <= #4000
        SAVEBIN 'dottest25.dot',#2000,$-#2000
        ENDIF
