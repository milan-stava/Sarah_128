; Globalni volby pred profily; pouze pri startu, ne pri G/S/A/D.
; HL=nulou ukonceny CFG. Meni AF/BC/DE/HL, IX zachova.
; Chybejici sekce/klic nebo neplatna hodnota ponecha puvodni bit.
cfg_global_settings:
        call cfg_get_line
        ret c
        ld de,cfg_settings_header
        call cfg_match_key
        ret c
        ld a,b
        or c
        ret nz
.next: ld hl,(cfg_next_line)
        call cfg_get_line
        ret c
        push hl
        push bc
        ld de,cfg_autoconnect_key
        call cfg_match_key
        jr c,.wifi
        pop de
        pop de
        ld de,#0202            ; maska 2, Autoconnect ma obraceny bit
        jr .value
.wifi: pop bc
        pop hl
        ld de,cfg_keepwifi_key
        call cfg_match_key
        ret c                  ; zacatek profilu / konec sekce
        ld de,8                ; maska 8, KeepWifi ma primy bit
.value: dec bc
        ld a,b
        or c
        jr nz,.next            ; pouze jediny znak 0/1
        ld a,(hl)
        sub "0"
        cp 2
        jr nc,.next
        or a
        ld a,d
        jr z,.apply
        xor e
.apply: ld b,a
        ld a,e
        cpl
        ld hl,flag1
        and (hl)
        or b
        ld (hl),a
        jr .next
cfg_settings_header db "[Settings]",0
cfg_autoconnect_key db "Autoconnect=",0
cfg_keepwifi_key db "KeepWifi=",0
