; Pevne mosty: download mapuje RAM4 a nesmi se vratit primo do RAM6.
update_check:
        ld a,(PAGE128_STATE)
        push af
        ld a,program_page
        call PAGE128
        call update_check_bank
        pop af
        call PAGE128
        bit 0,(ix+1)            ; prepojeni zneplatnilo stary vypis
        call z,directory_retrieve ; stejna cesta jako R, sama hlida ftp_ready
        xor a
        ret

; IN: RX_buf=uspesna SIZE odpoved, INPBUFF=vzdalena cesta, exp_name=mistni.
; OUT A=transfer_flag, RAM6 znovu mapovana. Chyby mohou prejit do handleru.
update_download_file:
        call aft3
        call set_3_5mhz
        call passive_receive_off
        ld a,program_page
        call PAGE128
        call transfer_summary
        ld a,(transfer_flag)
        or a
        ret

; Prohlizec pouzije puvodni nedestruktivni text v RAM4. Navrat obrazovky
; muze premapovat adresar, proto tento kratky most musi byt v pevne RAM.
update_show_notes:
        ld hl,0
        ld (text_local_base),hl
        call text_browse
        call print_whole_screen
        bit 0,(ix+1)
        call nz,resume_directory_screen.cached
        ld a,program_page
        jp PAGE128
