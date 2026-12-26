; Souhrn davky, pouze banka 6. Zadny seznam jmen ani dalsi FTP prikazy.
; Meni AF/BC/DE/HL a alternativni registry, IX/IY zachovava.
batch_reset:
        xor a
        ld hl,batch_data
        ld de,batch_data+1
        ld bc,batch_data_end-batch_data-1
        ld (hl),a
        ldir
        inc a
        ld (batch_active),a
        ld (batch_sizes),a
        ret
; Pri zmene vyberu pouzij stejny pruchod jako D, zachovej kurzor.
marked_refresh:
        call marked_sum
        jp find_status_bank
marked_sum:
        ld a,(batch_active)
        or a
        ret nz
        ld (marked_bytes),a
        ld hl,(mark_counter)
        ld a,h
        or l
        ret z
        bit 3,(ix+1)
        ret nz
        ld hl,(cur_item_addr)
        push hl
        ld hl,(cur_item_addr_page)
        push hl
        call batch_reset
        call batch_scan
        pop hl
        ld (cur_item_addr_page),hl
        pop hl
        ld (cur_item_addr),hl
        xor a
        ld (batch_active),a
        ld a,(batch_sizes)
        or a
        ret z
        ld hl,batch_total
        ld de,zzbin
        ld bc,4
        ldir
        call HL2ASCII32
        ex de,hl
        ld de,marked_bytes
        call cfg_emit_text
        ld a,'B'
        ld (de),a
        inc de
        xor a
        ld (de),a
        ret
marked_bytes ds 12,0

batch_init:
        call batch_reset
        xor a
        ld (transfer_flag),a
batch_scan:
        call batch_first
.scan:
        ; Prvni tri bajty zaznamu: delka a atributy. Cteni vraci RAM6.
        call batch_item_offset
        push hl
        ld b,3
        call dir_display_read
        pop hl
        ld a,(dir_print_buf+2)
        and 3
        cp 1
        jp nz,.next
        push hl
        call dir_display_info
        pop hl
        dec a
        cp 2
        jr nc,.next
        ld a,b
        or a
        jr nz,.unknown
        call batch_add_list_size
        jr .next
.unknown:
        xor a
        ld (batch_sizes),a
.next: call batch_step
        jp nz,.scan
        jp batch_first

; Logicky offset aktualni polozky v 64KB seznamu.
batch_item_offset:
        ld hl,(cur_item_addr_page)
        ld de,ftp_dir_page+1
        or a
        sbc hl,de
        ld a,l
        rrca
        rrca
        ld e,a
        ld hl,(cur_item_addr)
        ld a,h
        and #3f
        or e
        ld h,a
        ret

; Spolecny soucet pro oznacenou davku i predbezny pruchod stromem.
; HL = logicky offset polozky, BC/D/E/HL/A meneny.
batch_add_current_item:
        call batch_item_offset
batch_add_list_size:
        ld de,(batch_files)
        inc de
        ld (batch_files),de
        bit 3,(ix+1)             ; NLST nema velikosti
        jr nz,.unknown
        ld de,4                 ; pres delku, atribut a D/space
        add hl,de
        ld b,22                 ; velikost vcetne mezer; zadny cely nazev
        call dir_display_read
        xor a
        ld (dir_print_buf+21),a
        ld bc,dir_print_buf
.space: ld a,(bc)
        cp ' '
        jr nz,.number
        inc bc
        jr .space
.number:
        ; Max 10 cislic a hodnota <=4294967295, jinak soucet nezobrazit.
        ld h,b
        ld l,c
        ld de,batch_max32
        ld a,10
.digit: push af
        ld a,(bc)
        sub '0'
        cp 10
        jr nc,.digits_end
        inc bc
        pop af
        dec a
        jr nz,.digit
        ld a,(bc)
        cp ' '
        jr nz,.unknown
        push hl
        ld b,10
.limit: ld a,(de)
        cp (hl)
        jr c,.overflow
        jr nz,.fits
        inc de
        inc hl
        djnz .limit
