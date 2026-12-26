; Resident DOT command. M_GETHANDLE opens the appended payload at offset 8192.
; Keep the DivMMC context active until the actual return to the interpreter.
        jp dot_start
        jp dot_finish
        ds #2010-$,0
dot_banks:
        ds 16,#FF
        ASSERT $ == #2020
        jp dot_open
        jp dot_close
        jp dot_browser
        jp dot_read
        jp dot_write
        jp dot_stat
        jp dot_fstat
        jp dot_unlink
        jp dot_rename
        jp dot_drive
        ASSERT $ == #203E
        IFDEF dot_a2
        jp dot_prepare_launch
        jp dot_finish_launch
        ASSERT $ == #2044
        ENDIF
        ds #2044-$,0
        jp dot_getcwd
        jp dot_chdir
        jp dot_mkdir
        jp dot_getdate
        jp dot_browser_upload   ; #2050, select a file and return its LFN

dot_start:
        push af
        push bc
        push de
        push hl
        push ix
        push iy
        exx
        push bc
        push de
        push hl
        exx
        ex af,af'
        push af
        ex af,af'
        ld (entry_sp),sp
        ld a,i
        di
        ld a,0
        jp po,.iff_saved
        inc a
.iff_saved:
        ld (entry_iff),a
        ld a,1
        ld (stage),a
        rst 8
        db #88
        jp c,dot_unsupported
        or a
        jp nz,dot_unsupported
        ld a,b
        cp "N"
        jp nz,dot_unsupported
        ld a,c
        cp "X"
        jp nz,dot_unsupported
        di
        ld hl,original_mmu
        ld d,#53
        ld e,5
.save:
        ld a,d
        call read_reg
        ld (hl),a
        inc hl
        inc d
        dec e
        jr nz,.save
        ld a,7
        call read_reg
        and 3
        ld (original_speed),a
        ld a,2
        ld (stage),a
        ld a,#52
        call read_reg
        cp 10
        jp nz,dot_unsupported
        ; A1 expects the machine's normal ULA screen.
        ld a,3
        ld (stage),a
        ld bc,#123B
        in a,(c)
        ld (detail),a
        and 7
        jp nz,dot_unsupported
        ld a,4
        ld (stage),a
        ld a,#69
        call read_reg
        or a
        jp nz,dot_unsupported
        ; Obtain the command handle before any +3DOS calls or stack changes.
        ld a,6
        ld (stage),a
        xor a
        rst 8
        db #8D
        jr nc,.handle_ready
        call dot_open_payload
        jp c,dot_failure
.handle_ready:
        ld (payload_handle),a
        ; Allocate all pages in original map. Each ID is independent.
        ld a,5
        ld (stage),a
        ld sp,dot_stack
        ld hl,allocated
        ld b,16
.alloc:
        push bc
        push hl
        ld hl,1
        exx
        ld hl,1                 ; DOT HL entry parameter as well as HL'
        ld de,#01BD
        ld c,7
        rst 8
        db #94
        di
        pop hl
        pop bc
        jp nc,dot_failure
        ld (hl),e
        inc hl
        djnz .alloc
        ld sp,dot_stack
        ; Read three main pages, followed by two program-bank pages.
        ld hl,allocated
        ld b,5
.read:
        ld a,7
        ld (stage),a
        push bc
        push hl
        ld a,(hl)
        nextreg #56,a
        ld a,(payload_handle)
        ld hl,#C000
        ld bc,#2000
        rst 8
        db #9D
        di
        pop hl
        jp c,dot_read_failure
        ld a,8
        ld (stage),a
        ld a,b
        cp #20
        jp nz,dot_read_failure
        ld a,c
        or a
        jp nz,dot_read_failure
        pop bc
        inc hl
        djnz .read
        ld a,(payload_owned)
        or a
        jr z,.loaded
        ld a,(payload_handle)
        call dot_close
        jp c,dot_failure
.loaded:
        ; The OS owns the command handle and closes it on ordinary DOT RET.
        ld a,(allocated+15)
        nextreg #56,a
        ld hl,#4000
        ld de,#C000
        ld bc,6912
        ldir
        ld a,1
        ld (screen_saved),a
        ; Bank pairs for logical 0,1,3,4,6,7.
        ld hl,allocated+5
        ld de,dot_banks
        ld bc,4
        ldir
        ld de,dot_banks+6
        ld bc,4
        ldir
        ld a,(allocated+3)
        ld (dot_banks+12),a
        ld a,(allocated+4)
        ld (dot_banks+13),a
        ld de,dot_banks+14
        ld bc,2
        ldir
        ld a,(allocated)
        nextreg #53,a
        ld a,(allocated+1)
        nextreg #54,a
        ld a,(allocated+2)
        nextreg #55,a
        ld sp,#BFC0
        jp vdot.start_ldir

