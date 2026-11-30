; Bank 6 stays mapped while the fixed-RAM editor runs. Directory RAM is untouched.
; OUT: Z=cancel/empty, NZ=accepted; HL=INPBUFF, BC=length, IX preserved.
find_input_bank:
        ld      de,find_cache
        call    input_line_edit
        ret     z               ; BREAK/empty must not replace the previous query
        push    hl
        push    bc
        ldir                    ; DE still points to find_cache; BC is nonzero
        xor     a
        ld      (de),a          ; terminate at actual length, not editor column 63
        ld      (find_result_valid),a ; accepted query replaces old search state
        pop     bc
        pop     hl
        inc     a               ; NZ=accepted (the zero terminator set Z)
        ret

find_cache: defs 64,0            ; empty on startup, separate from CFG/help workspace

; SS+I: dalsi shoda ulozeneho textu, bez zmen znacek a mark_counter.
; Vstup: platny adresar, banka 6. Vystup: cur_item_addr/page = shoda,
; nebo puvodni pozice. Meni AF, BC, DE, HL, BC'; IX/IY zachovany.
; Kazdy pristup do adresare obnovi banku 6 pres thunk v pevne RAM.
find_next_bank:
        ld bc,0
        ld a,(find_cache)
        or a
        ret z                   ; BC=0: caller opens ordinary FIND
        call find_next_run
        ld bc,1
        ret
find_next_run:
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

; Puvodni pole poctu na predposlednim radku: poradi/celkem pri hledani,
; jinak pocet oznacenych. Rucni pohyb nemeni stav hledani ani tento udaj.
find_status_bank:
        ld hl,find_status_digits
        ld b,14
.clear  ld (hl),' '
        inc hl
        djnz .clear
        ld de,find_status_digits
        ld hl,(mark_counter)
        ld a,(find_result_valid)
        or a
        jr z,.total
        ld hl,(find_result_rank)
        call HL2ASCII
        ld a,'/'
        ld (de),a
        inc de
        ld hl,(find_result_total)
.total
        call HL2ASCII
        ld de,find_status_digits
        ld hl,txt_adr_meziradek+50
        jp PRINTHL

find_result_valid db 0
find_result_total dw 0
find_result_rank dw 0
find_result_addr dw 0
find_result_page dw 0
find_status_digits db "              ",0