.fits:  pop hl
        jr .convert
.overflow:
        pop hl
        jr .unknown
.digits_end:
        pop af
        cp 10
        jr z,.unknown           ; zadna cislice
        ld a,(bc)
        cp ' '
        jr nz,.unknown
.convert:
        ld b,h
        ld c,l
        call ConvRStr32         ; HL:DE, plnych 32 bitu misto gfn_file_length
        ld bc,(batch_total)
        ex de,hl
        add hl,bc
        ld (batch_total),hl
        ex de,hl
        ld bc,(batch_total+2)
        adc hl,bc
        ld (batch_total+2),hl
        ret nc
.unknown:
        xor a
        ld (batch_sizes),a
        ret
batch_first:
        ld hl,ftp_dir_start+fi_len-2
        ld (cur_item_addr),hl
        ld hl,ftp_dir_page+1
        ld (cur_item_addr_page),hl
        ret

; Pocita se jen soubor uspesne uzavreny downloaderem.
batch_completed:
        ld hl,(mark_counter)
        dec hl
        ld (mark_counter),hl
        call batch_count_file
        jr batch_refresh
batch_count_file:
        ld hl,(batch_done_files)
        inc hl
        ld (batch_done_files),hl
        ld hl,(batch_done)
        ld de,(blen)
        add hl,de
        ld (batch_done),hl
        ld hl,(batch_done+2)
        ld de,(blen+2)
        adc hl,de
        ld (batch_done+2),hl
        ret
batch_refresh:
        ; Jen viditelne atributy. Kurzor odpovida jeho skutecnemu radku,
        ; nikoli iteratoru downloadu, ktery muze byt v jine bance.
        call batch_refresh_attrs
        ld hl,(cursor_w_curad)
        ld a,(hl)
        cp unmark_no_curs
        jr nz,.cursor
        xor a
.cursor:
        or 56                   ; zachovat cervenou/zlutou, neoznaceny kurzor56
        call draw_cursor_row
        jp prn_mark_items

; Jediny soubor je davka 1/1. SIZE jiz dodal delku do blen.
download_progress:
        ld a,(batch_active)
        or a
        jr nz,batch_progress
        call batch_reset
        ld (batch_files),a
        inc a
        ld (batch_active),a
        ld hl,blen
        ld de,batch_total
        ld bc,4
        ldir
; Vyvolano po ulozeni bufferu; rest_len stale tiskne puvodni display_progress.
batch_progress:
        ld hl,#5AD0             ; Progress overlaps previous Found/Marked colours
        ld a,7
        ld b,16
        call find_status_bank.colour
        ld a,(batch_active)
        or a
        ret z
        xor a
        jr batch_show
batch_finish:
        ld a,(batch_active)
        cp 2
        jr nz,.show
        ld a,(transfer_flag)
        or a
        call z,batch_count_file
.show:
        ld a,1
batch_show:
        ld (batch_final),a
        ld hl,txt_adr_edit_zone2
        ld de,spaces
        call PRINTHL
        call PRINT
        ld hl,txt_adr_edit_zone2
        ld de,batch_label
        ld bc,(batch_dirs)
        ld a,b
        or c
        jr z,.label
        ld de,batch_tree_label
.label:
        call PRINTHL
        ld hl,(batch_done_files)
        ld a,(batch_final)
        or a
        jr nz,.count
        inc hl
.count:
        call batch_print16
        call batch_slash
        ld hl,(batch_files)
        call batch_print16
        call tree_print_dirs
        ld a,(batch_sizes)
        or a
        jp z,speed_draw
        ld hl,batch_done
        ld de,batch_now
        ld bc,4
        ldir
        ld a,(batch_final)
        or a
        jr nz,.numbers
        ld hl,(blen)
        ld de,(rest_len)
        or a
        sbc hl,de
        ld (batch_now),hl
        ld hl,(blen+2)
        ld de,(rest_len+2)
        sbc hl,de
        ld (batch_now+2),hl
        ld hl,(batch_now)
        ld de,(batch_done)
        add hl,de
        ld (batch_now),hl
        ld hl,(batch_now+2)
        ld de,(batch_done+2)
        adc hl,de
        ld (batch_now+2),hl
