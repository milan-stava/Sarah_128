; Zalozky G -> B patri zaznamu profilu v CFG, nevyhledavaji se podle jmena.
; Vstup: CFG nacteny, cfg_selected/cfg_valid z nabidky G, snapshot nastaveni.
; Vystup: A=2/NC po login/CWD (adresar nacte volajici z pevne RAM), A=0 zpet.
; C pri chybe opetovneho cteni CFG: zrusit G a obnovit vstupni nastaveni.
; Meni: AF, BC, DE, HL, IX; dalsi registry dle sitovych/DOS/tiskovych rutin.
; Kod bezi v bance 6; nesmi primo nacitat adresar a premapovat sam sebe.
; Pracovni cesta sdili volnou cast cfg_record, nepridava dalsi buffer.
bookmarks_bank:
        ld a,(cfg_valid)
        or a
        jr nz,.load
        ld de,bm_bad_profile
        jp bm_notice_back
.load:  call cfg_edit_range      ; validate selected profile, end of Start= line
        jp c,.invalid
        ld hl,(cfg_range_end)
        ld (bm_start),hl
        xor a
        ld (bm_count),a
        ld (bm_selected),a
        ld (bm_top),a
.count: call bm_find
        jr c,.draw
        ld a,(bm_count)
        inc a
        jp z,.invalid           ; bounded 255 bookmarks per profile
        ld (bm_count),a
        ld hl,(cfg_next_line)
        jr .count
.draw:  ld ix,flag1
        call bm_draw
.keys:  call KEYSCAN
        cp 1
        jp z,bm_back
        cp "a"
        jr z,.add
        cp 12
        jr z,.delete
        cp 13
        jr z,.go
        cp 11
        jr nz,.down
        ld a,(bm_selected)
        or a
        jr z,.keys
        dec a
        jr .move
.down:  cp 10
        jr nz,.keys
        ld a,(bm_selected)
        inc a
        ld hl,bm_count
        cp (hl)
        jr nc,.keys
.move:  ld (bm_selected),a
        ld hl,bm_top
        sub (hl)
        jr c,.up_scroll
        cp 8
        jr c,.draw
        inc (hl)
        jr .draw
.up_scroll:
        dec (hl)
        jr .draw
.add:   call bm_add
        jp c,bm_disk_exit
        jp .load
.delete:
        ld a,(bm_count)
        or a
        jr z,.keys
        ld a,(bm_selected)
        call bm_nth
        ld hl,(bm_line)
        ld (cfg_range_start),hl
        ld hl,(cfg_next_line)
        ld (cfg_range_end),hl
        ld hl,0
        ld (cfg_record_len),hl
        call bm_save
        jp c,bm_disk_exit
        jp .load
.go:    ld a,(bm_count)
        or a
        jr z,.keys
        ld a,(bm_selected)
        call bm_nth
        call bm_copy_path
        jp c,.invalid
        jp bm_activate
.invalid:
        ld de,bm_invalid
        jp bm_notice_back

; HL scan cursor. NC: HL=value, BC=length, bm_line=record start.
; C: next profile or EOF. Blank/comment lines skipped.
bm_find:
.next:  call cfg_get_line
        jr c,.end
        ld (bm_line),hl
        push hl
        push bc
        ld de,cfg_default_key
        call cfg_match_key
        pop bc
        pop hl
        jr nc,.end
        push hl
        push bc
        ld de,cfg_fields         ; Name= also starts a profile without Default=
        call cfg_match_key
        pop bc
        pop hl
        jr nc,.end
        ld de,bm_key
        call cfg_match_key
        ret nc
        ld hl,(cfg_next_line)
        jr .next
.end:   scf
        ret
bm_nth:
        ld (bm_index),a
        ld hl,(bm_start)
.next:  call bm_find
        ret c
        ld a,(bm_index)
        or a
        ret z
        dec a
        ld (bm_index),a
        ld hl,(cfg_next_line)
        jr .next

; Copy a bounded absolute path, preserving spaces (including trailing spaces).
bm_copy_path:
        ld a,b
        or a
        jr nz,.bad
        ld a,c
        or a
        jr z,.bad
        cp 128
        jr nc,.bad
        ld a,(hl)
        cp "/"
        jr nz,.bad
        ld de,bm_path
        ld b,c
