; Next LFN handling in bank6. Fixed exp_name survives mapping the data bank.
; IN: INPBUFF remote name, zero terminated or space-padded by the editor.
; OUT: exp_name ASCIIZ, up to255 bytes. AF/BC/DE/HL changed, IX preserved.
next_local_name_bank:
        call input_l_count
        ld de,exp_name
        ld a,b
        or c
        jr z,.end
        ldir
.end:   xor a
        ld (de),a
        ret

; Find an unused local name. On collision prefix 00001_, 00002_, ...
; At maximum length retain the last249 original bytes (including extension).
; Never treat access/I/O errors as "not found", never wrap the counter.
; AF/BC/DE/HL/IX changed; caller restores IX after save_file_head.
next_unique_name_bank:
        ld hl,0
        ld (next_name_counter),hl
.probe:
        ld a,(DefaultDrive)
        ld ix,exp_name
        ld de,_11byte_buffer
        IFDEF next_dot
        call dot_stat_api
        ELSE
        rst 8
        db F_STAT
        ENDIF
        jr nc,.exists
        cp 5
        ret z
        jp d_err
.exists:
        ld hl,(next_name_counter)
        ld a,h
        or l
        jr nz,.number
        ld hl,exp_name
        call count_com_len      ; HL points to terminator, BC=length
        ld a,c
        cp 250
        jr c,.short
        ld bc,249               ; omit at most6 leading bytes for prefix space
.short:
        inc bc                  ; include terminator
        ld de,exp_name+5
        ex de,hl
        add hl,bc               ; destination end = exp_name+6+length
        ex de,hl
        lddr
        ld hl,0
.number:
        inc hl
        ld a,h
        or l
        jp z,d_err              ; 65535 collisions: do not wrap and overwrite
        ld (next_name_counter),hl
        ld ix,flag1
        set 7,(ix+0)
        ld de,exp_name
        call HL2ASCII_00000      ; existing fixed-width decimal converter
        ld a,"_"
        ld (de),a
        jr .probe
next_name_counter dw 0