dot_read_failure:
        pop bc
dot_failure:
        ld (detail),a
        ld a,1
        ld (failed),a
dot_finish:
        di
        ld sp,dot_stack
        ; Close only successful opens made by the application.
        ld hl,handles
        ld b,0
.close:
        ld a,(hl)
        or a
        jr z,.skip
        push hl
        push bc
        ld a,b
        rst 8
        db #9B
        di
        jr nc,.closed
        ld a,1
        ld (failed),a
.closed:
        pop bc
        pop hl
.skip:  inc hl
        inc b
        jr nz,.close
        ld a,(screen_saved)
        or a
        jr z,.restore
        ld a,(allocated+15)
        nextreg #56,a
        ld hl,#C000
        ld de,#4000
        ld bc,6912
        ldir
.restore:
        ld hl,original_mmu
        ld d,#53
        ld e,5
.map:
        ld a,d
        ld bc,#243B
        out (c),a
        inc b
        ld a,(hl)
        out (c),a
        inc hl
        inc d
        dec e
        jr nz,.map
        ld sp,dot_stack
        ld hl,allocated
        ld b,16
.free:
        ld a,(hl)
        cp #FF
        jr z,.next
        push bc
        push hl
        ld e,a
        ld hl,3
        exx
        ld hl,3
        ld de,#01BD
        ld c,7
        rst 8
        db #94
        di
        jr c,.freed
        ld a,1
        ld (failed),a
.freed:
        pop hl
        pop bc
