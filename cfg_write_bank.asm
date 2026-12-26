; Local transaction: write/close TMP first; old CFG -> BAK; TMP -> CFG.
; NC=success, C=failure. Failed promotion attempts rollback; BAK survives.
cfg_write_file:
        push ix
        push iy
        call cfg_write_transaction
        pop iy
        pop ix
        ret
cfg_write_transaction:
        call cfg_disk_write_tmp
        ret c
        ld hl,cfg_backup_name
        call cfg_disk_remove
        ret c
        ld hl,cfg_name
        ld de,cfg_backup_name
        call cfg_disk_rename
        ret c
        ld hl,cfg_tmp_name
        ld de,cfg_name
        call cfg_disk_rename
        ret nc
        ld hl,cfg_backup_name
        ld de,cfg_name
        call cfg_disk_rename
        scf
        ret

        IFNDEF bs_dos
cfg_disk_write_tmp:
        IFDEF next_dot
        ld a,"*"
        ELSE
        ld a,(DefaultDrive)
        ENDIF
        ld ix,cfg_tmp_name
        ld b,FA_OVERWRITE
        IFDEF next_dot
        call dot_open_api
        ELSE
        rst 8
        db F_OPEN
        ENDIF
        ret c
        ld (cfg_esx_handle),a
        ld ix,cfg_file_here
        ld bc,(cfg_write_len)
        IFDEF next_dot
        call dot_write_api
        ELSE
        rst 8
        db F_WRITE
        ENDIF
        jr c,.failed
        ld hl,(cfg_write_len)
        or a
        sbc hl,bc
        jr nz,.failed
        jp cfg_esx_close
.failed:
        call cfg_esx_close
        scf
        ret
cfg_disk_remove:
        push hl
        pop ix
        IFDEF next_dot
        ld a,"*"
        ELSE
        ld a,(DefaultDrive)
        ENDIF
        IFDEF next_dot
        call dot_unlink_api
        ELSE
        rst 8
        db F_UNLINK
        ENDIF
        ret nc
        cp 5                    ; ENOENT is the only tolerated failure
        ret z                   ; CP clears carry when A=5
        scf
        ret
cfg_disk_rename:
        push hl
        pop ix
        IFDEF next_dot
        ld a,"*"
        ELSE
        ld a,(DefaultDrive)
        ENDIF
        IFDEF next_dot
        call dot_rename_api
        ELSE
        rst 8
        db #B0                  ; F_RENAME: IX=old name, DE=new name
        ENDIF
        ret
        IFDEF next_dot
cfg_tmp_name db "C:/SYS/SARAH/SARAH.TMP",0
cfg_backup_name db "C:/SYS/SARAH/SARAH.BAK",0
        ELSE
cfg_tmp_name db "sara.tmp",0
cfg_backup_name db "sara.bak",0
        ENDIF
        ELSE
cfg_disk_write_tmp:
        ld hl,cfg_tmp_name
        call cfg_disk_remove
        ret c
        ld hl,header
        ld de,header+1
        ld bc,31
        ld (hl),0
        ldir
        ld a,#80
        ld (ident),a
        ld a,3
        ld (ftyp),a
        ld hl,(cfg_write_len)
        ld (flen),hl
        ld (blen),hl
        ld hl,cfg_tmp_name
        ld de,fname
        ld bc,10
        ldir
        ld ix,header
        ld a,creatx
        call bsdos
        ccf
        ret c
        ld (cfg_disk_number),hl
        ld hl,(cfg_write_len)
        ld de,1023
        add hl,de
        ld a,h
        rrca
        rrca
        and #3F
        ld e,a
        ld hl,(cfg_disk_number)
        ld bc,0
        ld ix,cfg_file_here
        ld a,savex
        call bsdos
        ccf
        ret c
        ld bc,(cfg_disk_number)
        ld ix,header
        ld a,getsub
        call bsdos
        ccf
        ret c
        ld a,#B0
        ld (ident),a
        ld hl,(cfg_disk_number)
        ld ix,header
        ld a,owsub
        call bsdos
        ccf
        ret
; Existing BS-DOS lookup uses ten-character padded filenames.
cfg_disk_find:
        ld e,#FF
        ld a,seasx
        call bsdos
        jr nc,.error
        jr nz,.missing
        ld a,getcst
        call bsdos
        jr nc,.error
        ccf
        ret
.missing:
        xor a
        scf
        ret
.error: ld a,1
        scf
        ret
cfg_disk_remove:
        call cfg_disk_find
        jr c,.absent
        ld b,h
        ld c,l
        ld a,erasex
        call bsdos
        ccf
        ret
.absent:
        or a
        ret z
        scf
        ret
cfg_disk_rename:
        push de
        call cfg_disk_find
        pop de
        ret c
        ld (cfg_disk_number),hl
        push de
        ld b,h
        ld c,l
        ld ix,header
        ld a,getsub
        call bsdos
        pop hl
        ccf
        ret c
        ld de,fname
        ld bc,10
        ldir
        ld hl,(cfg_disk_number)
        ld ix,header
        ld a,owsub
        call bsdos
        ccf
        ret
cfg_disk_number dw 0
cfg_tmp_name db "sara.tmp  "
cfg_backup_name db "sara.bak  "
        ENDIF
