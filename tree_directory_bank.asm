; Rekurzivni download, banka 6. Jediny aktualni LIST v bankach 0/1/3/7.
; Pri sestupu zapamatovat poradi polozky, pri navratu znovu nacist rodice.
; Docasna data sdileji neaktivni CFG/update buffer. Maximalne 32 urovni.
tree_local_path equ cfg_file_here
        IFDEF bs_dos
tree_bsd_suffix equ tree_local_path+4 ; za ulozenym DE a HL
        ENDIF
tree_remote_path equ tree_local_path+256
tree_frames equ tree_remote_path+128
tree_depth equ tree_frames+128
tree_index equ tree_depth+1
tree_saved_mode equ tree_index+2
tree_saved_filter equ tree_saved_mode+1
tree_result equ tree_saved_filter+1
tree_parent_id equ tree_result+1
tree_candidate equ tree_parent_id+1
tree_saved_cursor equ tree_candidate+2
tree_saved_row equ tree_saved_cursor+2
tree_root_name equ tree_saved_row+1
tree_names_top equ tree_root_name+256
tree_names equ tree_names_top+2
tree_names_end equ tree_names+2048
tree_selection_ptr equ tree_names_end
tree_kib_value equ tree_selection_ptr+2
tree_selection equ tree_kib_value+4
        ASSERT tree_names_end < #FC00

tree_run_bank:
        call tree_local_save
        jr c,.unavailable
        call tree_save_remote
        jr c,.unavailable
        ld a,(tree_multi)
        or a
        jr nz,.save_view
        call tree_name_bank
        or a
        jr nz,.unavailable
        ld hl,INPBUFF
        ld de,tree_root_name
        call tree_copy_string
.save_view:
        ld hl,(item_counter)
        ld (tree_saved_cursor),hl
        ld a,(wind_curs_item)
        ld (tree_saved_row),a
        ld a,(flag_dir)
        ld (tree_saved_mode),a
        and #EB                 ; vynutit LIST abbr
        ld (flag_dir),a
        ld a,(filter_enabled)
        ld (tree_saved_filter),a
        xor a
        ld (filter_enabled),a
        ld (tree_file_pending),a
        inc a
        ld (tree_active),a
        ld (tree_scan_phase),a
        call wifi_unwait        ; zluty ctverecek po celou dobu predbezneho LIST
        call batch_reset
        jr .start_pass
.unavailable:
        ld a,3
        ld (transfer_flag),a
        jp print_transfer_status

.start_pass:
        ld a,(tree_multi)
        or a
        jp nz,tree_start_multi
        ld a,1
        ld (tree_depth),a
        ld hl,tree_names
        ld (tree_names_top),hl
        call clear_inp_buf
        ld hl,tree_root_name
        ld de,INPBUFF
        call tree_copy_string
.enter: ld a,(tree_scan_phase)
        or a
        jr nz,.remote_enter
        call tree_local_new
        jp c,.failed
.remote_enter:
        call tree_cwd_bank
        jp c,.failed
        call tree_count_dir
        jp z,.failed            ; vice nez 65535 adresaru
        ld a,(tree_scan_phase)
        or a
        call z,batch_finish     ; aktualizovat D: i pro prazdnou slozku
.read:  call tree_list_bank
        jp nz,.failed
        call find_parent_bank
        ld hl,0
        ld (tree_index),hl
.next:  ld a,(tree_depth)
        or a
        jp z,tree_next_root
        call KEYSCAN
        cp "b"
        jp z,.aborted
        cp 1
        jp z,.aborted
        call find_next_step
        jp z,.up
        ld hl,(tree_index)
        inc hl
        ld (tree_index),hl
        call tree_name_bank
        cp 1
        jr z,.file
        cp 2
        jr z,.next
        or a
        jp nz,.failed
        ld a,(tree_depth)
        cp 32
        jp nc,.failed
        call tree_frame_address
        ld de,(tree_index)
        ld (hl),e
        inc hl
        ld (hl),d
        inc hl
        ld de,(tree_names_top)
        ld (hl),e
        inc hl
        ld (hl),d
        ; Presne jmeno pro kontrolu po opetovnem nacteni rodice.
        ld hl,INPBUFF
.save_name:
        ld a,d
        cp high(tree_names_end)
        jr c,.name_room
        jp nz,.failed
        ld a,e
        cp low(tree_names_end)
        jp nc,.failed
.name_room:
        ld a,(hl)
        inc hl
        ld (de),a
        inc de
        or a
        jr nz,.save_name
        ld (tree_names_top),de
        ld hl,tree_depth
        inc (hl)
        jp .enter
.file:  ld a,(tree_scan_phase)
        or a
        jr z,.download
        call batch_add_current_item
        ld hl,(batch_files)
        ld a,h
        or l
        jp z,.failed            ; vice nez 65535 souboru
        jr .next
.download:
        ld hl,(batch_done_files)
        ld de,(batch_files)
        or a
        sbc hl,de
        jp nc,.failed            ; obsah stromu se od predbezneho LIST zmenil
        call tree_file_bank
        jp nz,.failed
        call batch_count_file
        call batch_finish       ; dokoncene soubory/bajty i mezi FTP prikazy
        jp .next

.up:    ld a,(tree_depth)
        dec a
        jp z,tree_root_complete
        ld (tree_depth),a
        call tree_cdup_bank
        jp c,.failed
        ld a,(tree_scan_phase)
        or a
        jr nz,.parent_list
        call tree_local_parent
        jp c,.failed
.parent_list:
        call tree_list_bank
        jp nz,.failed
        call find_parent_bank
        ld a,(tree_depth)
        call tree_frame_address
        ld e,(hl)
        inc hl
        ld d,(hl)
        ld (tree_index),de
        inc hl
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
        ld (tree_names_top),hl
.skip:  push de
        call find_next_step
        pop de
        jr z,.failed            ; rodic se mezitim zmenil
        dec de
        ld a,d
        or e
        jr nz,.skip
        call tree_name_bank
        or a
        jr nz,.failed
        ld hl,(tree_names_top)
        ld de,INPBUFF
.compare:
        ld a,(de)
        cp (hl)
        jr nz,.failed
        or a
        jp z,.next
        inc hl
        inc de
        jr .compare
.complete:
        ld a,(tree_scan_phase)
        or a
        jr z,.verify_total
        xor a
        ld (tree_scan_phase),a
        call wifi_unwait
        call tree_restore_remote_path
        jp c,.failed
        call tree_show_kib
        jp z,.aborted
        call batch_finish       ; 0/celkem pred prvnim downloadem
        jp .start_pass
.verify_total:
        call tree_verify_total
        jr nz,.failed
        xor a
        jp tree_finish_bank
.aborted:
        ld a,1
        jp tree_finish_bank
.failed:
        ld a,3
        jp tree_finish_bank

        IFNDEF bs_dos
        INCLUDE "tree_directory_fat.asm"
        ENDIF
