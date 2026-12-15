; Format: verze + volitelny popis, ESX TAP, BSDOS TAP, NEXT TAP.
; Cte jen prvni blok; dalsi vydani v souboru ignoruje.
; Verze MAJOR.MINOR: obe casti 0..65535, porovnani ciselne.
update_version_major equ 2
update_version_minor equ 0
update_info_limit equ 4096

; HL = nulou ukonceny prefix manifestu. Buffer smi byt zmenen.
; OUT C = chybny format, NC/A=1 novejsi, NC/A=0 stejna/starsi.
; update_filename ukazuje na jmeno pro toto sestaveni.
; Meni AF, BC, DE, HL; IX/IY zachovany. Vse v RAM6.
update_parse_manifest:
        ld (update_next_line),hl
        ld (update_release),hl
        ld de,0
        ld (text_length),de      ; nula = stary format bez poznamek
        call update_line
        ret c
        call update_number
        ret c
        ld (update_major),de
        ld a,(hl)
        cp "."
        jr nz,update_invalid
        inc hl
        call update_number
        ret c
        ld (update_minor),de
        ld a,(hl)
        cp "."                 ; povoleno i "2.0. (release on ...)"
        jr nz,.suffix
        inc hl
        ld a,(hl)
.suffix or a
        jr z,.files
        cp " "
        jr nz,update_invalid
.files:
        ld hl,(update_next_line)
        ld a,(hl)
        cp 13
        jr z,.notes
        cp 10
        jr nz,.names            ; stary ctyrradkovy format
.notes:
        call update_any_line    ; prazdny radek za verzi
        ret c
.note_line:
        call update_any_line
        ret c
        ld a,(hl)
        or a
        jr nz,.note_line
        ld de,(update_release)
        or a
        sbc hl,de
        ld (text_length),hl     ; originalni text RAM4, bez nazvu TAP/historie
.names:
        call update_line
        ret c
        IFNDEF bs_dos
        ld (update_filename),hl
        ENDIF
        call update_line
        ret c
        IFDEF bs_dos
        ld (update_filename),hl
        ENDIF
        call update_line         ; NEXT ma rezervovany treti radek
        ret c
        IFDEF zx_next
        ld (update_filename),hl
        ENDIF
        ld hl,(update_major)
        ld de,update_version_major
        or a
        sbc hl,de
        jr c,.old
        jr nz,.new
        ld hl,(update_minor)
        ld de,update_version_minor
        or a
        sbc hl,de
        jr c,.old
        jr z,.old
.new:   ld a,1
        or a
        ret
.old:   xor a
        ret
update_invalid:
        scf
        ret

; Nejvyse 63 tisknutelnych znaku na radek, CRLF/LF/CR nebo konec souboru.
; Prazdny radek mezi 4 povinnymi radky neni povolen.
update_line:
        call update_any_line
        ret c
        ld a,(hl)
        or a
        ret nz
        scf
        ret
update_any_line:
        ld hl,(update_next_line)
        push hl
        ld b,64
.scan:  ld a,(hl)
        or a
        jr z,.end
        cp 13
        jr z,.end
        cp 10
        jr z,.end
        cp 32
        jr c,.bad
        cp 127
        jr nc,.bad
        inc hl
        djnz .scan
.bad:   pop hl
        scf
        ret
.end:   ld a,(hl)
        ld (hl),0
        or a
        jr z,.next
        inc hl
        cp 13
        jr nz,.next
        ld a,(hl)
        cp 10
        jr nz,.next
        inc hl
.next:  ld (update_next_line),hl
        pop hl
        or a
        ret

; Vyuziva stejny kontrolovany prevod jako CFG, bez prepisovani oddelovace.
; OUT NC/DE=cislo, HL=oddelovac; C=chybi cislice nebo preteceni.
update_number:
        ld a,(hl)
        sub "0"
        cp 10
        jr nc,update_invalid
        call cfg_decimal_prefix
        ex de,hl
        ret

update_next_line dw 0
update_release dw 0
update_filename dw 0
update_major dw 0
update_minor dw 0
