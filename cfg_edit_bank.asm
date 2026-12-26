; G: S ulozi vstupni nastaveni, A prida profil, D nastavi vychozi profil.
; Vse v bance 6. Soubor se meni az po validaci/capacity checku.
cfg_edit_profile:
        ld (cfg_edit_action),a
        cp "a"
        jr z,.add
        ld a,(cfg_valid)
        or a
        jp z,.invalid
        call cfg_edit_range
        jp c,.invalid
        ld hl,cfg_profile_name
        ld de,cfg_edit_name
        ld bc,32
        ldir
        ld a,(cfg_edit_action)
        cp "d"
        jp z,.set_default
        ld hl,(cfg_range_start)
        call cfg_trim_eol
        ld (cfg_range_start),hl
        jr .settings
.add:
        ld b,31
        call cfg_seek_profile
        jp nc,.invalid           ; browser supports at most 32 profiles
        ld hl,cfg_file_here
        ld b,0
.count: push bc
        call cfg_find_name
        pop bc
        jr c,.counted
        inc b
        ld hl,(cfg_next_line)
        jr .count
.counted:
        ld a,b
        ld (cfg_new_index),a
        xor a
        ld (cfg_edit_name),a
        ld de,cfg_name_prompt
        call print_ez1
        ld de,cfg_edit_name
        ld c,31
        call input_line_edit_limit
        jr nz,.name_ok
        or a
        ret
.name_ok:
        ldir
        xor a
        ld (de),a
        call cfg_edit_eof
        call cfg_trim_eol        ; replace trailing EOLs with exactly two blank lines
        ld (cfg_range_start),hl
        call cfg_edit_eof
        ld (cfg_range_end),hl
        ld a,"0"
        ld (cfg_record_default),a
.settings:
        call cfg_restore_settings
        ld hl,cfg_edit_name
        ld de,cfg_profile_name
        ld bc,32
        ldir
.build:
.serialize:
        call cfg_make_record
        jr c,.invalid
        ; Validate generated fields with the existing two-pass parser.
        ld hl,(cfg_record_fields) ; Name= follows the emitted header
        ld (cfg_next_line),hl
        ld (cfg_profile_start),hl
        xor a
        ld (cfg_apply),a
        call cfg_profile
        jr c,.invalid
        call cfg_replace_record
        jr c,.invalid
.write:
        call cfg_write_file
        ld ix,flag1
        jr c,.disk_error
        ld a,(cfg_edit_action)
        cp "a"
        jr nz,.saved
        ld a,(cfg_new_index)
        ld (cfg_selected),a
.saved:
        ld de,cfg_saved_text
        jr .message
.disk_error:
        ld de,cfg_write_error
        jr .message
.invalid:
        ld de,cfg_edit_error
.message:
        ld ix,flag1
        call print_ez1
        call akey1
        ; Reload disk after success/failure: no uncommitted in-memory edits.
        call cfg_read_file
        ret c                   ; caller cancels menu; original settings restored
.loaded:
        ld a,(cfg_selected)
        ld (cfg_top),a
        or a
        ret
.set_default:
        ld hl,(cfg_default_ptr)
        ld a,h
        or l
        jr z,.insert_default
        ld de,8
        add hl,de
        ld (cfg_default_value),hl
        call cfg_measure_file
        jr .defaults
.insert_default:
        ld hl,(cfg_range_start)
        ld (cfg_range_end),hl   ; insert header only, preserve empty File/Start
        ld de,10
        add hl,de
        ld (cfg_default_value),hl
        ld hl,cfg_record_header
        ld de,cfg_record
        call cfg_emit_text
        ld hl,13
        ld (cfg_record_len),hl
        call cfg_replace_record
        jp c,.invalid
.defaults:
        call cfg_clear_other_defaults
        jp .write

; Find the selected Name and its preceding Default line, if present.
cfg_edit_range:
        ld hl,0
        ld (cfg_default_ptr),hl
        ld a,(cfg_selected)
        ld (cfg_range_index),a
        ld hl,cfg_file_here
.next:  call cfg_get_line
        ret c
        push hl
        push bc
        ld de,cfg_default_key
        call cfg_match_key
        pop bc
        pop hl
        jr c,.name
        ld (cfg_default_ptr),hl
.name:  push hl
        ld de,cfg_fields
        call cfg_match_key
        pop hl
        jr c,.advance
        ld a,(cfg_range_index)
        or a
        jr z,.found
        dec a
        ld (cfg_range_index),a
        push hl
        ld hl,0
        ld (cfg_default_ptr),hl
        pop hl
.advance:
        ld hl,(cfg_next_line)
        jr .next
.found:
        ld (cfg_profile_start),hl
        ld (cfg_next_line),hl
        ld (cfg_range_start),hl
        ld hl,(cfg_default_ptr)
        ld a,h
        or l
        ld a,"0"
        jr z,.default
        ld (cfg_range_start),hl
        ld de,8
        add hl,de
        ld a,(hl)
        cp "1"
        jr z,.default
        ld a,"0"
.default:
        ld (cfg_record_default),a
        xor a
        ld (cfg_apply),a
        call cfg_profile
        ret c
        ld hl,(cfg_next_line)
        ld (cfg_range_end),hl
        or a
        ret

cfg_edit_eof:
        ld hl,cfg_file_here
.loop:  ld a,(hl)
        or a
        ret z
        inc hl
        jr .loop

