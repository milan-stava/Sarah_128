; Filtr v bance 6. Meni AF/BC/DE/HL, IX/IY zachovava.
; Maska je glob celeho jmena (*, ?), ASCII bez rozliseni velikosti pismen.
; Adresar se nekopiruje; viditelnost urcuje bit 1 atributu kazde polozky.
filter_edit_bank:
        ld (filter_action),a    ; 10=maska, 11=adresare, 12=soubory
        bit 0,(ix+1)
        jp z,filter_cancel
        call filter_supported
        jr nz,.unsupported
        ld a,(filter_action)
        cp 10
        jr z,.mask
        bit 3,(ix+1)            ; NLST nema typ; nedelat domnele rozdeleni
        jr nz,.unsupported
        sub 10
        ld hl,filter_type
        cp (hl)
        jr nz,.type
        xor a
.type:  ld (hl),a
        jr .apply
.mask:  ld de,filter_prompt
        call print_ez1
        ld de,filter_mask
        ld c,31
        ld a,6                 ; zluta vyzva i vstup
        call input_colour_bank
        cp 4                    ; BREAK; prazdny ENTER naopak filtr vypina
        jp z,filter_cancel
        ld de,filter_mask
        ld a,b
        or c
        jr z,.empty
        ldir
.empty: xor a
        ld (de),a
.apply: ld hl,(cur_item_addr)
        push hl
        ld hl,(cur_item_addr_page)
        push hl
        call filter_apply_bank
        pop de
        pop hl
        ld bc,1
        ld a,(filter_enabled)
        or a
        jr nz,.reset
        ld (cur_item_addr),hl
        ld (cur_item_addr_page),de
        inc bc                  ; vypnuty filtr: zachovat fyzickou polozku
.reset:
        ld hl,dir_list_start    ; stara poradi historie po zmene filtru neplati
        ld (dir_list_pointer),hl
        ld hl,0
        ld (dir_restore_item),hl
        ret
.unsupported:
        ld de,filter_unavailable
        call print_ez1
        call akey1
filter_cancel:
        call clear_edit_zone
        ld bc,0
        ret

; Z = zkraceny LIST nebo NLST; plny LIST nema parser nazvu.
filter_supported:
        ld a,(flag_dir)
        and 10
        cp 2
        jr z,.no
        xor a
        ret
.no:    inc a
        ret

; Pri kazdem novem adresari i pri zmene masky. Pruchod zahrnuje skryte
; polozky. Pocty jsou pouze za viditelne, synteticke .. se nepocita.
filter_apply_bank:
        call filter_supported
        ret nz
        ld a,(filter_mask)
        ld hl,filter_type
        or (hl)
        ld hl,filter_applied
        ld e,a
        or (hl)
        ret z                   ; vypnuty filtr nezpomaluje bezne nacteni
        ld (hl),e
        ld a,55                 ; zluty PAPER, stejne misto jako cyan Wi-Fi bod
        ld (23295),a
        call item_position_reset_bank
        ld hl,0
        ld (item_file_count),hl
        ld (dir_counter),hl
        ld (mark_counter),hl
        xor a
        ld (filter_enabled),a
        call find_parent_bank
        xor a
        call filter_set_item    ; .. vzdy viditelne
.next:  call find_next_step
        jr z,.done
        call dir_display_info
        ld (filter_item_type),a
        push hl
        ld hl,(item_name_page)
        ld de,ftp_dir_page+1
        or a
        sbc hl,de
        ld a,l
        rrca
        rrca
        ld e,a
        pop hl
        ld a,h
        and #3F
        or e
        ld h,a
        ld (filter_name_start),hl
        ld (filter_name_len),bc
        ld a,(filter_type)
        or a
        jr z,.name
        bit 3,(ix+1)
        jr nz,.name             ; zachovana volba typu je u NLST pozastavena
        dec a
        ld hl,filter_item_type
        cp (hl)
        jr nz,.hide
.name:  ld a,(filter_mask)
        or a
        jr z,.show
        call filter_match
        jr nz,.hide
.show:  xor a
        call filter_set_item
        or a
        jr z,.count
        ld hl,(mark_counter)
        inc hl
        ld (mark_counter),hl
.count: ld a,(filter_item_type)
        or a
        ld hl,dir_counter
        jr z,.inc
        ld hl,item_file_count
.inc:   ld e,(hl)
        inc hl
        ld d,(hl)
        inc de
        ld (hl),d
        dec hl
        ld (hl),e
        jr .next
.hide:  ld a,1
        call filter_set_item
        jr .next
.done:  ld a,(filter_mask)
        ld hl,filter_type
        or (hl)
        ld (filter_enabled),a
        call marked_sum
        call wifi_unwait        ; po pruchodu zhasnout, vcetne nuloveho vysledku
        jp find_parent_bank

