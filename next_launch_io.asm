; NextZXOS TAP handoff below #C000.
next_load_tap:
        call set_3_5mhz
        ld iy,#5C3A
        ld b,0
        ld ix,exp_name
        ld a,(DefaultDrive)
        rst 8
        db M_TAPEIN
        jp c,esx_launch_error
        ; A NEX runs outside BASIC. Leave bank6 before BASIC takes over;
        ; synchronise real 128K paging and its OS shadow (MMU alone is not enough).
        di
        ld bc,#7FFD
        ld a,16
        out (c),a
        ld (#5B5C),a
        im 1
        xor a
        ei                      ; ROM tape/BASIC code requires frame interrupts
        rst 8
        db M_AUTOLOAD
        jp esx_launch_error