; Serializace descriptoru, vcetne desitkoveho Start. Max. 267 B + NUL.
; HL se vrati za posledni ne-EOL bajt; nikdy necist pred zacatkem CFG.
cfg_trim_eol:
        ld de,cfg_file_here
.loop:  or a
        sbc hl,de
        add hl,de
        ret z
        dec hl
        ld a,(hl)
        cp 13
        jr z,.loop
        cp 10
        jr z,.loop
        inc hl
        ret

cfg_make_record:
        ld de,cfg_record
        ld hl,cfg_add_header
.header:
        call cfg_emit_text
        ld (cfg_record_fields),de
        ld ix,cfg_fields
.field: push ix
        pop hl
        ld a,(hl)
        or a
        jr z,.done
        call cfg_emit_text
        inc hl                  ; destination word follows key's NUL
        ld c,(hl)
        inc hl
        ld b,(hl)
        inc hl
        ld a,(hl)               ; maximum value length
        inc hl
        push hl
        pop ix                  ; policy byte
        push bc
        pop hl
        bit 3,(ix+0)
        jr z,.text
        push de
        ld hl,(var_start)
        ld de,block_asci
        push ix
        ld ix,flag1
        call HL2ASCII
        pop ix
        xor a
        ld (de),a
        pop de
        ld hl,block_asci
        ld a,5
.text:  ld b,a
.value: ld a,(hl)
        or a
        jr z,.eol
        cp 13
        jr z,.bad
        cp 10
        jr z,.bad
        ld a,b
        or a
        jr z,.bad
        ld a,(hl)
        ld (de),a
        inc hl
        inc de
        djnz .value
        ld a,(hl)
        or a
        jr nz,.bad
.eol:   ld a,13
        ld (de),a
        inc de
        ld a,10
        ld (de),a
        inc de
        inc ix
        jr .field
.done:  ld (de),a
        ex de,hl
        ld de,cfg_record
        or a
        sbc hl,de
        ld (cfg_record_len),hl
        ret
.bad:   scf
        ret
cfg_emit_text:
        ld a,(hl)
        or a
        ret z
        ld (de),a
        inc hl
        inc de
        jr cfg_emit_text

; Splice [range_start,range_end), preserving every other byte/comment.
cfg_replace_record:
        call cfg_edit_eof
        ld (cfg_old_end),hl
        ld de,(cfg_range_end)
        or a
        sbc hl,de
        inc hl                  ; tail includes sentinel
        ld (cfg_tail_len),hl
        ld hl,(cfg_range_start)
        ld de,(cfg_record_len)
        add hl,de
        ld (cfg_new_tail),hl
        ld de,(cfg_tail_len)
        add hl,de
        jr c,.full
        ld de,cfg_file_here+cfg_capacity+1
        or a
        sbc hl,de
        jr c,.fits
        jr nz,.full
.fits:  ld hl,(cfg_new_tail)
        ld de,(cfg_range_end)
        or a
        sbc hl,de
        jr c,.left
        jr z,.copy
        ld hl,(cfg_old_end)
        ld de,(cfg_tail_len)
        push hl
        ld hl,(cfg_new_tail)
        add hl,de
        dec hl
        ex de,hl
        pop hl
        ld bc,(cfg_tail_len)
        lddr
        jr .copy
.left:  ld hl,(cfg_range_end)
        ld de,(cfg_new_tail)
        ld bc,(cfg_tail_len)
        ldir
.copy:  ld hl,cfg_record
        ld de,(cfg_range_start)
        ld bc,(cfg_record_len)
        ld a,b
        or c
        jr z,.measure           ; deleting a bookmark must not LDIR with BC=0
        ldir
.measure:
        jp cfg_measure_file
.full:  scf
        ret
cfg_measure_file:
        call cfg_edit_eof
        ld de,cfg_file_here
        or a
        sbc hl,de
        ld (cfg_write_len),hl
        ret

cfg_clear_other_defaults:
        ld hl,cfg_file_here
.next:  call cfg_get_line
        jr c,.done
        ld de,cfg_default_key
        call cfg_match_key
        jr c,.advance
        ld (hl),"0"
.advance:
        ld hl,(cfg_next_line)
        ld a,(hl)
        or a
        jr nz,.next
.done:
        ld hl,(cfg_default_value)
        ld (hl),"1"
        ret

cfg_add_header db 13,10,13,10
cfg_record_header db 13,10,"Default="
cfg_record_default db "0",13,10,0
cfg_default_key db "Default=",0
cfg_name_prompt db "New profile name:",0
cfg_saved_text db "CFG saved",0
        IFDEF next_dot
cfg_write_error db "CFG write failed - check SARAH.BAK",0
        ELSE
cfg_write_error db "CFG write failed - check sara.bak",0
        ENDIF
cfg_edit_error db "Invalid/full CFG (max 32 profiles)",0
cfg_edit_name ds 32
cfg_edit_action db 0
cfg_new_index db 0
cfg_range_index db 0
cfg_default_ptr dw 0
cfg_default_value dw 0
cfg_range_start dw 0
cfg_range_end dw 0
cfg_record_len dw 0
cfg_record_fields dw 0
cfg_old_end dw 0
cfg_tail_len dw 0
cfg_new_tail dw 0
cfg_write_len dw 0

        INCLUDE "cfg_write_bank.asm"