.next:  inc hl
        djnz .free
        ld a,(original_speed)
        nextreg #07,a
        ld a,(#5C48)
        rrca
        rrca
        rrca
        and 7
        out (#FE),a
        jr dot_return
dot_unsupported:
        ld (detail),a
        ld a,1
        ld (failed),a
dot_return:
        ld a,(stage)
        add a,"0"
        ld (dot_error_stage),a
        ld a,(detail)
        rrca
        rrca
        rrca
        rrca
        call hex_digit
        ld (dot_error_detail),a
        ld a,(detail)
        call hex_digit
        ld (dot_error_detail+1),a
        ld sp,(entry_sp)
        ld a,(entry_iff)
        or a
        jr z,.noei
        ld a,#FB
        ld (.interrupt),a
.noei:
        ex af,af'
        pop af
        ex af,af'
        exx
        pop hl
        pop de
        pop bc
        exx
        pop iy
        pop ix
        pop hl
        pop de
        pop bc
        pop af
        ld a,(failed)
        or a
        IFDEF dot_a2
        jr nz,.error
        ld a,(launch_pending)
        or a
        jr z,.interrupt
        ; Final launch handoff on the original stack, after normal cleanup.
        ld iy,#5C3A
        ld a,(entry_iff)
        or a
        jp z,dot_handoff
        ei
        jp dot_handoff
.error:
        ELSE
        jr z,.interrupt
        ENDIF
        ld hl,dot_error_text
        xor a
        scf
.interrupt:
        nop
        ret

; Explicit installation path for the native command / diagnostic copy.
; Avoid relying on the command-line pointer in different ROM versions.
dot_open_payload:
        ld a,6
        ld (stage),a
        ; Give both HL and IX a pointer in ordinary ZX RAM. Preserve the
        ; exact bytes of screen temporarily used for the pathname.
        ld hl,#4000
        ld de,path_saved
        ld bc,payload_path_end-payload_path
        ldir
        ld hl,payload_path
        ld de,#4000
        ld bc,payload_path_end-payload_path
        ldir
        ld ix,#4000
        ld a,"*"
        ld b,1
        call dot_open
        push af
        ld hl,path_saved
        ld de,#4000
        ld bc,payload_path_end-payload_path
        ldir
        pop af
        ret c
        ld (payload_handle),a
        ld a,1
        ld (payload_owned),a
        ld a,9
        ld (stage),a
        ld a,(payload_handle)
        ld bc,0
        ld de,#2000
        ld l,0
        rst 8
        db #9F
        ret c
        ld a,b
        or c
        jr nz,.bad
        ld a,d
        cp #20
        jr nz,.bad
        ld a,e
        or a
        jr nz,.bad
        ld a,(payload_handle)
        or a
        ret
.bad:   ld a,7
        scf
        ret
        IFDEF dot_diag5
payload_path db "C:/DOT/sarahd5",0
        ELSE
payload_path db "C:/DOT/sarah",0
        ENDIF
payload_path_end:
path_saved ds payload_path_end-payload_path,0
payload_owned db 0

; esxDOS DOT ABI uses HL for pointer arguments. Track owned handles.
dot_open:
        push ix
        pop hl
        rst 8
        db #9A
        di
        ret c
        push af
        push hl
        push de
        ld hl,handles
        ld e,a
        ld d,0
        add hl,de
        ld (hl),1
        pop de
        pop hl
        pop af
        ret

dot_close:
        ; Never close a handle that belongs to the interpreter.
        push hl
        push de
        ld hl,handles
        ld e,a
        ld d,0
        add hl,de
        bit 0,(hl)
        pop de
        pop hl
        jr nz,.owned
        ld a,13
        scf
        ret
.owned:
        push af
        rst 8
        db #9B
        di
        jr c,.error
        ex (sp),hl
        push af
        push de
        ld e,h
        ld d,0
        ld hl,handles
        add hl,de
        ld (hl),0
        pop de
        pop af
        pop hl
        ret
.error:
        inc sp
        inc sp
        ret

; Keep the actual RST instruction within the resident DOT area.
dot_read:
        push ix
        pop hl
        rst 8
        db #9D
        di
        ret
dot_write:
        push ix
        pop hl
        rst 8
        db #9E
        di
        ret
dot_stat:
        push ix
        pop hl
        rst 8
        db #AC
        di
        ret
dot_fstat:
        push ix
        pop hl
        rst 8
        db #A1
        di
        ret
dot_unlink:
        push ix
        pop hl
        rst 8
        db #AD
        di
        ret
dot_rename:
        push ix
        pop hl
        rst 8
        db #B0
        di
        ret
dot_drive:
        rst 8
        db #89
        di
        ret
dot_getcwd:
        push ix
        pop hl
        rst 8
        db #A8
        di
        ret
dot_chdir:
        push ix
        pop hl
        rst 8
        db #A9
        di
        ret
dot_mkdir:
        push ix
        pop hl
        rst 8
        db #AA
        di
        ret
dot_getdate:
        rst 8
        db #8E
        di
        ret

; Browser runs with the original BASIC pages and original entry stack.
; Keep its tables outside VRAM: the Browser overwrites the ULA screen.
dot_browser:
        xor a
        jr dot_browser_common
dot_browser_upload:
        ld a,1
dot_browser_common:
        ld (browser_mode),a
        di
        push iy
        ld (app_sp),sp
        ld sp,dot_stack
        ld hl,browser_mmu
        ld d,#53
        ld e,5
.save:
        ld a,d
        call read_reg
        ld (hl),a
        inc hl
        inc d
        dec e
        jr nz,.save
        ld hl,original_mmu
        call map_five
        ; Check that the normal workspace has room for the parameter table
        ; and the ROM's stack overhead. M_P3DOS needs addresses <= #BFE0.
        ld hl,(#5C65)           ; STKEND
        ld bc,browser_text_end-browser_text
        add hl,bc
        jr c,.no_room
        ld de,#BFE0
        or a
        sbc hl,de
        jr nc,.no_room
        add hl,de
        ld de,128
        add hl,de
        jr c,.no_room
        ld de,(entry_sp)
        or a
        sbc hl,de
        jr nc,.no_room
        ld sp,(entry_sp)
        ld iy,#5C3A
        rst #18
        dw #0030                ; BC_SPACES, DE = new BASIC workspace
        ld (browser_params),de
        ld hl,browser_text
        ld a,(browser_mode)
        or a
        jr z,.params
        ld hl,browser_upload_text
.params:
        ld bc,browser_text_end-browser_text
        ldir
        rst #18
        dw #0D6B                ; CLS, standard ULA display
        ld hl,(browser_params)
        push hl
        ld de,browser_help-browser_text
        add hl,de
        ex de,hl
        pop hl
        exx
        ld de,#01BA
        ld c,7
        ld iy,#5C3A
        xor a
        im 1
        ei
        rst 8
        db #94
        di
        jr nc,.reclaim
        jr nz,.reclaim          ; SPACE/BREAK: no filename
        push af
        ld a,(browser_mode)
        or a
        jr z,.directory
        call dot_browser_copy_name
        jr nc,.bad_name
.directory:
        pop af
        jr .reclaim
.bad_name:
        pop af
        ld a,21                 ; rc_badparam: invalid/oversized filename
        or a
.reclaim:
        push af                ; preserve the raw +3DOS result
        ld hl,(browser_params)
        ld bc,browser_text_end-browser_text
        rst #18
        dw #19E8                ; RECLAIM_2, release only our buffer
        pop af
        jr .restore
.no_room:
        ld a,21                 ; rc_badparam: no valid BASIC workspace
        or a                   ; NC = Browser failure
.restore:
        ld sp,dot_stack         ; before restoring the application's pages
        push af
        ld hl,browser_mmu
        call map_five
        pop af
        ld sp,(app_sp)
        pop iy
        ld hl,browser_name
        ld bc,(browser_length)
        ret

; M_P3DOS returned DE = LFN in system RAM 7. Copy before reclaim/redraw.
; Use the resident stack while temporarily paging physical 8K banks 14/15.
; Carry = valid name, length excludes the converted NUL terminator.
dot_browser_copy_name:
        ld a,d
        cp #C0
        jr c,.invalid
        ld (browser_call_sp),sp
        ld sp,dot_stack-16       ; keep the saved AF and CALL return intact
        nextreg #56,14
        nextreg #57,15
        ex de,hl
        ld de,browser_name
        ld bc,0
.copy:
        ld a,(hl)
        cp #FF
        jr z,.end
        cp 32
        jr c,.bad
        cp '/'
        jr z,.bad
        cp #5C
        jr z,.bad
        cp ':'
        jr z,.bad
        cp '*'
        jr z,.bad
        cp '?'
        jr z,.bad
        inc c
        jr z,.bad               ; maximum 255 characters
        ld (de),a
        inc de
        inc hl
        ld a,h
        or l
        jr z,.bad               ; unterminated at #FFFF
        jr .copy
.end:   ld a,c
        or a
        jr z,.bad
        xor a
        ld (de),a
        ld (browser_length),bc
        scf
        jr .restore_top
.bad:   or a
.restore_top:
        push af
        ld a,(original_mmu+3)
        nextreg #56,a
        ld a,(original_mmu+4)
        nextreg #57,a
        pop af
        ld sp,(browser_call_sp)
        ret
.invalid:
        or a
        ret
map_five:
        ld d,#53
        ld e,5
.loop:
        ld bc,#243B
        ld a,d
        out (c),a
        inc b
        ld a,(hl)
        out (c),a
        inc hl
        inc d
        dec e
        jr nz,.loop
        ret
browser_text db 2,"*:",#FF
browser_help db "Local folder for Sarah",13,"SPACE: Use current folder",#FF
browser_text_end:
browser_upload_text db 2,"*:",#FF
        db "Select file to upload",13,"ENTER: Select SPACE: Exit",#FF
        ds browser_text_end-browser_text-($-browser_upload_text),0
browser_mode db 0
browser_call_sp dw 0
browser_length dw 0
browser_name ds 256,0
app_sp dw 0
browser_mmu ds 5,0
browser_params dw 0
hex_digit:
        and 15
        add a,"0"
        cp "9"+1
        ret c
        add a,7
        ret
stage db 0
detail db 0
dot_error_text db "Sarah A1 stage "
dot_error_stage db "0"
        db " code "
dot_error_detail db "00",#AE

read_reg:
        ld bc,#243B
        out (c),a
        inc b
        in a,(c)
        ret

entry_sp dw 0
entry_iff db 0
original_mmu ds 5,0
original_speed db 0
payload_handle db 0
screen_saved db 0
failed db 0
allocated ds 16,#FF
handles ds 256,0
        IFDEF dot_a2
        INCLUDE "next_dot_launch.asm"
        ENDIF
        ds 512,0
        ALIGN 2
dot_stack:
        ASSERT $ <= #4000
        ds #4000-$,0
        INCBIN "build/dot-main.bin",0,#6000
        INCBIN "build/dot-bank6.bin",0,#4000
dot_end:
        ASSERT dot_end == #E000
        SAVEBIN "build/sarah",#2000,dot_end-#2000
