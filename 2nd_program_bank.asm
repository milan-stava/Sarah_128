; Second program bank (RAM 6). CFG startup and runtime profile selection.
; All entries require bank 6 mapped. No directory paging calls from this bank.

;zatim zde mame:
;1)prace s CFG souborem, nacteni profilu, zobrazeni profilu, vyber profilu, zobrazeni vybraneho profilu
;2)praci s TAPkou
;3)spusteni snapu SNA a Z80

load_cfg:
        call    cfg_read_file
        ret     c
        jp      parse_cfg

; B=1: ziva relace, nacist jen globalni volby; B=0: take vychozi profil.
; Chybejici CFG ponecha nastaveni. Pri G se globalni volby nenacitaji.
load_cfg_startup:
        ld      a,(startup_cfg_pending)
        or      a
        ret     z
        xor     a
        ld      (startup_cfg_pending),a ; consume once, also on missing/invalid CFG
        push    bc
        call    cfg_read_file
        jr      c,.missing
        push    hl
        push    bc
        call    cfg_global_settings
        pop     bc
        pop     hl
        pop     af              ; A=puvodni B (ziva relace)
        or      a
        jr      nz,.keep
        call    parse_cfg
        ld      ix,flag1
        jp      cfg_show_settings
.missing:
        pop     bc
.keep:  ld      ix,flag1
        ret

        INCLUDE "cfg_settings_bank.asm"

; Reuse the existing BS-DOS loader, without applying Default=1 during browsing.
; OUT: NC, HL=buffer, BC=length, zero-terminated; C=missing/oversized/empty CFG.
cfg_read_file:
        ld      hl,cfg_name
        IFDEF bs_dos
	call	file_exist+3
	jr      nz,.bad

	call	load_init
        ELSE
        call    cfg_esx_open
        ret     c
        ENDIF
.check_size:
        ld      hl,(blen+2)
        ld      a,h
        or      l
        jr      nz,.bad
        ld      hl,(flen)
        dec     hl
        ld      de,cfg_capacity
        or      a
        sbc     hl,de
        jr      nc,.bad

.load_body:                     ; CFG remains in bank-6 workspace
        IFDEF bs_dos
	ld	ix,cfg_file_here
	push	ix
	call	load_file+4		;nahraj cfg soubor

	ld	bc,(flen)
	pop	hl
        ELSE
        call    cfg_esx_read
        ret     c
        ENDIF
	push    hl
	add	hl,bc
	ld	(hl),0			;uzavri konfigurak nulou
        pop     hl
        or      a
        ret
.bad:
        IFNDEF bs_dos
        call    cfg_esx_close
        ENDIF
        scf
        ret

        IFNDEF bs_dos
        INCLUDE "cfg_esxdos_bank.asm"
        ENDIF


; HL = buffer, BC = length. Check end+1 before writing the sentinel.
; The whole selected profile is validated before the second (apply) pass.
; CR/LF/CRLF, comments, blank lines, final line without EOL are supported.
parse_cfg:
        push    hl
        add     hl,bc
        jr      c,.bad
        ld      (hl),0
        pop     hl
        ld      (cfg_next_line),hl
.find:
        ld      hl,(cfg_next_line)
        call    cfg_get_line
        ret     c
        ld      de,cfg_default
        call    cfg_match_key
        jr      c,.find
        ld      a,b
        or      c                       ; exact Default=1, no trailing characters
        jr      nz,.find
.found:
        ld      hl,(cfg_next_line)
        ld      (cfg_profile_start),hl
        xor     a
        ld      (cfg_apply),a
        jr      cfg_profile
.bad:
        pop     hl
        scf
        ret

cfg_profile:
        ld      ix,cfg_fields