; Iterativni glob s navratem k posledni hvezdicce; bez rekurze/zavislosti
; na delce jmena v zasobniku. Z=shoda, NZ=neshoda. Jmena i pres 16K hranici.
filter_match:
        ld hl,0
        ld (filter_pos),hl
        ld (filter_star),hl
        dec hl
        ld (filter_cache_start),hl
        ld hl,filter_mask
.next:  ld a,(hl)
        cp '*'
        jr nz,.literal
        inc hl
        ld (filter_star),hl
        push hl
        ld hl,(filter_pos)
        ld (filter_star_pos),hl
        pop hl
        jr .next
.literal:
        push hl
        push af
        call filter_char
        ld c,a
        pop de
        pop hl
        ld a,d
        jr c,.end
        cp '?'
        jr z,.advance
        call convert
        cp c
        jr nz,.retry
.advance:
        inc hl
        push hl
        ld hl,(filter_pos)
        inc hl
        ld (filter_pos),hl
        pop hl
        jr .next
.end:   or a
        ret z
.retry: ld hl,(filter_star)
        ld a,h
        or l
        jr z,.fail
        push hl
        ld hl,(filter_star_pos)
        ld de,(filter_name_len)
        or a
        sbc hl,de
        pop hl
        jr nc,.fail
        push hl
        ld hl,(filter_star_pos)
        inc hl
        ld (filter_star_pos),hl
        ld (filter_pos),hl
        pop hl
        jr .next
.fail:  ld a,1
        or a
        ret

; OUT C=konec, jinak A=male pismeno. Cache 64 B vyuziva dir_print_buf.
filter_char:
        ld hl,(filter_pos)
        ld de,(filter_name_len)
        or a
        sbc hl,de
        jr nc,.end
        ld hl,(filter_pos)
        ld de,(filter_cache_start)
        or a
        sbc hl,de
        jr c,.load
        ld a,h
        or a
        jr nz,.load
        ld a,l
        cp 64
        jr c,.cached
.load:  ld hl,(filter_pos)
        ld (filter_cache_start),hl
        ex de,hl
        ld hl,(filter_name_len)
        or a
        sbc hl,de
        ld b,64
        ld a,h
        or a
        jr nz,.read
        ld a,l
        cp 64
        jr nc,.read
        ld b,l
.read:  ld hl,(filter_name_start)
        add hl,de
        call dir_display_read
        ld hl,0
.cached:
        ld de,dir_print_buf
        add hl,de
        ld a,(hl)
        call convert
        or a                    ; NC; jmeno nema zadny nulovy terminator
        ret
.end:   scf
        ret

; Leva polovina predposledniho radku. Dialog/prenos ma prednost.
filter_status_bank:
        ld a,(input_colour_active)
        ld hl,batch_active
        or (hl)
        ret nz
        ld hl,txt_adr_edit_zone1
        ld de,spaces
        call PRINTHL
        ld a,7
        call .colour
        bit 0,(ix+1)
        ret z
        ld a,(filter_mask)
        ld hl,filter_type
        or (hl)
        ret z
        bit 3,(ix+1)
        jr z,.effective
        ld a,(filter_mask)
.effective:
        or a
        jr z,.text
        call filter_supported
        ld a,6
        call z,.colour
.text:  call filter_supported
        ld hl,filter_paused
        jr nz,.type
        ld a,(filter_type)
        bit 3,(ix+1)
        jr z,.known
        xor a
.known: ld hl,filter_all
        or a
        jr z,.type
        ld hl,filter_dirs
        dec a
        jr z,.type
        ld hl,filter_files
.type:  push hl
        ld hl,filter_label
        ld de,dir_print_buf
        call cfg_emit_text
        pop hl
        call cfg_emit_text
        ld hl,filter_mask
        call cfg_emit_text
        xor a
        ld (de),a
        ld hl,dir_print_buf+32
        ld a,(mark_counter)
        ld b,a
        ld a,(mark_counter+1)
        or b
        jr z,.limit
        ld a,(marked_bytes)
        or a
        jr z,.limit
        ld hl,dir_print_buf+20
.limit:
        ld a,(hl)
        or a
        jr z,.print
        ld (hl),0
        dec hl
        ld (hl),'~'             ; zkraceni jen na obrazovce, maska zustava cela
.print: ld hl,txt_adr_edit_zone1
        ld de,dir_print_buf
        jp PRINTHL
.colour:
        ld hl,#5AC0
        ld b,16
        jp find_status_bank.colour
filter_mask ds 32,0
filter_type db 0                ; 0=vse, 1=adresare, 2=soubory
filter_applied db 0
filter_action db 0
filter_item_type db 0
filter_name_start dw 0
filter_name_len dw 0
filter_pos dw 0
filter_star dw 0
filter_star_pos dw 0
filter_cache_start dw 0
filter_prompt db "Filter: BREAK cancels, empty=off",0
filter_unavailable db "Type needs LIST abbr; full LIST cannot filter names",0
filter_label db "FILTER ",0
filter_all db "*: ",0
filter_dirs db "D: ",0
filter_files db "F: ",0
filter_paused db "OFF ",0
