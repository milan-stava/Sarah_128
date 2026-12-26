; User's ESXDOS TAP/snapshot/TRD/SCL launch routines, isolated from BS-DOS.
; Entry: bank 6, successful download has left its actual local name in exp_name.
; All terminal ESXDOS calls run below #C000: the loader may change RAM paging.
esx_launch_bank:
        IFDEF zx_next
        IFDEF next_dot
        IFDEF dot_a2
        cp 3
        jr c,.prepare
        cp extension_nex
        jr nz,.disabled
.prepare:
        call dot_prepare_launch_api
        jp nc,next_exit_launch
        ld de,next_dot_path_error
        jr .notice
.disabled:
        ld de,next_dot_saved
.notice:
        ELSE
        ld de,next_dot_saved
        ENDIF
        call print_ez1
        call akey
        call clear_edit_zone
        jp next_launch_return
        IFDEF dot_a2
next_dot_saved db "Saved - format launch unavailable",0
next_dot_path_error db "Saved - cannot launch this file/path",0
        ELSE
next_dot_saved db "Saved - launch disabled in DOT A1",0
        ENDIF
        ELSE
        ; Only the standalone menu build launches snapshots directly.
        or a
        jp z,next_load_tap
        IFDEF next_single
        cp 3                    ; 1=Z80, 2=SNA
        jp c,next_load_snapshot
        ENDIF
        IFDEF next_tap_menu
        cp extension_nex
        jp z,next_load_nex
        ENDIF
        cp 5
        jp nc,esx_launch_error ; TRD/SCL require a separate TR-DOS personality
        ld hl,txt_adr_edit_zone1
        ld de,next_snapshot_saved
        call PRINTHL
        ld de,exp_name
        call print_ez2
        call akey
        call clear_edit_zone
        jp next_launch_return
next_snapshot_saved db "Snapshot saved. Open it in NextZXOS Browser.",0
        ENDIF
        ELSE
        or      a
        jp      z,esx_load_tap
        ld      hl,esx_snapload_text
        cp      5
        jr      c,.command
        ld      hl,esx_vdisk_text
.command:
        ld      de,INPBUFF
.prefix:
        ld      a,(hl)
        inc     hl
        or      a
        jr      z,.filename
        ld      (de),a
        inc     de
        jr      .prefix
.filename:
        ld      hl,exp_name
        ld      bc,13           ; full ASCIIZ 8.3 local name; no writes before it
        ldir
        ld      a,(item_extension)
        cp      5
        jp      nc,esx_load_trdscl
        jp      esx_load_snap
esx_snapload_text db "snapload ",0
esx_vdisk_text    db "vdisk 0 ",0
        ENDIF