.field:
        push    ix
        pop     de                      ; key stored inline with its descriptor
        ld      a,(de)
        or      a
        jr      z,.done
        ld      hl,(cfg_next_line)
        call    cfg_get_line            ; DE (key) preserved
        ret     c
        call    cfg_match_key
        ret     c
        inc     de                      ; DE = destination/limit/policy
        push    de
        pop     ix
        ld      a,b
        or      a
        jr      nz,.bad
        ld      a,(ix+2)
        cp      c
        jr      c,.bad                 ; reject oversized values, no truncation
        ld      a,c
        or      a
        jr      nz,.nonempty
        bit     1,(ix+3)
        jr      nz,.bad
        jr      .validated
.nonempty:
        bit     2,(ix+3)
        jr      z,.validated
        push    bc
        push    hl
        call    cfg_decimal
        ld      (cfg_number),hl
        pop     hl
        pop     bc
        ret     c
        bit     1,(ix+3)               ; Port must be 1..65535; Start allows 0
        jr      z,.validated
        ld      de,(cfg_number)
        ld      a,d
        or      e
        jr      z,.bad
.validated:
        ld      a,(cfg_apply)
        or      a
        jr      z,.next
        ld      a,c
        or      a
        jr      nz,.store
        bit     0,(ix+3)               ; empty File/Start keep existing values
        jr      nz,.next
.store:
        ld      e,(ix+0)
        ld      d,(ix+1)
        bit     3,(ix+3)
        jr      nz,.word
        inc     bc                      ; copy EOL too, then replace it with zero
        ldir
.terminate:
        xor     a
        dec     de
        ld      (de),a
        jr      .next
.word:
        ld      hl,(cfg_number)
        ld      a,l
        ld      (de),a
        inc     de
        ld      a,h
        ld      (de),a
.next:
        ld      de,4
        add     ix,de
        jr      .field
.bad:
        scf
        ret
.done:
        ld      a,(cfg_apply)
        or      a
        ret     nz                     ; second pass finished, NC
        inc     a
        ld      (cfg_apply),a
        ld      hl,(cfg_profile_start)
        ld      (cfg_next_line),hl
        jp      cfg_profile

; HL = next line. OUT: HL = first nonblank character; cfg_next_line = EOL/EOF.
; DE preserved, BC = line length. Sentinel bounds scans. Leading whitespace OK.
cfg_get_line:
.next:
        ld      a,(hl)
        or      a
        jr      z,.eof
        cp      " "+1
        jr      c,.skip
        cp      ";"
        jr      z,.comment
        push    hl
        call    cfg_line_end
        ld      (cfg_next_line),hl
        pop     hl
        or      a
        ret
.comment:
        call    cfg_line_end
        jr      .next
.skip:
        inc     hl
        jr      .next
.eof:
        scf
        ret

cfg_line_end:
        ld      bc,0
.scan:
        ld      a,(hl)
        or      a
        ret     z
        cp      13
        ret     z
        cp      10
        ret     z
        inc     hl
        inc     bc
        jr      .scan

; HL = line, DE = zero-terminated key. NC/HL = value, C = wrong key.
cfg_match_key:
        ld      a,(de)
        or      a
        ret     z
        cp      (hl)
        jr      nz,.bad
        inc     hl
        inc     de
        dec     bc                      ; remaining line length = value length
        jr      cfg_match_key
.bad:
        scf
        ret

; Checked decimal conversion. Rejects nondigits and >65535 (no wraparound).
cfg_decimal:
        call    cfg_decimal_prefix
        ret     c
        ld      a,(de)
        or      a
        ret     z
        cp      13
        ret     z
        cp      10
        ret     z
        scf
        ret

; Sdileny prevod ciselneho prefixu pro CFG i update MAJOR.MINOR.
; HL=vstup; NC/HL=0..65535, DE=prvni necislice; C=preteceni.
cfg_decimal_prefix:
        ex      de,hl
        ld      hl,0
.digit:
        ld      a,(de)
        sub     "0"
        cp      10
        ret     nc
        inc     de
        ld      b,h
        ld      c,l
        add     hl,hl
        ret     c
        add     hl,hl
        ret     c
        add     hl,bc
        ret     c
        add     hl,hl
        ret     c
        add     a,l
        ld      l,a
        jr      nc,.digit
        inc     h
        jr      nz,.digit
