; SARAH DOT: prepare the local file while the application is mapped, then
; leave DOT via RST #20 after FTP cleanup and restoring NextZXOS. The TAP
; autostart follows DOTTEST27; snapshots follow DOTTEST26 and native .run.

; A = extension (0=TAP, 1=Z80, 2=SNA, 10=NEX). NC = ready for handoff.
; C = invalid name/drive, missing file or failure writing the TAP helper.
; Preserves IX; no BASIC program is modified before the terminal handoff.
dot_prepare_launch:
        push ix
        ld (launch_type),a
        cp 3
        jr c,.drive
        cp vdot.extension_nex
        jp nz,.bad
.drive: xor a
        rst 8
        db #89                  ; M_GETSETDRV
        di
        jp c,.bad
        and #F8
        ld b,a
        ld a,(vdot.DefaultDrive)
        and #F8
        cp b
        jp nz,.bad
        ld hl,vdot.exp_name      ; actual saved name after collision handling
        ld de,launch_name
        ld a,(hl)
        or a
        jp z,.bad
        ld b,0
.name:  ld a,(hl)
        or a
        jr z,.named
        cp 32
        jp c,.bad
        cp 127
        jp nc,.bad
        cp 34
        jp z,.bad
        cp ":"
        jr z,.bad
        cp "*"
        jr z,.bad
        cp "?"
        jr z,.bad
        cp "/"
        jr z,.bad
        cp #5C
        jr z,.bad
        ld (de),a
        inc hl
        inc de
        djnz .name
        jr .bad                 ; no NUL within 256 bytes
.named: xor a
        ld (de),a
        ld (launch_name_end),de
        ld hl,launch_name
        ld de,launch_stat
        ld a,"*"
        rst 8
        db #AC                  ; exact saved file must still exist
        di
        jr c,.bad
        ld a,(launch_type)
        or a
        jr z,.tap
        cp vdot.extension_nex
        jr z,.nex
        ld hl,(launch_name_end)
        ld (hl),#FF             ; IDE_SNAPLOAD terminator
        ld hl,launch_name
        ld de,launch_snap_stub
        ld bc,launch_snap_stub_end-launch_snap_stub
        jr .ready
.nex:   ld hl,(launch_name_end)
        ld de,launch_name
        or a
        sbc hl,de
        ld a,h
        or a
        jr nz,.bad
        bit 7,l                 ; NEXLOAD v14 accepts <=127 characters
        jr nz,.bad
        ld hl,launch_nex_command
        ld de,launch_nex_stub
        ld bc,launch_nex_stub_end-launch_nex_stub
        jr .ready
.tap:   call launch_make_basic
        jr c,.bad
        ld hl,launch_helper
        ld de,launch_bas_stub
        ld bc,launch_bas_stub_end-launch_bas_stub
.ready: ld (launch_arg),hl
        ld (launch_stub),de
        ld (launch_stub_size),bc
        pop ix
        or a
        ret
.bad:   pop ix
        scf
        ret

; The temporary BASIC lives beside the downloaded TAP. Exclusive creation
; protects existing files; line 5 removes this exact helper before running
; the original two verified lines. Up to 100 names if files are left over.
launch_make_basic:
        ld hl,launch_helper_digits
        ld (hl),"0"
        inc hl
        ld (hl),"0"
.open:  ld ix,launch_helper
        ld a,"*"
        ld b,#06                ; write + create new, never truncate
        call dot_open
        jr nc,.created
        cp 18                   ; esx_eexist
        jr nz,.fail
        ld hl,launch_helper_digits+1
        inc (hl)
        ld a,(hl)
        cp "9"+1
        jr c,.open
        ld (hl),"0"
        dec hl
        inc (hl)
        ld a,(hl)
        cp "9"+1
        jr c,.open
.fail:  scf
        ret
.created:
        ld (launch_file_handle),a
        ld hl,launch_helper
        ld de,launch_erase_name
        ld bc,launch_helper_end-launch_helper-1
        ldir
        ld hl,launch_name
        ld de,launch_tap_name
.copy:  ld a,(hl)
        or a
        jr z,.line_end
        ld (de),a
        inc hl
        inc de
        jr .copy
.line_end:
        ld a,34
        ld (de),a
        inc de
        ld a,13
        ld (de),a
        inc de
        push de
        ex de,hl
        ld de,launch_tap_line
        or a
        sbc hl,de
        ld (launch_tap_length),hl
        pop de
        ld hl,launch_tap_line2
        ld bc,launch_tap_line2_end-launch_tap_line2
        ldir
        ex de,hl
        ld de,launch_program
        or a
        sbc hl,de
        ld (launch_header_length),hl
        ld (launch_header_variables),hl
        ld de,128
        add hl,de
        ld (launch_header_size),hl
        ld (launch_file_size),hl
        ld hl,launch_header
        ld b,127
        xor a
