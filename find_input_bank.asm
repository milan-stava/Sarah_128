; Bank 6 stays mapped while the fixed-RAM editor runs. Directory RAM is untouched.
; OUT: Z=cancel/empty, NZ=accepted; HL=INPBUFF, BC=length, IX preserved.
find_input_bank:
        ld      de,find_cache
        ld      c,63
        ld      a,3             ; magenta vyzva i vstup
        ld      (in_find_key+1),a
        call    input_colour_bank
        ld      a,13
        ld      (in_find_key+1),a
        ret     z               ; BREAK/empty must not replace the previous query
        push    hl
        push    bc
        ldir                    ; DE still points to find_cache; BC is nonzero
        xor     a
        ld      (de),a          ; terminate at actual length, not editor column 63
        ld      (find_result_valid),a ; accepted query replaces old search state
        pop     bc
        pop     hl
        ld      a,31            ; magenta bod hledani, az po prijeti dotazu
        ld      (23295),a
        or      a               ; NZ=accepted
        ret

find_cache: defs 64,0            ; empty on startup, separate from CFG/help workspace

; A=INK, C=limit, DE=puvodni text. Dva editacni radky na cernem PAPER.
; Vysledek editoru AF/BC/DE/HL zachovan i pri BREAK/prazdnem ENTER.
input_colour_bank:
        ld (input_colour_active),a
        push bc
        call input_colour_rows
        pop bc
        jp input_line_edit_limit ; barva trva az do skutecneho uzavreni dialogu
input_colour_active db 0

input_closed_bank:
        call menu_value_colours
        xor a
        ld (input_colour_active),a
        ld a,7
        call input_colour_rows
        bit 0,(ix+1)
        ret z
        jp find_status_bank
input_colour_rows:
        ld hl,#5AC0
        ld b,16                ; pouze leva pulka vyzvy, Found/Marked nedotykat
        call find_status_bank.colour
        ld l,#E0               ; druhy radek: cele vstupni pole
        ld b,31                ; posledni atribut patri indikatoru aktivity
        jp find_status_bank.colour

; SS+I: dalsi shoda ulozeneho textu, bez zmen znacek a mark_counter.
; Vstup: platny adresar, banka 6. Vystup: cur_item_addr/page = shoda,
; nebo puvodni pozice. Meni AF, BC, DE, HL, BC'; IX/IY zachovany.
; Kazdy pristup do adresare obnovi banku 6 pres thunk v pevne RAM.
find_next_bank:
        ld bc,0
        ld a,(find_cache)
        or a
        ret z                   ; BC=0: caller opens ordinary FIND
        ld a,31
        ld (23295),a
        call find_next_run
        call wifi_unwait
        ld bc,1
        ret
find_copy_pattern:
        ld hl,find_cache
        ld de,INPBUFF
        ld bc,0
.copy   ld a,(hl)
        or a
        jr z,.ready
        call convert
        ld (de),a
        inc hl
        inc de
        inc bc
        jr .copy
.ready  ld (de),a
        ld a,c
        or a
        ret z                   ; zadne predchozi hledani
        ld (txtlen+1),bc
        ret
find_next_run:
        call find_copy_pattern
        ret z
        ld a,(find_result_valid)
        cp 1
        call z,find_restore_result ; continue from last match, not manual cursor
        push af                 ; Z=continue from the last recorded result
        ld hl,(cur_item_addr)
        ld (find_restore_addr),hl
        ld hl,(cur_item_addr_page)
        ld (find_restore_page),hl
.next   call find_next_step
        jr nz,.candidate
        call find_parent_bank
        ld hl,0
        ld (find_result_rank),hl ; next matching item after wrap is number 1
        call .original
        jr z,.done
        jr .next                ; synteticke '..' nikdy nehledat
.candidate:
        call .original
        jr z,.done              ; cely okruh: zachovat puvodni polozku
        call find_next_match
        jr nz,.next
.done   pop af
        jp nz,find_recount_bank  ; only a new/reloaded directory needs a recount
        ld hl,(find_result_total)
        ld a,h
        or l
        jr z,.rank
        ld hl,(find_result_rank)
        inc hl
.rank   ld (find_result_rank),hl
        jp find_remember_bank
.original:
        ld hl,(cur_item_addr_page)
        ld de,(find_restore_page)
        or a
        sbc hl,de
        ret nz
        ld hl,(cur_item_addr)
        ld de,(find_restore_addr)
        or a
        sbc hl,de
        ret