.bad:
        scf
        ret

cfg_default:    db "Default=1",0

; Key, destination, maximum value length, policy:
; bit 0 keep if empty, bit 1 required/nonzero, bit 2 numeric, bit 3 word store.
cfg_fields:
        db "Name=",0
        dw cfg_profile_name
        db 31,0
        db "Host=",0
        dw host_url
        db 45,2
        db "Port=",0
        dw ftp_port
        db 5,6
        db "User=",0
        dw var_user
        db 31,0
        db "Pass=",0
        dw var_pasw
        db 31,0
        db "File=",0
        dw var_name
        db 56,1
        db "Start=",0
        dw var_start
        db 5,13
        db 0

cfg_next_line:      dw 0
cfg_profile_start:  dw 0
cfg_number:         dw 0
cfg_apply:          db 0
cfg_marker:         db " "
cfg_profile_name:   ds 32

; G selector/editor (first 32 profiles). Returns with IX=flag1. A temporary
; bank-6 snapshot survives the name editor's INPBUFF. Every preview starts
; from that snapshot (empty File/Start
; therefore keep the settings from entry, not those of another preview).
cfg_browser:
        xor     a
        ld      (cfg_accepted),a
        ld      hl,var_name
        ld      de,cfg_snapshot
        ld      bc,cfg_settings_len
        ldir
        ld      hl,ftp_port
        ld      bc,6
        ldir
        ld      hl,cfg_profile_name
        ld      bc,32
        ldir
        call    cfg_read_file
        jp      c,.missing
        xor     a
        ld      (cfg_selected),a
        ld      (cfg_top),a
        ld      b,a
        call    cfg_seek_profile
        jp      c,.missing
        ld      ix,flag1
        call    cfg_draw_profiles
.preview:
        call    cfg_preview
        call    cfg_draw_cursor
.keys:
        call    KEYSCAN
        cp      "b"
        jr      nz,.cfg_keys
        call    bookmarks_bank
        jp      c,.cancel
        cp      2
        jr      nz,.bookmarks_back
        ld      (cfg_accepted),a
        jp      cfg_close
.bookmarks_back:
        call    cfg_draw_profiles
        jp      .preview
.cfg_keys:
        cp      "s"
        jr      z,.edit
        cp      "a"
        jr      z,.edit
        cp      "d"
        jr      nz,.ordinary
.edit:
        call    cfg_edit_profile
        jp      c,.cancel        ; failed reload: never edit an empty substitute
        ld      ix,flag1
        call    cfg_draw_profiles
        jp      .preview
.ordinary:
        cp      1
        jr      z,.cancel
        cp      13
        jr      nz,.move
        ld      a,(cfg_valid)
        or      a
        jr      z,.keys
        ld      (cfg_accepted),a
        jr      cfg_close
.move:
        ld      hl,cfg_selected
        ld      b,(hl)
        cp      11
        jr      nz,.down
        ld      a,b
        or      a
        jr      z,.keys
        dec     b
        jr      .select
.down:
        cp      10
        jr      nz,.keys
        inc     b
        bit     5,b
        jr      nz,.keys
        push    bc
        call    cfg_seek_profile
        pop     bc
        jr      c,.keys
.select:
        push    bc
        call    cfg_hide_cursor
        pop     bc
        ld      a,b
        ld      (cfg_selected),a
        ld      hl,cfg_top
        sub     (hl)
        cp      8
        jp      c,.preview             ; move only the cursor inside the window
        jr      nz,.above             ; row -1: reveal the preceding profile
        inc     (hl)
        ld      a,15                   ; row 8: reveal the next profile below
        jr      .scroll
.above:
        dec     (hl)
        ld      a,8
