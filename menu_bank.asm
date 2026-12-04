; All main-screen shortcuts, including local G/K on both DOS variants.
; Dynamic A/W status offsets remain compatible with the existing printers.
print_menu_bank:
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
        jr      nz,.directory
        ld      hl,txt_adr_menu1
        ld      de,menu1
        call    PRINTHL
        ld      hl,txt_adr_menu2
        ld      de,menu2
        call    PRINTHL
        ld      hl,txt_adr_meziradek
        ld      de,menu3
        jp      PRINTHL
.directory:
        call filter_status_bank
        ret nz
        ld      hl,txt_adr_dir_info+22
        ld      de,menu_dir
        jp      PRINTHL
menu1 db "F-file T-start A-YES H-host E-usr P-pw U-up S-sz Q-q G-CFG K-Hlp",0
        ASSERT $-menu1-1 <= line_length
menu2 db "W-wifi OFF L/ssL-in O-off V-save D-down C-cmd R-read Z-Txt B-flt",0
        ASSERT $-menu2-1 <= line_length
menu3 db "ssP-pw CS/ssD-get N/ssN-list CS/ssM-mark Arrows-mv J-go CS+U-Upd",0
        ASSERT $-menu3-1 <= line_length
menu_dir db "I-find Sp-M ZX-roll 6-Rn 7-MD Del Br-U Ent",0
menu_dir_len equ $-menu_dir-1
        ASSERT menu_dir_len <= line_length-22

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