; Stav hledani je oddelen od rucnich znacek. Vsechny rutiny nize bezi
; v bance 6; meni AF/BC/DE/HL, IX/IY zachovavaji (hledani take BC').
find_completed_bank:
        call marked_sum
        call wifi_unwait        ; zhasnout i pri nulovem vysledku
        ld hl,(mark_counter)
        ld (find_result_total),hl
        ld a,h
        or l
        ld hl,0
        jr z,.rank
        inc hl
.rank   ld (find_result_rank),hl
find_remember_bank:
        ld hl,(cur_item_addr)
        ld (find_result_addr),hl
        ld hl,(cur_item_addr_page)
        ld (find_result_page),hl
        ld a,1
        ld (find_result_valid),a
        ret

find_result_compare:
        ld hl,(cur_item_addr_page)
        ld de,(find_result_page)
        or a
        sbc hl,de
        ret nz
        ld hl,(cur_item_addr)
        ld de,(find_result_addr)
        or a
        sbc hl,de
        ret
find_parent_bank:
        ld hl,ftp_dir_start
        ld (cur_item_addr),hl
        ld hl,ftp_dir_page+1
        ld (cur_item_addr_page),hl
        ret

; Jen po vymene adresare. Rucni pohyb nemeni posledni nalezenou pozici.
; Bezny SS+I tento pruchod
; nepotrebuje; pocet prevezme z I a poradi pouze zvysi/obtoci.
find_recount_bank:
        call find_remember_bank
        ld hl,0
        ld (find_result_total),hl
        ld (find_result_rank),hl
        call find_parent_bank
.next   call find_next_step
        jr z,.end
        call find_next_match
        jr nz,.next
        ld hl,(find_result_total)
        inc hl
        ld (find_result_total),hl
        call find_result_compare
        jr nz,.next
        ld hl,(find_result_total)
        ld (find_result_rank),hl
        jr .next
.end
find_restore_result:
        ld hl,(find_result_addr)
        ld (cur_item_addr),hl
        ld hl,(find_result_page)
        ld (cur_item_addr_page),hl
        ret

; Dva nezavisle udaje vpravo na predposlednim radku. Transfer ma prednost.
; Marked zahrnuje vsechny bit0 polozky, Found pouze shody posledniho I.
find_status_bank:
        ld a,(batch_active)
        or a
        ret nz
        call filter_status_bank
        call marked_print
        ld hl,txt_adr_edit_zone1+32
        ld de,spaces
        call PRINTHL
        ld hl,#5AD0             ; radek22, prava polovina atributu
        ld a,(find_result_valid)
        or a
        ld a,7
        jr z,.found_colour
        ld a,3
.found_colour:
        ld b,9
        call .colour
        ld de,(mark_counter)
        ld a,d
        or e
        ld a,7
        jr z,.marked_colour
        ld a,2
.marked_colour:
        ld b,7
        call .colour
        ld hl,find_marked_label
        ld de,find_status_digits
        call cfg_emit_text
        ld hl,(mark_counter)
        call HL2ASCII
        ld hl,txt_adr_edit_zone1+64
        call find_status_print
        ld a,(find_result_valid)
        or a
        ret z
        ld hl,find_found_label
        ld de,find_status_digits
        call cfg_emit_text
        ld hl,(find_result_rank)
        call HL2ASCII
        ld a,'/'
        ld (de),a
        inc de
        ld hl,(find_result_total)
        call HL2ASCII
        ld hl,txt_adr_edit_zone1+50
        jp find_status_print
.colour:
        ld (hl),a
        inc hl
        djnz .colour
        ret
; HL=konec pole (exclusive), DE=konec textu. Tisk zarovnany vpravo.
marked_print:
        ld a,(input_colour_active)
        or a
        ret nz
        ld hl,(mark_counter)
        ld a,h
        or l
        ret z
        ld hl,marked_bytes
        ld a,(hl)
        or a
        ret z
        ld de,find_status_digits
        call cfg_emit_text
        ld hl,txt_adr_edit_zone1+32
        jp find_status_print
find_status_print:
        xor a
        ld (de),a
        ld bc,find_status_digits
        ex de,hl
        or a
        sbc hl,bc
        ex de,hl
        or a
        sbc hl,de
        ld de,find_status_digits
        jp PRINTHL
find_marked_label db "Marked ",0
find_found_label db "Found ",0

find_result_valid db 0
find_result_total dw 0
find_result_rank dw 0
find_result_addr dw 0
find_result_page dw 0
find_status_digits ds 18,0