.scroll:
        ld      (cfg_draw_row),a
        call    cfg_scroll
        ld      a,(cfg_selected)
        ld      b,a
        call    cfg_seek_profile
        call    cfg_draw_name
        jp      .preview
.missing:
        ld      ix,flag1
        ld      de,cfg_missing_text
        call    print_ez1
        call    akey1
.cancel:
        call    cfg_restore_settings
        call    cfg_show_settings
cfg_close:
        call    cfg_clear_window
        ld      hl,txt_adr_mezera
        ld      de,spaces
        call    PRINTHL
        ld      a,(cfg_accepted) ; 1=ENTER confirmed, 0=cancel/missing
        ret
cfg_accepted db 0

; Find Name= lines directly in the CFG; no duplicate directory/index table.
; OUT: HL=Name line, DE=name value, BC=value length, C=EOF.
cfg_find_name:
        ld      a," "
        ld      (cfg_marker),a
.next:
        call    cfg_get_line
        ret     c
        push    hl
        ld      de,cfg_fields           ; first descriptor starts with Name=
        call    cfg_match_key
        pop     de
        jr      nc,.found
        ex      de,hl
        ld      de,cfg_default
        call    cfg_match_key
        jr      c,.advance
        ld      a,b
        or      c
        jr      nz,.advance
        ld      a,"*"
        ld      (cfg_marker),a
.advance:
        ld      hl,(cfg_next_line)
        jr      .next
.found:
        ex      de,hl
        ret

; B=zero-based profile index (0..31). Rescanning saves a pointer table.
cfg_seek_profile:
        ld      hl,cfg_file_here
.next:
        push    bc
        call    cfg_find_name
        pop     bc
        ret     c
        ld      a,b
        or      a
        ret     z
        dec     b
        ld      hl,(cfg_next_line)
        jr      .next

cfg_draw_profiles:
        call    cfg_clear_window
        ld      hl,txt_adr_mezera
        ld      de,cfg_title
        call    PRINTHL
        ld      a,(cfg_top)
        ld      b,a
        call    cfg_seek_profile
        ret     c
        ld      a,8
        ld      (cfg_draw_row),a
.row:
        call    cfg_draw_name
        ld      hl,cfg_draw_row
        inc     (hl)
        ld      a,(hl)
        cp      16
        ret     z
        ld      hl,(cfg_next_line)
        call    cfg_find_name
        ret     c
        jr      .row

; DE=name value, cfg_draw_row=text row. Used for initial fill and one new row.
cfg_draw_name:
        ld      hl,cfg_profile_name
        ld      b,31
.copy:
        ld      a,(de)
        or      a
        jr      z,.end_name
        cp      13
        jr      z,.end_name
        cp      10
        jr      z,.end_name
        ld      (hl),a
        inc     hl
        inc     de
        djnz    .copy
.end_name:
        ld      (hl),0
        ld      a,(cfg_draw_row)
        ld      h,a
        ld      l,0
        ld      de,cfg_marker
        jp      PRINTHL

; A=8 scrolls down, A=15 scrolls up. Copy overlapping pixels in the safe
; direction and clear only the newly exposed row. Cursor is already removed.
cfg_scroll:
        IFDEF hgfx64x24
        push    af
        ld      hl,0
        ld      (VIDEO_REGS.OFFSET_X),hl
        ld      (VIDEO_REGS.OFFSET_X_R),hl
        ld      l,64
        ld      (VIDEO_REGS.OFFSET_Y),hl
        ld      (VIDEO_REGS.OFFSET_Y_R),hl
        ld      a,#FF
        ld      (VIDEO_REGS.MASK),a
        ld      a,PLANAR_MODE_COPY
        ld      (VIDEO_REGS.PLANAR_MODE),a
        pop     af
        ENDIF
        cp      8
        IFDEF hgfx64x24
        ld      hl,SCR_ADDR+3583
        ld      de,SCR_ADDR+4095
        ELSE
        ld      hl,#48DF
        ld      de,#48FF
        ENDIF
        ld      a,#B8                  ; LDDR when the content moves down
        jr      z,.copy
        IFDEF hgfx64x24
        ld      hl,SCR_ADDR+512
        ld      de,SCR_ADDR
        ELSE
        ld      hl,#4820
        ld      de,#4800
        ENDIF
        ld      a,#B0                  ; LDIR when the content moves up
