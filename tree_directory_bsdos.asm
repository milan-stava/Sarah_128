; BS-DOS 308: cislovane adresare, rodic je bajt #05 hlavicky adresare.
; GETCST #12, SETDIR #14, KOLKOX #18, GETSUB/OWSUB, CREATX/ERASEX.
; Vsechny chyby vraceji carry podle rozhrani spolecneho tree walkeru.
tree_local_save:
        ld a,getcst
        call bsdos
        ld (tree_local_path),de
        ld (tree_local_path+2),hl
        jp tree_bsd_result

tree_local_new:
        ld a,getcst
        call bsdos
        jp nc,tree_bsd_error
        ld a,d
        ld (tree_parent_id),a
        ld a,1
.probe: ld (tree_candidate),a
        call tree_bsd_setdir
        ret c
        ld a,#18                ; KOLKOX: DE=0 znamena neexistujici adresar
        call bsdos
        jp nc,tree_bsd_error
        ld a,d
        or e
        jr z,.free
        ld a,(tree_candidate)
        inc a
        jr nz,.probe
        jp tree_bsd_error
.free:  ld hl,header
        ld de,header+1
        ld bc,31
        ld (hl),0
        ldir
        ld a,#80
        ld (ident),a
        ld ix,header
        ld a,creatx             ; radds/radnew zalozi i prazdny adresar
        call bsdos
        jp nc,tree_bsd_error
        push hl                 ; cislo docasneho nuloveho souboru
        call tree_bsd_header
        jr c,.failed
        ld a,(tree_parent_id)
        ld (header+5),a
        ld hl,INPBUFF
        ld de,header+6
        ld b,26                 ; jmeno adresare v hlavicce +6 az +31
.name:  ld a,b
        cp 6
        jr c,.read
        ld (tree_bsd_suffix),de ; konec jmena, nejvyse po 20 znacich
.read:  ld a,(hl)
        or a
        jr z,.pad
        ld (de),a
        inc hl
        inc de
        djnz .name
        jr .check
.pad:   ld a,32
        ld (de),a
        inc de
        djnz .pad
.check:
        ld hl,0
        ld (tree_candidate),hl
.unique:
        ld hl,header+6
        ld a,#1A                ; SEADX: jmeno adresare na aktualnim disku
        call bsdos
        jr nc,.failed
        jr nz,.rename
        ld hl,(tree_candidate)
        inc hl
        ld a,h
        or l
        jr z,.failed
        ld (tree_candidate),hl
        ld de,(tree_bsd_suffix)
        ld a,"_"
        ld (de),a
        inc de
        ld ix,flag1
        set 7,(ix+0)
        call HL2ASCII_00000
        jr .unique
.rename:
        ld ix,header
        ld hl,0
        ld a,owsub
        call bsdos
        jr nc,.failed
        pop bc
        ld a,b
        or c
        jr z,tree_bsd_error     ; BC=0 by smazalo cely adresar
        ld a,erasex
        call bsdos
        jr tree_bsd_result
.failed:
        pop hl
        jr tree_bsd_error

tree_local_parent:
        call tree_bsd_header
        ret c
        ld a,(header+5)
        jr tree_bsd_setdir
tree_local_restore_disk:
        ld a,(tree_local_path+1)
        call tree_bsd_setdir
        ret c
        ld bc,(tree_local_path+2)
        ld a,#15
        call bsdos
        jr tree_bsd_result
tree_bsd_header:
        ld bc,0
        ld ix,header
        ld a,getsub
        call bsdos
        jr nc,tree_bsd_error
        jr z,tree_bsd_error
        ld ix,flag1
        or a
        ret
tree_bsd_setdir:
        ld e,a
        ld a,#14
        call bsdos
tree_bsd_result:
        ld ix,flag1
        ccf
        ret
tree_bsd_error:
        ld ix,flag1
        scf
        ret