.numbers:
        call batch_space
        ld hl,batch_now
        call batch_print32
        call batch_slash
        ld hl,batch_total
        call batch_print32
        call batch_space
        ld hl,batch_now
        ld de,batch_total
        call transfer_percent
        ; 100 az po potvrzeni vsech souboru, ne pouze po poslednim bufferu.
        push af
        ld a,(tree_active)
        or a
        jr nz,.unfinished       ; strom muze mit dalsi prazdne adresare
        ld a,(transfer_flag)
        or a
        jr nz,.unfinished
        ld hl,(batch_done_files)
        ld de,(batch_files)
        or a
        sbc hl,de
        jr nz,.unfinished
        pop af
        ld a,100
        jr .percent
.unfinished:
        pop af
        cp 100
        jr c,.percent
        dec a
.percent:
        ld l,a
        ld h,0
        call batch_print16
        ld de,batch_pct
        call PRINT
        jp speed_draw

batch_print16:
        ld (zzbin),hl
        ld hl,0
        ld (zzbin+2),hl
        jr batch_number
batch_print32:
        ld de,zzbin
        ld bc,4
        ldir
batch_number:
        call HL2ASCII32
        jp PRINT
batch_slash:
        ld de,batch_sep
        jp PRINT
batch_space:
        ld de,batch_blank
        jp PRINT

; Univerzalni presne floor(100*n/d), saturovane 0..100. HL=&n, DE=&d,
; little endian 32 bitu. Nulovy jmenovatel ->0. Pouzitelne i pro upload.
; Zadny pretekajici 32bitovy soucin: 100 kroku scitani se zbytkem.
; Meni AF/BC/DE/HL, IX/IY zachovava. Pracovni data pouze v RAM6.
transfer_percent:
        push de
        ld de,pct_n
        ld bc,4
        ldir
        pop hl
        ld de,pct_d
        ld bc,4
        ldir
        ld hl,(pct_d)
        ld de,(pct_d+2)
        ld a,h
        or l
        or d
        or e
        ret z
        ld hl,(pct_n)
        ld de,(pct_d)
        or a
        sbc hl,de
        ld hl,(pct_n+2)
        ld de,(pct_d+2)
        sbc hl,de
        ld a,100
        ret nc
        ld hl,pct_r
        ld b,4
        xor a
.zero: ld (hl),a
        inc hl
        djnz .zero
        ld bc,100*256
.loop: push bc
        ld hl,pct_r
        ld de,pct_n
        ld b,4
        or a
.add:  ld a,(de)
        adc a,(hl)
        ld (hl),a
        inc hl
        inc de
        djnz .add
        push af                ; 33. bit souctu
        ld hl,(pct_r)
        ld de,(pct_d)
        or a
        sbc hl,de
        push hl
        ld hl,(pct_r+2)
        ld de,(pct_d+2)
        sbc hl,de
        ex de,hl
        pop hl
        jr nc,.subtract
        pop af
        jr nc,.no_subtract
        jr .store
.subtract:
        pop af
.store: ld (pct_r),hl
        ld (pct_r+2),de
        pop bc
        inc c
        jr .continue
.no_subtract:
        pop bc
.continue:
        djnz .loop
        ld a,c
        ret

batch_label db "Batch: ",0
batch_tree_label db "F:",0
batch_sep db "/",0
batch_blank db " ",0
batch_pct db "%",0
batch_max32 db "4294967295"
batch_data:
batch_sizes db 0
batch_final db 0
batch_files dw 0
batch_done_files dw 0
batch_dirs dw 0
batch_done_dirs dw 0
batch_total dd 0
batch_done dd 0
batch_now dd 0
batch_data_end:
pct_n dd 0
pct_d dd 0
pct_r dd 0
