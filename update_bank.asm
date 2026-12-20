; Rucni kontrola aktualizace. Vsechna rozhodnuti a texty v RAM6.
; Neprepisuje CFG, uzivatelske nastaveni ani bezici program.
update_check_bank:
        ld ix,flag1
        bit 6,(ix+0)
        jp z,.offline
        call ftp_ready
        jr z,.connect
        ld hl,current_host
        ld de,update_host
        call bm_string_equal
        jr z,.connected
.connect:
        call update_connect
        jp c,.failed
.connected:
        call send_type_command_i
        ld hl,update_info_path
        call prepare_ftp_value
        call update_read_manifest
        jp c,.failed
        ld hl,update_buffer
        call update_parse_manifest
        jp c,.invalid
        or a
        jr z,.current
        ld hl,(text_length)
        ld a,h
        or l
        call nz,update_show_notes
        ld de,(update_release)
        call print_ez1
        ld hl,txt_adr_edit_zone2
        ld de,update_download_prompt
        call PRINTHL
        call update_yes_no
        ret nz
        call update_prepare_name
        jr c,.invalid
        call update_size
        jr c,.failed
        call update_local_name
        call update_download_file ; pevna obalka vrati banku6 po diskovem prenosu
        or a
        jr nz,.failed
        ld de,update_saved
        call print_ez1
        IFNDEF bs_dos
        ld de,exp_name
        call PRINT
        ENDIF
        jp pts1                ; stavajici cekani na novy stisk + smazani edit zony
.current:
        ld de,update_current
        jr .notice
.invalid:
        ld de,update_bad_manifest
        jr .notice
.offline:
        ld de,update_no_wifi
        jr .notice
.failed:
        ld de,update_failed
.notice:
        call print_ez1
        jp pts1                ; hlaska musi zustat pred automatickym reread

; Potvrzeni pouze Y; N/BREAK/B zrusi. IX zachovan.
update_yes_no:
        call KEYSCAN
        cp "y"
        ret z
        cp "n"
        jr z,.no
        cp "b"
        jr z,.no
        cp 1
        jr nz,update_yes_no
.no:    or 1
        ret

; Sdilene pripojeni a USER/PASS, bez zmeny profilu a bez nacitani adresare.
; C=chyba; tvrde chyby sdilenych rutin pouziji normalni error handler.
update_connect:
        call ftp_mark_disconnected
        ld hl,at_cipclose5
        call at_send_ok
        jr nc,.closed
        cp AT_ERROR
        jr nz,.bad
        ld hl,cipstatus
        call send_string
        jr nz,.bad
        call at_status_response
        ret c
        ld a,(at_status_haslink)
        ld hl,at_status_data
        or (hl)
        jr nz,.bad
.closed:
        call at_reset_stream
        call passive_receive_off
        ld hl,update_endpoint
        call connect_to_ftp_host
        ld hl,update_user
        ld de,update_password
        call ftp_auth_values
        ret c
        call get_status_ftp
        call ftp_ready
        ret nz
.bad:   scf
        ret

; Existujici RAM downloader + cache prohlizece: zadna druha prijimaci smycka.
; Nejvyse 4096 B v RAM4, prvni blok manifestu pak zpracujeme v pracovni RAM6.
update_read_manifest:
        ld hl,update_info_limit
        call text_load
        ret c
        ld hl,0
.copy:  push hl
        call text_fill          ; 256 B pres INPBUFF, vzdy obnovi RAM6
        ld de,update_buffer
        add hl,de
        ex de,hl
        ld hl,INPBUFF
        ld bc,256
        ldir
        pop hl
        inc h
        ld a,h
        cp high update_info_limit
        jr c,.copy
        ld hl,(text_length)
        ld de,update_buffer
        add hl,de
        ld (hl),0
        or a
        ret

; Spolecna priprava prikazu s hodnotou jiz v INPBUFF.
update_size:
        ld hl,ftp_size
        ld de,213
update_command:
        ld a,1
        jp send_ftp_command

; Jmeno z manifestu je pouze basename pro dany OS, bez prikazu ci cesty.
update_prepare_name:
        ld hl,(update_filename)
        push hl
        ld b,0
.scan:  ld a,(hl)
        or a
        jr z,.end
        cp 33
        jr c,.bad
        cp "/"
        jr z,.bad
        cp 92
        jr z,.bad
        cp ":"
        jr z,.bad
        cp "*"
        jr z,.bad
        cp "?"
        jr z,.bad
        inc hl
        inc b
        jr .scan
.end:   ld a,b
        cp 13                  ; mistni ESXDOS buffer: nejvyse 12 znaku + nula
        jr nc,.bad
        cp 5
        jr c,.bad
        dec hl
        ld a,(hl)
        and #DF
        IFDEF next_dot
        cp "T"
        ELSE
        IFDEF zx_next
        cp "X"
        ELSE
        cp "P"
        ENDIF
        ENDIF
        jr nz,.bad
        dec hl
        ld a,(hl)
        and #DF
        IFDEF next_dot
        cp "O"
        ELSE
        IFDEF zx_next
        cp "E"
        ELSE
        cp "A"
        ENDIF
        ENDIF
        jr nz,.bad
        dec hl
        ld a,(hl)
        and #DF
        IFDEF next_dot
        cp "D"
        ELSE
        IFDEF zx_next
        cp "N"
        ELSE
        cp "T"
        ENDIF
        ENDIF
        jr nz,.bad
        dec hl
        ld a,(hl)
        cp "."
        jr nz,.bad
        call clear_inp_buf      ; jako bezny download: input_l_count cte od konce
        ld hl,update_info_path   ; sdileny prefix, nulou ukonci az jmeno souboru
        ld de,INPBUFF
        ld bc,update_directory_len
        ldir
        pop hl
.copy:  ld a,(hl)
        ld (de),a
        inc hl
        inc de
        or a
        jr nz,.copy
        ret
.bad:   pop hl
        scf
        ret

update_host db "sarah.speccy.cz",0
update_endpoint db "sarah.speccy.cz:21",0
update_user db "sarah",0
update_password db "zxftpc",0
update_info_path db "/~update/"
update_directory_len equ $-update_info_path
        db "VERSION.TXT",0
update_download_prompt db "Download? Y/N",0
update_current db "No newer version",0
update_bad_manifest db "Invalid update info",0
update_no_wifi db "Wi-Fi not ready",0
update_failed db "Update failed",0
        IFDEF bs_dos
update_saved db "Saved",0
        ELSE
update_saved db "Saved: ",0
        ENDIF

; Jmeno pochazi z vybraneho radku manifestu, overene max.12 znaku.
; BSDOS: zaklad pred koncovou .TAP, doplneny mezerami na10 znaku.
; ESXDOS: cele jmeno vcetne pripony a koncove nuly (buffer13B).
; Meni AF, B, DE, HL. Bez zmeny vzdalene cesty v INPBUFF.
update_local_name:
        ld hl,(update_filename)
        ld de,exp_name
        IFDEF bs_dos
        push hl
        call count_com_len
        pop hl
        ld a,c
        sub 4
        ld c,a
        ld b,10
.copy:  ld a,c
        or a
        jr z,.pad
        dec c
        ld a,(hl)
        ld (de),a
        inc hl
        inc de
        djnz .copy
        ret
.pad:   ld a,32
.fill:  ld (de),a
        inc de
        djnz .fill
        ret
        ELSE
.copy:  ld a,(hl)
        ld (de),a
        inc hl
        inc de
        or a
        jr nz,.copy
        ret
        ENDIF
