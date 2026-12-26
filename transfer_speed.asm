; Rychlost prenosu v KiB/s. Spolecna pro download a upload.
; Pocitat jen potvrzene bloky UART, bez preruseni a bez dalsich FTP prikazu.
; Vzorkovani RTC po 2KB data (Next po 4KB), novy udaj pri zmene sekundy.
speed_started db 0
speed_second db #FF
speed_gate db 0
speed_bytes dd 0
speed_last_kib dw 0
speed_text db " --KB/s",0

speed_begin:
        ld a,(speed_started)
        or a
        ret nz
        inc a
        ld (speed_started),a
        xor a
        ld (speed_gate),a
        ld hl,0
        ld (speed_bytes),hl
        ld (speed_bytes+2),hl
        ld a,#FF
        ld (speed_second),a
        call speed_unknown
        call speed_sample
        jp speed_draw

speed_upload_chunk:
        ld bc,(ftp_upl_len)
        jr speed_add_chunk
speed_download_chunk:
        ld bc,(rest_chunk)
speed_add_chunk:
        push af
        ld a,(speed_started)
        or a
        jr z,.done
        ld hl,(speed_bytes)
        add hl,bc
        ld (speed_bytes),hl
        ld hl,(speed_bytes+2)
        ld bc,0
        adc hl,bc
        ld (speed_bytes+2),hl
        ld a,(speed_bytes+1)
        IFDEF zx_next
        and #F0
        ELSE
        and #F8
        ENDIF
        ld hl,speed_gate
        cp (hl)
        jr z,.done
        ld (hl),a
        call speed_sample
        call nz,speed_draw
.done:  pop af
        ret

; Rozdil kumulativniho KiB modulo 65536. Pri beznem UARTu se mezi
; vzorky nikdy neprenese 64 MiB. Delit skutecnym poctem uplynulych sekund.
speed_sample:
        ld a,(speed_bytes+1)
        ld de,(speed_bytes+2)
        srl d
        rr e
        rra
        srl d
        rr e
        rra
        ld h,e
        ld l,a
        push hl
        call speed_clock
        jr c,.invalid
        ld e,a
        ld a,(speed_second)
        cp #FF
        jr z,.baseline
        ld d,a
        ld a,e
        sub d
        jr nc,.elapsed
        add a,60
.elapsed:
        or a
        jr z,.same
        ld c,a
        ld a,e
        ld (speed_second),a
        pop hl
        ld de,(speed_last_kib)
        ld (speed_last_kib),hl
        or a
        sbc hl,de
        ld e,c
        ld d,0
        ld bc,0
.divide:
        or a
        sbc hl,de
        jr c,.limit
        inc bc
        ld a,b
        cp 4
        jr c,.divide
.limit: ld hl,999
        or a
        sbc hl,bc
        jr nc,.store
        ld bc,999
.store: ld h,b
        ld l,c
        call speed_format
        ld a,1
        or a
        ret
.baseline:
        ld a,e
        ld (speed_second),a
        pop hl
        ld (speed_last_kib),hl
        xor a
        ret
.same:  pop hl
        xor a
        ret
.invalid:
        pop hl
        ld a,(speed_second)
        inc a
        ret z                   ; neplatny RTC uz ma prazdny udaj
        ld a,#FF
        ld (speed_second),a
        call speed_unknown
        ld a,1
        or a
        ret

; A = sekundy 0..59, C=RTC neplatny. DI zustava zachovano.
speed_clock:
        IFDEF zx_next
        IFDEF next_dot
        call dot_getdate_api
        ELSE
        rst 8
        db #8E
        ENDIF
        ret c
        ld a,h
        cp 60
        ccf
        ret
        ELSE
        ld bc,#0103             ; RTC72421: desitky sekund (BCD)
        in a,(c)
        and 7
        cp 6
        jr nc,.bad
        ld d,a
        dec b
        in a,(c)
        and 15
        cp 10
        jr nc,.bad
        ld e,a
        inc b
        in a,(c)
        and 7
        cp d                    ; pretoceni desitek behem cteni
        jr nz,.bad
        add a,a
        add a,a
        add a,d
        add a,a
        add a,e
        or a
        ret
.bad:   scf
        ret
        ENDIF

; Prevod pouze pri novem vzorku, stale cislo pak jen prekreslujeme.
speed_format:
        ld de,speed_text
        set 7,(ix+0)
        call HL2ASCII_000
        ld hl,speed_text
        ld a,(hl)
        cp "0"
        ret nz
        ld (hl)," "
        inc hl
        ld a,(hl)
        cp "0"
        ret nz
        ld (hl)," "
        ret
speed_unknown:
        ld hl,speed_text
        ld (hl)," "
        inc hl
        ld (hl),"-"
        inc hl
        ld (hl),"-"
        ret
; Sedm znaku na konci dolniho radku, pred Wi-Fi indikatorem.
; F:65535/65535 D:65535/65535 4294967295/4294967295 100% se vejde vlevo.
speed_draw:
        ld a,(speed_started)
        or a
        ret z
        ld hl,txt_adr_edit_zone2+55
        ld de,speed_text
        jp PRINTHL