.copy:  ld a,(hl)
        cp 32
        jr c,.bad
        ld (de),a
        inc hl
        inc de
        djnz .copy
        xor a
        ld (de),a
        ret
.bad:   scf
        ret

bm_draw:
        call cfg_clear_window
        ld hl,txt_adr_mezera
        ld de,bm_title
        call PRINTHL
        ld de,cfg_profile_name
        call PRINT
        ld de,bm_help
        call print_ez1
        ld a,(bm_top)
        ld (bm_draw_index),a
        ld a,8
        ld (bm_row),a
.row:   ld a,(bm_draw_index)
        ld hl,bm_count
        cp (hl)
        jr nc,.cursor
        call bm_nth
        ld de,INPBUFF
        ld a,b
        or a
        ld a,62
        jr nz,.limit
        cp c
        jr c,.limit
        ld a,c
.limit: ld c,a
        ld b,0
        or a
        jr z,.printed
        ldir
.printed:
        xor a
        ld (de),a
        ld a,(bm_row)
        ld h,a
        ld l,0
        ld de,INPBUFF
        call PRINTHL
        ld hl,bm_draw_index
        inc (hl)
        ld hl,bm_row
        inc (hl)
        ld a,(hl)
        cp 16
        jr nz,.row
.cursor:
        ld a,(bm_count)
        or a
        ret z                   ; prazdny seznam nema kurzor
        ld a,unmark_cursor
        push af
        ld a,(bm_selected)
        ld hl,bm_top
        sub (hl)
        jp cfg_cursor_position  ; stejny celoradkovy kurzor jako v G

; A: current PWD for the entry profile; another profile allows a typed path.
bm_add:
        ld a,(bm_count)
        cp 255
        jp z,.invalid
        call bm_same_settings
        jr nz,.manual
        call ftp_ready
        jr z,.manual
        call bm_pwd
        jp c,.invalid
        jr .ready
.manual:
        ld hl,bm_root
        ld de,bm_path
        ld bc,2
        ldir
        ld de,bm_path_prompt
        call print_ez1
        ld de,bm_path
        ld c,63
        call input_line_edit_limit
        jr nz,.entered
        or a
        ret
.entered:
        call bm_copy_path
        jp c,.invalid
.ready:
        ld hl,(bm_start)
        ld (bm_end),hl
.duplicate:
        call bm_find
        jr c,.append
        ld de,bm_path
        call bm_value_equal
        jr z,.exists
        ld hl,(cfg_next_line)
        ld (bm_end),hl          ; konec posledni zalozky, pred komentari dalsiho profilu
        jr .duplicate
.append:
        ld hl,(bm_end)
        ld (cfg_range_start),hl
        ld (cfg_range_end),hl
        ld de,cfg_record
        ld hl,bm_prefix
        call cfg_emit_text
        ld hl,bm_path
        call cfg_emit_text
        ex de,hl
        ld de,cfg_record
        or a
        sbc hl,de
        ld (cfg_record_len),hl
        jp bm_save
.exists:
        ld de,bm_duplicate
        jr .notice
.invalid:
        ld de,bm_invalid
.notice:
        call bm_notice_back
        or a
        ret

; Compare a CFG value HL/BC with ASCIIZ DE. Z=exact match, no trimming.
bm_value_equal:
        ld a,b
        or a
        ret nz
.loop:  ld a,c
        or a
        jr z,.end
        ld a,(de)
        cp (hl)
        ret nz
        inc hl
        inc de
        dec c
        jr .loop
.end:   ld a,(de)
        or a
        ret

; Selected connection fields vs settings at entry to G; ignore File/Start.
bm_same_settings:
        ; Nastaveni/snapshot nejsou dukaz relace: CS+U je zachova, ale prepoji.
        ; current_host nema :port, Host v CFG jej muze obsahovat.
        ld hl,host_url
        ld de,current_host
.host:  ld a,(de)
        or a
        jr z,.host_end
        cp (hl)
        ret nz
        inc hl
        inc de
        jr .host
.host_end:
        ld a,(hl)
        or a
        jr z,.settings
        cp ":"
        ret nz