.copy:
        ld      (.transfer+1),a        ; bank 6 is writable RAM
.stripe:
        IFDEF hgfx64x24
        ld      bc,3584                ; seven 512-byte HGFX character rows
        ELSE
        push    hl
        push    de
        ld      bc,224                 ; seven 32-byte ZX rows per pixel stripe
        ENDIF
.transfer:
        ldir
        IFDEF hgfx64x24
        ld      a,PLANAR_MODE_ATTR
        ld      (VIDEO_REGS.PLANAR_MODE),a
        ld      a,(cfg_draw_row)
        ld      c,a
        ld      b,1
        call    cls_9_lines
        jp      set_hgfx_ink_planar
        ELSE
        pop     de
        pop     hl
        inc     h
        inc     d
        bit     3,h
        jr      nz,.stripe             ; #48..#4F, stop on #50
        ld      a,(cfg_draw_row)
        sub     8
        rrca
        rrca
        rrca
        ld      l,a
        ld      h,#48
        ld      b,8
        jp      cls_9_lines
        ENDIF

cfg_clear_window:
        IFDEF hgfx64x24
        ld      a,#FF                  ;clear text, markers and old cursor plane
        ld      (VIDEO_REGS.MASK),a
        ENDIF
        call    cls_9
        IFDEF hgfx64x24
        jp      set_hgfx_ink_planar
        ELSE
        ld      hl,#5900
        ld      de,#5901
        ld      bc,255
        ld      (hl),7
        ldir
        ret
        ENDIF

; Use the directory's full-width renderer, skipping its bank-mapping prelude.
cfg_draw_cursor:
        IFDEF hgfx64x24
        ld      bc,unmark_cursor
        ELSE
        ld      a,unmark_cursor
        ENDIF
        jr      cfg_cursor
cfg_hide_cursor:
        IFDEF hgfx64x24
        ld      bc,unmark_no_curs
        ELSE
        ld      a,unmark_no_curs
        ENDIF
cfg_cursor:
        push    af
        ld      a,(cfg_selected)
        ld      hl,cfg_top
        sub     (hl)
cfg_cursor_position:           ; A=radek 0..7, barva AF ulozena na zasobniku
        rrca
        rrca
        rrca
        ld      l,a
        ld      h,#59
        pop     af
        IFDEF hgfx64x24
        ld      e,planar_kurzor
        ENDIF
        jp      draw_cursor_row

cfg_preview:
        call    cfg_restore_settings
        ld      hl,cfg_selected
        ld      b,(hl)
        call    cfg_seek_profile
        ld      (cfg_next_line),hl
        ld      (cfg_profile_start),hl
        xor     a
        ld      (cfg_apply),a
        call    cfg_profile
        ld      a,1
        jr      nc,.valid
        xor     a
.valid:
        ld      (cfg_valid),a
        call    cfg_show_settings
        ld      de,cfg_help_text
        call    print_ez1
        ld      de,ftp_port
        call    PRINT
        ld      a,(cfg_valid)
        or      a
        ret     nz
        ld      hl,txt_adr_edit_zone2
        ld      de,cfg_invalid_text
        jp      PRINTHL

cfg_restore_settings:
        ld      hl,cfg_snapshot
        ld      de,var_name
        ld      bc,cfg_settings_len
        ldir
        ld      de,ftp_port
        ld      bc,6
        ldir
        ld      de,cfg_profile_name
        ld      bc,32
        ldir
        ret

cfg_show_settings:
        ld      ix,flag1
        call    prn_file_start
        jp      prn_host_usr_psw

cfg_settings_len equ cfg_settings_end-var_name
        ASSERT cfg_settings_len+6+32 <= 256
