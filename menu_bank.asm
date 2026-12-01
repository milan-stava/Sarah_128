; All main-screen shortcuts, including local G/K on both DOS variants.
; Dynamic A/W status offsets remain compatible with the existing printers.
print_menu_bank:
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
menu3 db "ssP-show CS/ssD-file N/ssN-list CS/ssM-mark Arrows-nav J-jump",0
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