.checksum:
        add a,(hl)
        inc hl
        djnz .checksum
        ld (hl),a
        ld ix,launch_header
        ld bc,(launch_file_size)
        ld a,(launch_file_handle)
        call dot_write
        jr c,.write_fail
        ld hl,(launch_file_size)
        or a
        sbc hl,bc
        jr nz,.write_fail
        ld a,(launch_file_handle)
        call dot_close
        ret
.write_fail:
        ld a,(launch_file_handle)
        call dot_close
        jp c,.fail
        ld ix,launch_helper
        ld a,"*"
        call dot_unlink         ; only delete the file we just created
        jp .fail

dot_finish_launch:
        ld a,1
        ld (launch_pending),a
        jp dot_finish

; Entered after restoring all original pages, screen, CPU and entry stack.
; Unlike ordinary RET, RST #20 leaves the large DOT file handle open, so
; close it explicitly. BC_SPACES and ERR_SP follow the native .run source.
dot_handoff:
        ld a,(payload_owned)
        or a
        jr nz,.get_handle
        ld a,(payload_handle)
        jr .close
.get_handle:
        rst #08
        db #8D
        jr c,.workspace
.close: rst #08
        db #9B
        ret c
.workspace:
        ld sp,(#5C3D)           ; real BASIC error stack
        ld iy,#5C3A
        ld bc,(launch_stub_size)
        ld hl,264               ; max 255-byte name + "nexload " + NUL
        add hl,bc
        ld b,h
        ld c,l
        rst #18
        dw #0030                ; BC_SPACES, DE = new BASIC workspace
        push de
        ld hl,(launch_stub)
        ld bc,(launch_stub_size)
        ldir
        push de
        pop ix                  ; parameter immediately after the stub
        ld hl,(launch_arg)
.copy:  ld a,(hl)
        ld (de),a
        inc hl
        inc de
        or a
        jr z,.exit
        cp #FF
        jr nz,.copy
.exit:  pop hl
        rst #20                 ; leave DOT / DivMMC, jump to RAM stub

; Position-independent terminal launchers, copied to ordinary RAM.
launch_bas_stub:
        ld a,"*"
        rst #08
        db #90                  ; M_AUTOLOAD (disk BASIC, auto-start line 5)
        ld b,0
        rst #08
        db #93                  ; M_GETERR, BASIC error if returned
launch_bas_stub_end:

launch_snap_stub:
        push ix
        pop hl
        exx
        ld de,#00FD
        ld c,7
        rst #08
        db #94                  ; IDE_SNAPLOAD, success never returns
        ; Format the raw +3DOS return code in our relocated error text.
        ld c,a
        push ix
        pop hl
        ld de,launch_snap_code-launch_snap_stub_end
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
        ld de,launch_snap_message-launch_snap_stub_end
        add hl,de
        push hl
        pop ix
        xor a
        ld b,0
        rst #08
        db #93
launch_snap_message db "SNAPLOAD returned "
launch_snap_code db "00"
launch_snap_stub_end:

launch_nex_stub:
        push ix
        pop hl
        rst #08
        db #8F                  ; M_EXECCMD, native .nexload outside DOT
        jr c,.error
        ; A successful NEX does not return. Report a normal BASIC exit if
        ; the command returned success without starting a program.
        rst #08
        db #FF
.error: ld b,0
        rst #08
        db #93
launch_nex_stub_end:

launch_type db 0
launch_pending db 0
launch_name_end dw 0
launch_arg dw 0
launch_stub dw 0
launch_stub_size dw 0
launch_stat ds 11,0
launch_nex_command db "nexload "
launch_name ds 256,0
launch_helper db "SARA"
launch_helper_digits db "00.BAS",0
launch_helper_end:
launch_file_handle db 0
launch_file_size dw 0

; +3DOS header with an empty variables area, auto-start at line 5.
launch_header:
        db "PLUS3DOS",#1A,1,0
launch_header_size dd 0
        db 0
launch_header_length dw 0
        dw 5
launch_header_variables dw 0
        ds 127-($-launch_header),0
        db 0
launch_program:
        db 0,5
        dw launch_erase_end-launch_erase_line
launch_erase_line:
        db #D2,34               ; ERASE "SARAxx.BAS"
launch_erase_name ds launch_helper_end-launch_helper-1,0
        db 34,13
launch_erase_end:
        db 0,10
launch_tap_length dw 0
launch_tap_line db ".tapein ",34
launch_tap_name ds 255+2+7,0
launch_tap_line2 db 0,20,3,0,#A3,#EF,13
launch_tap_line2_end:
        ASSERT launch_program-launch_header == 128