cfg_selected:       db 0
cfg_top:            db 0
cfg_draw_row:       db 0
cfg_valid:          db 0
cfg_help_text:      db "S=Save A=Add D=Default B=Bookmarks Enter=Use Port: ",0
cfg_missing_text:   db "CFG missing/invalid",0
cfg_invalid_text:   db "Invalid CFG profile",0
cfg_title:          db "Your profiles:",0

        INCLUDE "cfg_edit_bank.asm"
        INCLUDE "bookmarks_bank.asm"


;2) prace s TAPkou
        IFDEF bs_dos
work_tap	di
        bit     6,(ix+3)
        jr      z,.relocate
        ld      hl,(item_counter)
        ld      (dir_restore_item),hl
        ld      a,(wind_curs_item)
        ld      (dir_restore_row),a
.relocate:
		ld	hl,tapmaster_start
		ld	de,#4000
		push	de
		ld	bc,tapmaster_len
		ldir
		ret				;JP to TAPmaster
tapmaster_start	DISP	#4000
tapmaster
		include	"tapmaster.asm"		;here hand over to TAPmaster completely
tapmaster_len	equ	$-tapmaster
        ENT                     ; resume physical bank-6 assembly address
        ASSERT $ == tapmaster_start+tapmaster_len
        ASSERT tapmaster_len > 0
        ASSERT #4000+tapmaster_len <= SPCKO-64
;to je cele pro TAPku

; Idle menu on row 22. That row belongs to prompts/progress during actions;
; clear it before dispatching a key and restore settings on the next idle scan.
tap_options_keyboard_bank:
        call    tap_options_show
        call    KEYSCAN
        or      a
        ret     z
        push    af
        call    clear_edit_zone
        xor     a
        ld      (tap_options_visible),a
        pop     af
        cp      ">"             ; SS+T in the existing INKEY table
        jr      z,.delete
        cp      "T"             ; CS+T; plain T remains the start-address input
        ret     nz
        ld      a,#40
        jr      .toggle
.delete ld      a,#20
.toggle xor     (ix+3)
        ld      (ix+3),a
        xor     a               ; consume the toggle; no other main-loop action
        ret

tap_options_show:
        ld      a,(tap_options_visible)
        or      a
        ret     nz
        call    clear_edit_zone ; remove any prompt/progress left by the action
        ld      a,"N"
        bit     5,(ix+3)
        jr      z,.delete
        ld      a,"Y"
.delete ld      (tap_options_delete),a
        ld      a,"Y"
        bit     6,(ix+3)
        jr      z,.run
        ld      a,"N"
.run    ld      (tap_options_run),a
        ld      hl,txt_adr_edit_zone2
        ld      de,tap_options_text
        call    PRINTHL
        ld      a,1
        ld      (tap_options_visible),a
        ; TAP napoveda vymazala i pravou pulku: obnovit Found/Marked.
        bit     0,(ix+1)
        ret     z
        jp      find_status_bank
tap_options_visible db 0
tap_options_text db "TAP: SS+T Delete="
tap_options_delete db "Y"
        db "  CS+T Run="
tap_options_run db "Y",0
        ASSERT $-tap_options_text-1 <= line_length

