; All main-screen shortcuts, including local G/K on both DOS variants.
; Globalni A/W patri do CFG; zde zustavaji rucni klavesove funkce.
print_menu_bank:
        cp 28
        jp z,find_copy_pattern
        cp 27
        jp z,marked_refresh
        IFNDEF bs_dos
        IFNDEF zx_next
        cp 26
        jp z,esx_clipboard_upload_bank
        ENDIF
        ENDIF
        cp 25
        jp z,download_progress
        IFDEF next_browser_direct
        cp 24
        jp z,help_restore_status
        ENDIF
        IFDEF zx_next
        cp 23
        jp z,next_unique_name_bank
        cp 22
        jp z,next_local_name_bank
        ENDIF
        cp 21
        jp z,wifi_upgrade_bank
        cp 20
        jp z,input_closed_bank
        cp 19
        jp z,menu_refresh_bank
        cp 18
        jp z,batch_finish
        cp 17
        jp z,batch_completed
        cp 16
        jp z,batch_progress
        cp 15
        jp z,batch_init
        cp 14
        jp z,ftp_idle_disconnected_bank
        cp 13
        jp z,filter_apply_bank
        cp 10
        jp nc,filter_edit_bank
        cp      9
        jp      z,dir_full_finish_bank
        cp      8
        jp      z,find_status_bank
        cp      7
        jp      z,find_completed_bank
        cp      6
        jp      z,find_next_bank
        cp      2
        jp      z,item_position_bank
        cp      3
        jp      z,item_position_reset_bank
        cp      4
        jp      z,jump_item_bank
        cp      5
        jp      z,load_cfg_startup
        or      a
        jr      nz,menu_directory_bank
menu_render_bank:
        ; Wi-Fi radky 3-7 cyan, ovladani 18-22 zelene.
        ld hl,#5840
        ld b,160
        ld a,5
        call find_status_bank.colour
        ld hl,#5A20
        ld b,160
        ld a,4
        call find_status_bank.colour
        call menu_value_colours
        ld hl,#5ABC             ; stav LIST/NLST + abbr/full, nikoli klavesa
        ld b,4
        ld a,7
        call find_status_bank.colour
        ; Dirs/Files (prvnich 20 znaku) a poradi polozky vpravo pod nimi.
        ld hl,#5A00
        ld b,10
        ld a,6
        call find_status_bank.colour
        ld hl,#5A3D
        ld b,3
        call find_status_bank.colour
        call menu_permissions
        ld (menu_last_mask),a
        ld      hl,txt_adr_menu1
        ld      de,menu1
        call    PRINTHL
        ld      hl,txt_adr_menu2
        ld      de,menu2
        call    PRINTHL
        IFDEF bs_dos
        call tap_options_show
        ENDIF
        ld      hl,txt_adr_meziradek
        ld      de,menu3
        call    PRINTHL
        call menu_hide_unavailable
        IFDEF next_browser_direct
        ld hl,txt_adr_menu2+7
        ld de,next_browser_hint
        call PRINTHL
        ENDIF
        call prn_lst_nlst_abbr_ful
        bit 0,(ix+1)
        call nz,find_status_bank
menu_directory_bank:
        ld a,4
        call menu_filter_colour
        ld hl,txt_adr_dir_info+20
        ld b,44
        call menu_blank
        call ftp_item_ready
        ret z
        ld      hl,txt_adr_dir_info+20
        ld      de,menu_dir
        jp      PRINTHL
; Dva znaky sdileji atribut. Mezery kolem popisku oddeluji hodnoty.
menu_value_colours:
        ld hl,#5A20
        ld b,64
        ld a,7
        call find_status_bank.colour
        ld hl,#5A20
        ld b,3
        ld a,4
        call find_status_bank.colour
        ld hl,#5A40
        ld b,3
        call find_status_bank.colour
        ld hl,var_name
        call count_com_len
        ld a,c
        add a,8
        ; Start: has six characters, so an odd offset spans four cells.
        bit 0,a
        push af
        ld e,#20
        call .label
        pop af
        jr z,.host
        cp 58
        jr nc,.host
        ld (hl),4
.host:
        ld hl,host_url
        call count_com_len
        ld a,c
        add a,8
        push af
        ld e,#40
        call .label
        ld hl,var_user
        call count_com_len
        pop af
        add a,c
        add a,8
        ld e,#40
.label:
        cp 60
        ret nc
        srl a
        add a,e
        ld l,a
        ld h,#5A
        ld b,3
        ld a,4
        jp find_status_bank.colour

; Dostupnost napovedy bez FTP dotazu. Bity: FTP, adresar, filtr, znamy typ,
; BS-DOS, ridici spojeni. IX/IY zachovany; AF/BC/DE/HL se meni.
        IFDEF bs_dos
menu_is_bsd equ 1
        ELSE
menu_is_bsd equ 0
        ENDIF
menu_permissions:
        ld c,0
        IFDEF bs_dos
        set 4,c
        ENDIF
        bit 3,(ix+1)            ; NLST nezna typ: nabidnout B, nikoli CS/SS+B
        jr nz,.control
        set 3,c
.control:
        call ftp_control_ready
        jr z,.ftp
        set 5,c
.ftp:   call ftp_ready
        jr z,.done
        set 0,c
        bit 0,(ix+1)
        jr z,.done
        set 1,c
        call filter_supported
        jr nz,.done
        set 2,c
