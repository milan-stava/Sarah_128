; Resident DOT owns the allocation table. Two independent 8K IDs per bank.
next_page128:
        and 7
        or 16
        ld (PAGE128_STATE),a
        push af
        push bc
        push hl
        and 7
        add a,a
        ld c,a
        ld b,0
        ld hl,#2010
        add hl,bc
        ld a,(hl)
        nextreg #56,a
        inc hl
        ld a,(hl)
        nextreg #57,a
        pop hl
        pop bc
        pop af
        ret

next_exit:
        IFDEF dot_a2
        call next_close_ftp
        jp #2003
next_exit_launch:
        call next_close_ftp
        jp dot_finish_launch_api
next_close_ftp:
        ENDIF
        ld ix,flag1
        bit 3,(ix+0)            ; KeepWifi=1: preserve the live FTP session
        jr nz,.return
        call set_3_5mhz
        call ftp_control_ready
        jr z,.return
        ld hl,ftp_quit
        ld de,221
        xor a
        call send_ftp_command
        ; Always attempt to close the socket, including a failed QUIT.
        ld hl,at_cipclose5
        call at_send_ok
.return:
        IFDEF dot_a2
        ret
        ELSE
        jp #2003
        ENDIF

; Native browser via documented +3DOS bridge, RAM7 / stack below BFE0.
next_browser_directory:
        ld a,(PAGE128_STATE)
        push af
        call set_3_5mhz
        call #2026
        di
        pop bc                  ; saved page in B, retain Browser AF
        push af
        xor a
        out (#FE),a             ; Sarah's black border
        ld a,b
        call PAGE128
        ld ix,flag1
        call GetSetDrive
        ld ix,flag1
        call cls_4000
        call print_screen_layout
        call print_title
        ld c,24
        call menu_bank_call
        bit 0,(ix+1)
        call nz,resume_directory_screen.cached
        pop af
        jr c,.done              ; +3DOS Carry=success
        ld c,a
        call display_error_number
.done:
        xor a
        ret