;3) spusteni snapu SNA a Z80
work_snap       ld	a,#63			;now jump into bsdos nmi menu and run snap
		out	(23),a

        ; VER contains ASCII minor-version digits; bit 7 marks inverse text.
        ld      a,(#26D2)
        and     #7F
        sub     "0"
        cp      10
        jr      nc,slb
        ld      b,a
        add     a,a
        add     a,a
        add     a,b
        add     a,a             ; tens * 10
        ld      b,a
        ld      a,(#26D3)
        and     #7F
        sub     "0"
        cp      10
        jr      nc,slb
        add     a,b
        cp      65
        jr      c,slb           ; accept 1.65..1.99, including 1.67

		ld	hl,(fnum)
		ld	(#5aa0),hl		;file number
		ld	sp,#57e2
;		jp	#d13			;load snap and JP back to nmi menu
		jp	#11DD			;start snap autoload, v kodu nmi navesti SA6


slb		ld	hl,txt_adr_edit_zone2
		ld	de,nmi_not_found_txt
                call    pts
                jp      snap_not_found

nmi_not_found_txt db "Unsupported NMI menu",0
        ENDIF

; Help je v RAM4 (max16KB), CFG nadale pouziva volne misto v RAM6.
help_bank:
        ld      hl,help_name
        IFDEF bs_dos
        call    file_exist+3
        jr      nz,.missing
        call    load_init
        ELSE
        call    cfg_esx_open
        jr      c,.missing
        ENDIF
        ld hl,(blen+2)
        ld a,h
        or l
        jr nz,.bad
        ld hl,(flen)
        dec hl
        ld de,#4000
        or a
        sbc hl,de
        jr nc,.bad
        IFNDEF bs_dos
        ld a,(cfg_esx_handle)
        ENDIF
        call help_read
        IFNDEF bs_dos
        jr c,.bad
        ld hl,(flen)
        or a
        sbc hl,bc
        jr nz,.bad
        call cfg_esx_close
        jr c,.missing
        ENDIF
        ld      ix,flag1
        ld hl,0
        ld (text_local_base),hl  ; existujici prohlizec pres text_fill/RAM4
        ld hl,(flen)
        ld (text_length),hl
        call    text_browse
        jr      .restore_ui
.bad:
        IFNDEF bs_dos
        call cfg_esx_close
        ENDIF
.missing ld     ix,flag1
        ld      hl,txt_adr_edit_zone2
        ld      de,help_missing
        call    pts
.restore_ui
        call    cls_4000
        call    print_screen_layout
        call    help_restore_status
        jp      print_title     ; directory is redrawn from fixed RAM after return
; Lokalni help musi fungovat i bez odpovidajiciho ESP. Obnovit ulozene
; udaje, nikoli provadet novy AT dotaz jen kvuli prekresleni obrazovky.
help_restore_status:
        ld de,speed
        ld hl,txt_adr_speed_login
        call PRINTHL
        bit 6,(ix+0)
        jr z,.status
        ld a,(ix+7)             ; skutecne nastavena rychlost, ne pozadovana
        call print_speed
.status:
        call print_ftp_status
        ld de,STATUS
        ld hl,txt_adr_speed_login+27
        call PRINTHL
        ld a,(status_byte)
        sub "2"
        cp 4
        jr c,.known
        ld a,"?"-"2"
.known: add a,"2"
        ld hl,txt_adr_speed_login+35
        jp CHAR
        IFDEF next_dot
help_name db "C:/SYS/SARAH/SARAH.HLP",0
help_missing db "SARAH.HLP missing/too large",0
        ELSE
        IFDEF bs_dos
help_name db "sara.hlp  "
        ELSE
help_name db "sara.hlp",0
        ENDIF
help_missing db "sara.hlp missing/too large",0
        ENDIF

        INCLUDE "text_viewer_bank.asm"
        INCLUDE "transfer_stats_bank.asm"
        IFNDEF bs_dos
        IFNDEF zx_next
        INCLUDE "esxdos_clipboard_bank.asm"
        ENDIF
        ENDIF

; Docasna data pouze v pracovni oblasti banky 6, neukladaji se do TAPu.
cfg_snapshot equ program_page_end
cfg_record equ cfg_snapshot+256
bm_path equ cfg_record+144      ; temporary 128 bytes inside existing scratch
cfg_file_here equ cfg_record+288
update_buffer equ cfg_record ; CS+U nepouziva editacni zaznam CFG
cfg_capacity equ #FC00-cfg_file_here ; rezerva na posledni 1KB sektor BS-DOS
        ASSERT cfg_capacity > 0
        ASSERT update_buffer+update_info_limit+1 <= #FC00