.done:  ld a,c
        ret

; Kontrola v idle; obrazovka se meni jen pri zmene dostupnych funkci.
menu_refresh_bank:
        call menu_permissions
        ld hl,menu_last_mask
        cp (hl)
        ret z
        jp menu_render_bank
menu_last_mask db 255

menu_hide_unavailable:
        ld hl,menu_visibility
.next:  ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld a,d
        or a
        ret z
        ld b,(hl)
        inc hl
        ld a,(menu_last_mask)
        and (hl)
        cp (hl)
        inc hl
        jr z,.next
        push hl
        ex de,hl
        call menu_blank
        pop hl
        jr .next
menu_blank:
        push hl
        ld hl,dir_print_buf
.fill:  ld (hl),' '
        inc hl
        djnz .fill
        ld (hl),0
        pop hl
        ld de,dir_print_buf
        jp PRINTHL

; Pozice odpovidaji textum menu1/menu2; A, W a V uz nejsou v napovede.
menu_visibility:
        dw txt_adr_menu1+41
        db 6,1                  ; O-lgof
        IFDEF bs_dos
        dw txt_adr_menu2+36
        db 22,1                 ; download, upload, size
        dw txt_adr_menu2+59
        db 5,32                 ; C-cmd pri ridicim spojeni
        ELSE
        dw txt_adr_menu2+7
        db 18,16                ; T-strt a CS/SS/T-TAP pouze BSDOS
        dw txt_adr_menu2+26
        db 26,1                 ; download, upload, size
        dw txt_adr_menu2+53
        db 6,32                 ; C-comm pri ridicim spojeni
        ENDIF
        dw txt_adr_meziradek+10
        db 12,4                 ; filtr, mimo LIST full
        dw txt_adr_meziradek+10
        db 6,12                 ; typovy filtr pouze LIST abbr
        dw txt_adr_meziradek+23
        db 26,2                 ; oznacovani, viewer, scroll potrebuji adresar
        dw 0

menu1 db "G-cfig H-host E-user SS/P-pass SS/L-logg O-lgof Q-quit CS+U-updt",0
        ASSERT $-menu1-1 <= line_length
        IFDEF bs_dos
menu2 db "F-file T-strt CS+T Run Y SS+T Del N CS/SS/D-dl U-up S-size C-cmd",0
        ELSE
menu2 db "F-file T-strt CS/SS/T-TAP CS/SS/D-dwnl U-uplo S-size C-comm",0
        ENDIF
        ASSERT $-menu2-1 <= line_length
menu3 db "SS/N-LNLS CS/SS/B-fltr CS/SS/M-mark Z-view X-scrl K-hlp",0
        ASSERT $-menu3-1 <= 55   ; mezera + osm znaku LISTabbr/NLSTfull vpravo
menu_dir db "R-Rr 6-Rn 7-MD BR-UD SS/I-find DEL SPC J-jmp",0
menu_dir_len equ $-menu_dir-1
        ASSERT menu_dir_len <= line_length-20
        IFDEF next_browser_direct
next_browser_hint db "V-locl",0
        ENDIF

; Plny adresar: DE = presny pocet NEPRECTENYCH bajtu aktualniho bloku.
; Nez posleme dalsi AT, zahodime binarni zbytek a docteme jeho OK.
; ABOR/NOOP odstrani take zbyvajici FTP odpovedi pred dalsim PWD/LIST.
; Vstup az po zapisu markeru v adresarove bance, navrat pres pevnou RAM.
; Meni AF, BC, DE, HL; IX/IY a transfer_flag=3 zachovany.
dir_full_finish_bank:
        ld a,(dr_reply_pending)
        or a
        jr z,.abort
        ld b,d
        ld c,e
        call ftp_discard_payload
        xor a
        ld (dr_reply_pending),a
.abort  jp ftp_abort_transfer

; Aktualizace odpojeni az z idle/recovery, nikdy z vnitrku AT parseru.
ftp_idle_disconnected_bank:
        res     5,(ix+0)
        res     0,(ix+1)        ; odpojeny adresar uz nenabizet jako platny
        ld      hl,at_closed
        set     0,(hl)
        ld      a,"4"
        ld      (status_byte),a
        ld      hl,#2058        ; same disconnected markers as get_status_ftp
        ld      (current_host),hl
        ld      (current_login),hl
        xor     a
        ld      (current_host+2),a
        ld      (current_login+2),a
        ld      (block_asci+1),a
        ld      a,(status_byte)
        ld      (block_asci),a
        ld      de,block_asci
        ld      hl,txt_adr_speed_login+35
        call    PRINTHL         ; i cislo STATUS musi prestat ukazovat 3
        call    cls_9           ; odstranit vypis, necekat na dalsi uzivatelovu akci
        call    print_ftp_status
        jp      print_title    ; uvodni napis misto neplatne cesty DIR; zadne PWD

; Prava cast radku pod adresarem; AF/BC/HL meni, DE zachova.
menu_filter_colour:
        ld hl,#5A0A
        ld b,22
        jp find_status_bank.colour

wifi_upgrade_bank:
        ld de,wifi_upgrade_text
        call print_ez2
        call akey
        jp clear_edit_zone
wifi_upgrade_text db "CIPRECVMODE failed. Upgrade WiFi FW.",0