.settings:
        ld hl,host_url
        ld de,cfg_snapshot+host_url-var_name
        call bm_string_equal
        ret nz
        ld hl,var_user
        ld de,cfg_snapshot+var_user-var_name
        call bm_string_equal
        ret nz
        ld hl,var_pasw
        ld de,cfg_snapshot+var_pasw-var_name
        call bm_string_equal
        ret nz
        ld hl,ftp_port
        ld de,cfg_snapshot+cfg_settings_len
bm_string_equal:
        ld a,(de)
        cp (hl)
        ret nz
        or a
        ret z
        inc hl
        inc de
        jr bm_string_equal

; RFC 959 quoted PWD path, including doubled quotes, bounded by RX line size.
bm_pwd:
        ld ix,flag1
        ld hl,ftp_pwd
        ld de,257
        xor a
        call send_ftp_command
        ret c
        ld hl,RX_buf
        ld b,127
.quote: ld a,(hl)
        inc hl
        cp 34
        jr z,.path
        djnz .quote
        jr .bad
.path:  ld de,bm_path
.byte:  ld a,(hl)
        inc hl
        cp 34
        jr nz,.char
        ld a,(hl)
        cp 34
        jr nz,.done
        inc hl
        dec b
        jr z,.bad
.char:  cp 32
        jr c,.bad
        ld (de),a
        inc de
        djnz .byte
.bad:   scf
        ret
.done:  xor a
        ld (de),a
        ld a,(bm_path)
        cp "/"
        ret z
        scf
        ret

bm_save:
        call cfg_replace_record
        jr c,.full
        call cfg_write_file
        ld ix,flag1
        ld de,cfg_saved_text
        jr nc,.message
        ld de,cfg_write_error
.message:
        call print_ez1
        call akey1
        call cfg_read_file
        ld ix,flag1
        ret
.full:  ld de,bm_full
        jp bm_notice_back
bm_disk_exit:
        scf
        ret
bm_notice_back:
        ld ix,flag1
        call print_ez1
        call akey1
bm_back:
        xor a
        ret

; Reuse a matching live session; otherwise connect and authenticate explicitly.
; No auto_login call here: its final LIST would map a directory bank under us.
bm_activate:
        ld ix,flag1
        call bm_same_settings
        jr nz,.connect
        call get_status_ftp     ; overit zive prihlaseni pred CWD, ne jen stary flag
        jr z,.cwd
.connect:
        call ftp_control_ready
        call nz,logoff_current
        res 0,(ix+1)
        res 5,(ix+0)
        call connect_to_ftp_server
        res 4,(ix+3)
        ld hl,var_user
        ld de,var_pasw
        call ftp_auth_values
        jp c,ftp_frame_error
        call get_status_ftp
        jp nz,ftp_frame_error
.cwd:
        ld de,cfg_record
        ld hl,ftp_cwd
        call cfg_emit_text
        ld hl,bm_path
        call cfg_emit_text
        xor a
        ld (de),a
        ld hl,cfg_record
        ld de,250
        res 4,(ix+3)
        call send_ftp_command    ; A=0, whole command: preserve trailing spaces
        jr nc,.success
        ld de,bm_cwd_error
        call bm_notice_back
.success:
        res 0,(ix+1)            ; redraw only after returning to fixed RAM
        ld hl,dir_list_start
        ld (dir_list_pointer),hl
        ld hl,0
        ld (dir_restore_item),hl
        ld a,2
        or a
        ret

bm_key db "Bookmark=",0
bm_prefix db 13,10,"Bookmark=",0
bm_root db "/",0
bm_title db "Bookmarks: ",0
bm_help db "Up/Down Enter=Go A=Add Del=Delete BREAK=Back",0
bm_path_prompt db "Absolute path for selected profile:",0
bm_bad_profile db "Select a valid CFG profile first",0
bm_invalid db "Invalid bookmark/path or too many bookmarks",0
bm_duplicate db "Bookmark already exists",0
bm_full db "CFG full - bookmark not saved",0
bm_cwd_error db "Bookmark path unavailable",0
bm_start dw 0
bm_end dw 0
bm_line dw 0
bm_count db 0
bm_selected db 0
bm_top db 0
bm_index db 0
bm_draw_index db 0
bm_row db 0

