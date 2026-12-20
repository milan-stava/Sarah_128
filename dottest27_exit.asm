; The native .run handoff, as verified for snapshots in DOTTEST26.
choose_direct:
        ld hl,direct_name
        ld de,direct_stub
        ld bc,direct_stub_end-direct_stub
exit_launch:
        ld (exit_filename),hl
        ld (stub_source),de
        ld (stub_size),bc
        rst #08
        db #8D                  ; M_GETHANDLE
        jr c,.no_handle
        rst #08
        db #9B                  ; M_FCLOSE
        jr nc,.no_handle
        cp 13                   ; no open handle for small DOT
        jr z,.no_handle
        scf
        ret
.no_handle:
        ld sp,(#5C3D)           ; actual BASIC ERR_SP
        ld iy,#5C3A
        ld bc,(stub_size)
        ld hl,64
        add hl,bc
        ld b,h
        ld c,l
        rst #18
        dw #0030                ; BC_SPACES, DE = new workspace
        push de
        ld hl,(stub_source)
        ld bc,(stub_size)
        ldir
        push de
        pop ix
        ld hl,(exit_filename)
.copy:  ld a,(hl)
        ld (de),a
        inc hl
        inc de
        or a
        jr nz,.copy
        pop hl
        rst #20                 ; close DOT context and jump to stub

bas_stub:
        ld a,"*"
        rst #08
        db #90                  ; M_AUTOLOAD from disk
        ld b,0
        rst #08
        db #93                  ; BASIC error report
bas_stub_end:

direct_stub:
        ld a,"*"
        ld b,0
        rst #08
        db #8B                  ; M_TAPEIN, IX = actual TAP name
        jr c,.error
        xor a
        rst #08
        db #90                  ; M_AUTOLOAD from attached TAP
.error: ld b,0
        rst #08
        db #93
direct_stub_end:
direct_name db 'AMAUR128.TAP',0
exit_filename dw 0
stub_source dw 0
stub_size dw 0
