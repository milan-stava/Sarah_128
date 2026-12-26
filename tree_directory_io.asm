; Pevna RAM: navrat do banky 6 po volanich, ktera mohou mapovat adresar/data.
; Stromovy download ma vlastni stav; bezne stahovani souboru pouziva puvodni cestu.
tree_active db 0
tree_file_pending db 0
tree_scan_phase db 0             ; 1=spocitat LIST, 0=download
tree_multi db 0

tree_download:
        xor a
        ld (tree_multi),a
        call dir_display_bank
        jp tree_run_bank

; Vyber stromovou davku jen pokud obsahuje viditelny adresar.
; C=obslouzeno, NC=puvodni souborova davka.
tree_marked_dispatch:
        call dir_display_bank
        call find_parent_bank
.detect:
        call find_next_step
        jr z,.restore
        call tree_mark_visible
        jr nz,.detect
        call get_item_name
        call find_next_bank_return
        or a
        jr nz,.detect
        call tree_collect_roots
        jr c,.invalid
        ld a,1
        ld (tree_multi),a
        call tree_run_bank
        scf
        ret
.invalid:
        ld a,3
        ld (transfer_flag),a
        call print_transfer_status
        scf
        ret
.restore:
        ld hl,(cur_item_adr_tmp)
        ld (cur_item_addr),hl
        ld hl,(cur_item_adr_tmp_page)
        ld (cur_item_addr_page),hl
        or a
        ret

; Z=oznacena viditelna polozka. Po cteni vzdy RAM6.
tree_mark_visible:
        call DIR128_CUR_ATTR_HL
        ld a,(hl)
        and 3
        cp 1
        jp find_next_bank_return

; Seznam korenu: typ, presne jmeno, NUL; FF ukoncuje seznam.
; Ulozit pred prvnim LIST, pri nedostatku prostoru odmitnout celou davku.
tree_collect_roots:
        ld hl,tree_selection
        ld (tree_selection_ptr),hl
        call find_parent_bank
.next:  call find_next_step
        jr z,.end
        call tree_mark_visible
        jr nz,.next
        call tree_name_bank
        cp 2
        jr nc,.bad
        push af
        ld de,(tree_selection_ptr)
        ld a,d
        cp #FC
        jr nc,.full
        pop af
        ld hl,INPBUFF
        ld (de),a
        inc de
.copy:  ld a,d
        cp #FC
        jr nc,.bad
        ld a,(hl)
        inc hl
        ld (de),a
        inc de
        or a
        jr nz,.copy
        ld (tree_selection_ptr),de
        jr .next
.end:   ld hl,(tree_selection_ptr)
        ld a,h
        cp #FC
        jr nc,.bad
        ld (hl),#FF
        or a
        ret
.full:  pop af
.bad:   scf
        ret

; Vyhledat presne jmeno a typ v aktualnim LIST; zmena poradi nevadi.
; A=0 adresar, 1 soubor, 2 konec, FF chyba.
tree_select_root:
        ld hl,(tree_selection_ptr)
        ld a,(hl)
        cp #FF
        jr z,.end
        call find_parent_bank
.next:  call find_next_step
        jr z,.missing
        call tree_name_bank
        ld de,(tree_selection_ptr)
        ld hl,INPBUFF
        ld b,a
        ld a,(de)
        cp b
        jr nz,.next
.compare:
        inc de
        ld a,(de)
        cp (hl)
        jr nz,.next
        inc hl
        or a
        jr nz,.compare
        inc de
        ld (tree_selection_ptr),de
        ld a,b
        ret
.end:   ld a,2
        ret
.missing:
        ld a,#FF
        ret

; Po poslednim souboru v koreni obnovit nadrizeny vzdaleny i lokalni adresar.
tree_leave_root:
        call tree_cdup_bank
        ret c
        ld a,(tree_scan_phase)
        or a
        jr nz,.list
        call tree_local_parent
        ret c
.list:  call tree_list_bank
        ret z
        scf
        ret

; Pred zahajenim stahovani zobrazit velikost v KiB a vyckat na klavesu.
tree_show_kib:
        ld a,(batch_sizes)
        or a
        jr nz,.known
        inc a
        ret
.known:
        ld hl,batch_total+3
        ld de,tree_kib_value+3
        ld bc,4
        lddr
        ld b,10
.shift: ld hl,tree_kib_value+3
        srl (hl)
        dec hl
        rr (hl)
        dec hl
        rr (hl)
        dec hl
        rr (hl)
        djnz .shift
        ld hl,txt_adr_edit_zone1
        ld de,tree_kib_label
        call PRINTHL
        ld hl,tree_kib_value
        call batch_print32
        ld de,tree_kib_suffix
        call PRINT
        call akey
        cp 'b'
        ret z
        cp 1
        ret
