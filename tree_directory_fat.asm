; ESXDOS/Next: vytvareni nove slozky v aktualnim adresari.
; Pokud jmeno existuje, vybrat jiny nazev. Zadny vstup do existujici slozky.
tree_local_save:
        call GetSetDrive
        ld ix,tree_local_path
        ld a,(DefaultDrive)
        IFDEF next_dot
        call dot_getcwd_api
        ELSE
        push ix
        pop hl
        rst 8
        db #A8
        ENDIF
        ld ix,flag1
        ret c
        ld a,(tree_local_path)
        cp "/"
        ret z
        cp #5C
        ret z
        ld a,(tree_local_path+1)
        cp ":"
        ret z
        scf
        ret

tree_local_new:
        IFDEF zx_next
        call next_local_name_bank
        call next_unique_name_bank ; zachovat i dlouhe jmeno pri kolizi
        ELSE
        ld hl,INPBUFF
        ld de,exp_name
        ld b,8
.name:  ld a,(hl)
        or a
        jr z,.end_name
        inc hl
        cp "-"
        jr z,.store
        cp "_"
        jr z,.store
        cp "0"
        jr c,.replace
        cp "9"+1
        jr c,.store
        cp "A"
        jr c,.replace
        cp "Z"+1
        jr c,.store
        cp "a"
        jr c,.replace
        cp "z"+1
        jr c,.store
.replace:
        ld a,"_"
.store: ld (de),a
        inc de
        djnz .name
.end_name:
        xor a
        ld (de),a
        ENDIF
        ld hl,0
        ld (tree_candidate),hl
.mkdir: ld a,(DefaultDrive)
        ld ix,exp_name
        IFDEF next_dot
        call dot_mkdir_api
        ELSE
        push ix
        pop hl
        rst 8
        db #AA
        ENDIF
        ld ix,flag1
        jr nc,.enter
        cp 18                   ; EEXIST: nikdy nepouzit obsazene jmeno
        jr nz,.error
        ld hl,(tree_candidate)
        inc hl
        ld a,h
        or l
        jr z,.error
        ld (tree_candidate),hl
        ld de,exp_name
        ld a,(de)
        or a
        jr z,.short
        inc de
        ld a,(de)
        or a
        jr z,.short
        inc de
        ld a,(de)
        or a
        jr nz,.number
.short: ld a,"_"
        ld (de),a
        inc de
        ld a,e
        cp low(exp_name+3)
        jr nz,.short
.number:
        ld de,exp_name+3
        set 7,(ix+0)
        call HL2ASCII_00000
        xor a
        ld (de),a
        jr .mkdir
.enter: ld ix,exp_name
        jr tree_local_chdir
.error: scf
        ret

tree_local_parent:
        ld ix,tree_parent_path
        jr tree_local_chdir
tree_local_restore_disk:
        ld ix,tree_local_path
tree_local_chdir:
        ld a,(DefaultDrive)
        IFDEF next_dot
        call dot_chdir_api
        ELSE
        push ix
        pop hl
        rst 8
        db #A9
        ENDIF
        ld ix,flag1
        ret
tree_parent_path db "..",0
