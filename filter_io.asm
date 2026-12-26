; Pevna RAM: pristup k adresarovym bankam, navrat vzdy do banky 6.
; Bit 0 = oznaceni, bit 1 = skryto filtrem. Ostatni bity zachovany.
filter_enabled db 0              ; 0: bez kontrol bitu, take pri prepocitani
filter_candidate_hidden:
        ld a,(filter_enabled)
        or a
        ret z
.check: ld hl,(next_item_addr)
        ld de,(next_item_page)
        call DIR128_MAP_DE
        call DIR128_INC_HL
        call DIR128_INC_HL
        bit 1,(hl)
        ret
filter_candidate_map:
        ld hl,(next_item_addr)
        ld de,(next_item_page)
        jp DIR128_MAP_DE

; A=0 zobrazit, A<>0 skryt; OUT A=bit oznaceni viditelne polozky.
filter_set_item:
        push af
        call DIR128_CUR_ATTR_HL
        pop af
        or a
        jr z,.visible
        set 1,(hl)
        res 0,(hl)              ; skryte polozky nesmeji zustat oznacene
        res 2,(hl)
        jr .done
.visible:
        res 1,(hl)
.done:  ld a,(hl)
        and 1
        jp find_next_bank_return

filter_edit_key:
        ld c,10
        jr filter_key
filter_dirs_key:
        ld c,11
        jr filter_key
filter_files_key:
        ld c,12
filter_key:
        call menu_bank_call
        ld a,b
        or c
        jp z,key_loop
        push bc
        call clear_edit_zone
        call print_dir_files_items
        call print_dir_menu
        pop bc
        dec bc
        ld a,b
        or c
        jr z,.first
        ld hl,(cur_item_addr)
        call dir_move3
        jp key_loop
.first:
        call dir_move1
        jp key_loop