tree_kib_label db "Total: ",0
tree_kib_suffix db " KB - press key",0
; A = typ polozky (0 adresar, 1 soubor, FF neplatna). INPBUFF = jmeno.
; Limit odpovida velikosti TX_buf vcetne FTP prikazu, CR/LF a terminatoru.
tree_name_bank:
        call get_item_name
        cp 2
        jr nc,.bad
        push af
        ld a,b
        or a
        jr nz,.invalid
        ld a,c
        or a
        jr z,.invalid
        IFNDEF zx_next
        cp 121
        jr nc,.invalid
        ENDIF
        call copy_item_name_to_input
        ld hl,INPBUFF
        ; Zamezit skoku mimo kopirovany strom a vkladani FTP prikazu.
        ld a,(hl)
        cp "."
        jr nz,.scan
        inc hl
        ld a,(hl)
        or a
        jr z,.dot
        cp "."
        jr nz,.scan
        inc hl
        ld a,(hl)
        or a
        jr z,.dot
.scan:  ld hl,INPBUFF
.next:  ld a,(hl)
        or a
        jr z,.valid
        cp 32
        jr c,.invalid
        cp "/"
        jr z,.invalid
        cp #5C
        jr z,.invalid
        inc hl
        jr .next
.valid: dec hl
        ld a,(hl)
        cp 32                   ; FTP builder trimuje koncove mezery
        jr z,.invalid
        pop af
        jp find_next_bank_return
.dot:   pop af
        ld a,2
        jp find_next_bank_return
.invalid:
        pop af
.bad:   ld a,#FF
        jp find_next_bank_return

tree_pwd_bank:
        ld hl,ftp_pwd
        ld de,257
        xor a
        call send_ftp_command
        jp find_next_bank_return

; Volajici ma RAM6. PWD je omezen RX_buf; ulozit kompletni absolutni cestu.
tree_save_remote:
        call tree_pwd_bank
        ret c
        ld hl,RX_buf+4
        ld b,123
.quote: ld a,(hl)
        inc hl
        cp 34
        jr z,.start
        or a
        jr z,.bad
        djnz .quote
        jr .bad
.start: ld a,(hl)
        cp "/"
        jr nz,.bad
        ld de,tree_remote_path
        ld c,119
.byte:  ld a,(hl)
        inc hl
        cp 34
        jr z,.end
        cp 32
        jr c,.bad
        ld (de),a
        inc de
        dec c
        jr z,.bad
        djnz .byte
.bad:   scf
        ret
.end:   ld a,(hl)
        cp 34
        jr z,.bad
        dec de
        ld a,(de)
        cp 32
        jr z,.bad
        inc de
        xor a
        ld (de),a
        ret

tree_copy_string:
        ld a,(hl)
        inc hl
        ld (de),a
        inc de
        or a
        jr nz,tree_copy_string
        ret

tree_restore_remote_path:
        call clear_inp_buf
        ld hl,tree_remote_path
        ld de,INPBUFF
        call tree_copy_string
        jp tree_cwd_bank

; Z = potvrzeny pocet souboru i celkova velikost odpovidaji prvnimu LIST.
; Volajici ma RAM6; soucet mimo 32 bitu je neznamy, kontroluje se pocet.
tree_verify_total:
        ld hl,(batch_done_dirs)
        ld de,(batch_dirs)
        or a
        sbc hl,de
        ret nz
        ld hl,(batch_done_files)
        ld de,(batch_files)
        or a
        sbc hl,de
        ret nz
        ld a,(batch_sizes)
        or a
        ret z
        ld hl,(batch_done)
        ld de,(batch_total)
        or a
        sbc hl,de
        ret nz
        ld hl,(batch_done+2)
        ld de,(batch_total+2)
        sbc hl,de
        ret

; Kazdy vstup do slozky, vcetne korene. Z=pretekl 16bitovy pocet.
tree_count_dir:
        ld a,(tree_scan_phase)
        or a
        ld hl,batch_dirs
        jr nz,.inc
        ld hl,batch_done_dirs
.inc:   inc (hl)
        ret nz
        inc hl
        inc (hl)
        ret

; RAM6 je mapovana. Pole D: jen pro rekurzivni download.
tree_print_dirs:
        ld hl,(batch_dirs)
        ld a,h
        or l
        ret z
        ld de,tree_dirs_label
        call PRINT
        ld hl,(batch_done_dirs)
        call batch_print16
        call batch_slash
        ld hl,(batch_dirs)
        jp batch_print16
tree_dirs_label db " D:",0

; Obnova i pri nenavratne chybe. Volat pouze s RAM6.
tree_restore_local:
        xor a
        ld (tree_active),a
        ld (tree_scan_phase),a
        call wifi_unwait
        ld a,(tree_saved_mode)
        and #FE
        ld (flag_dir),a
        ld a,(tree_saved_filter)
        ld (filter_enabled),a
        call tree_local_restore_disk
        ld ix,flag1
        ret

tree_cwd_bank:
        ld hl,ftp_cwd
        ld a,1
        jr tree_cwd_common
tree_cdup_bank:
        ld hl,ftp_cdup
        xor a
tree_cwd_common:
        ld de,250
        call send_ftp_command
        jr nc,.done
        ld de,200               ; nektere servery vraceji CDUP 200
        or a
        sbc hl,de
        jr z,.done
        scf
.done:  jp find_next_bank_return

tree_list_bank:
        ld hl,0
        ld (dir_restore_item),hl
tree_reload_bank:
        ld a,3
        ld (transfer_flag),a
        call directory_retrieve
        ld a,(transfer_flag)
        or a
        jp find_next_bank_return

tree_file_bank:
        call send_type_command_i
        ld a,2
        ld (transfer_flag),a
        call fdfd1              ; TYPE I prepsal INPBUFF, znovu nacist jmeno polozky
        call set_3_5mhz
        call passive_receive_off
        ld a,(transfer_flag)
        or a
        jp find_next_bank_return

; Nenavratna chyba: lokalni CWD obnovit jeste pred ztracenim zasobniku.
; FTP recovery obnovi skutecny stav spojeni a zneplatneny vypis.
tree_error_cleanup:
        ld a,(tree_active)
        or a
        ret z
        push bc
        call dir_display_bank
        call tree_delete_partial
        call tree_restore_local
        pop bc
        ret

tree_abort_finish:
        call dir_display_bank
        ld a,1
        call tree_finish_bank
        jp initsp_keyloop

; Ukonceni stromu, RAM6 je mapovana. Pevny kod ponechava misto CFG.
tree_finish_bank:
        ld (tree_result),a
        ld a,(tree_scan_phase)
        or a
        jr z,.restore_local
        xor a
        ld (batch_active),a
.restore_local:
        call tree_restore_local
        jr nc,.remote
        ld a,3
        ld (tree_result),a
.remote:
        call ftp_ready
        jr nz,.restore_path
        ld a,3
        ld (tree_result),a
        jr .status
.restore_path:
        call tree_restore_remote_path
        jr nc,.reload
        ld a,3
        ld (tree_result),a
.reload:
        ld hl,(tree_saved_cursor)
        ld (dir_restore_item),hl
        ld a,(tree_saved_row)
        ld (dir_restore_row),a
        call tree_reload_bank
        jr z,.status
        ld a,3
        ld (tree_result),a
.status:
        call prn_lst_nlst_abbr_ful
        ld a,(tree_result)
        ld (transfer_flag),a
        jp print_transfer_status

        IFDEF bs_dos
        INCLUDE "tree_directory_bsdos.asm"
        ENDIF

; Nachazime se stale v cilovem adresari. Uzavrit/odstranit jen soubor,
; ktery prave tato davka vytvorila. Chyby uklidu nesmi vyvolat dalsi unwind.
tree_delete_partial:
        ld a,(tree_file_pending)
        or a
        ret z
        xor a
        ld (tree_file_pending),a
        IFDEF bs_dos
        ld bc,(fnum)
        ld a,b
        or c
        ret z
        ld a,erasex
        call bsdos
        ELSE
        ld a,(file_handle)
        IFDEF next_dot
        call dot_close_api
        ELSE
        rst 8
        db F_CLOSE
        ENDIF
        ld a,(DefaultDrive)
        ld ix,exp_name
        IFDEF next_dot
        call dot_unlink_api
        ELSE
        rst 8
        db F_UNLINK
        ENDIF
        ENDIF
        ret

tree_start_multi:
        ld hl,tree_selection
        ld (tree_selection_ptr),hl
        call tree_list_bank
        jp nz,tree_run_bank.failed
tree_next_root:
        xor a
        ld (tree_depth),a
        call KEYSCAN
        cp 'b'
        jp z,tree_run_bank.aborted
        cp 1
        jp z,tree_run_bank.aborted
        call tree_select_root
        cp 1
        jp z,tree_run_bank.file
        cp 2
        jp z,tree_run_bank.complete
        or a
        jp nz,tree_run_bank.failed
        inc a
        ld (tree_depth),a
        ld hl,tree_names
        ld (tree_names_top),hl
        jp tree_run_bank.enter
tree_root_complete:
        ld a,(tree_multi)
        or a
        jp z,tree_run_bank.complete
        call tree_leave_root
        jp c,tree_run_bank.failed
        jr tree_next_root

; A = hloubka 1..31, HL = poradi rodice a adresa ulozeneho jmena.
tree_frame_address:
        add a,a
        add a,a
        ld e,a
        ld d,0
        ld hl,tree_frames-4
        add hl,de
        ret
