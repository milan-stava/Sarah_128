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
        xor a
        call next_browser_common
        xor a
        ret
next_browser_upload:
        ld a,1
next_browser_common:
        push af                 ; V or U
        ld a,(PAGE128_STATE)
        ld (next_browser_saved_page),a
        call set_3_5mhz
        pop af
        or a
        jr nz,.upload
        call #2026
        jr .redraw
.upload:
        call #2050
.redraw:
        di
        push bc                 ; selected filename length
        push hl                 ; resident filename buffer
        push af
        xor a
        out (#FE),a             ; Sarah's black border
        ld a,(next_browser_saved_page)
        call PAGE128
        ld ix,flag1
        call GetSetDrive
        ld ix,flag1
        call cls_4000
        call print_screen_layout
        call pws2               ; PWD jen pro platnou relaci a adresar
        ld c,24
        call menu_bank_call
        bit 0,(ix+1)
        call nz,resume_directory_screen.cached
        pop af
        pop hl
        pop bc
        jr c,.done              ; +3DOS Carry=success
        ld c,a
        call display_error_number
        or a                    ; NC = Browser failure
.done:
        ret
next_browser_saved_page db 0

; #133B: bit 1 = TX plny, bit 3 = RX temer plny. Po OUT uz se
; bajt nesmi opakovat. Zachovat A, BC, DE jako u BIOSu +18.
next_uart_tx:
        push bc
        push de
        ld e,a
        ld bc,#133B
        in a,(c)
        ld d,a
        and #46                 ; framing, RX overflow, TX full
        jr z,.ready
        cp 2
        jr nz,.rx_error
.busy:
        scf
        jr .done
.ready:
        ld a,(next_upload_phase)
        cp 'D'
        jr nz,.write
        bit 4,d                 ; Next: TX FIFO empty, not merely below capacity
        jr z,.busy
.write: out (c),e
        or a                    ; byte accepted exactly once
.done:  ld a,e
        pop de
        pop bc
        ret
.rx_error:
        pop de
        pop bc
        jp ftp_rx_overflow

; HL = data, BC = nenulova delka. Port po cely blok v BC, pocet v DE.
; Kontrola #56: RX framing/overflow, TX full a TX empty. Bit 3 neni chyba.
next_upload_data:
        ld d,b
        ld e,c
        ld bc,#133B
.poll:  in a,(c)
        and #56
        cp #10
        jr nz,.busy
.write: ld a,(hl)
        out (c),a               ; po OUT uz nikdy neopakovat stejny bajt
        push bc                 ; 75 T navic, celkem 159 T pri volnem TX
        ld b,4
.pace:  djnz .pace
        pop bc
        inc hl
        dec de
        ld a,d
        or e
        jr nz,.poll
        ret
.busy:  and #44
        jp nz,ftp_rx_overflow
        push de
        ld de,0
.retry: dec de
        ld a,d
        or e
        jr z,.timeout
        in a,(c)
        and #56
        cp #10
        jr z,.ready
        and #44
        jp nz,ftp_rx_overflow
        jr .retry
.ready: pop de
        jr .write
.timeout:
        pop de
        inc a                   ; NZ = chyba 5, zadny dalsi OUT
        ret

; Retry only an explicit busy rejection, never an unconfirmed payload.
next_upload_request:
        ld a,' '
        ld (next_upload_fault.event),a
        ld de,cipsend_lod
        jr next_request_start
next_close_request:
        ld de,at_send_ok
next_request_start:
        ld (next_request_call+1),de
        ld b,3
.retry: push bc
        push hl
next_request_call:
        call at_send_ok
        pop hl
        pop bc
        ret nc
        cp AT_BUSY
        scf
        ret nz
        dec b
        ret z
        call ftp_poll_delay
        jr next_request_start.retry

; Release only the local upload handle, including abort and recovery.
next_upload_open db 0
next_upload_phase db 0
next_upload_fault:
        add a,'0'
        ld (.event),a
        jp error_handler
.event db ' '
next_upload_release:
        ld a,(next_upload_open)
        or a
        ret z
        xor a
        ld (next_upload_open),a
        ld a,(file_handle)
        jp dot_close_api

; Preserve both the original failure and the cleanup error on screen.
next_recovery_detail:
        ld a,(next_upload_phase)
        or a
        jr z,.compare
        ld (.phase),a
        ld a,(next_upload_fault.event)
        ld (.event),a
        ld a,' '
        ld (next_upload_fault.event),a
        xor a
        ld (next_upload_phase),a
        jr .detail
.compare:
        ld a,(ftp_last_error)
        cp c
        ret z
.detail:
        push bc
        ld de,spaces
        call print_ez1
        ld a,(ftp_last_error)
        ld l,a
        ld h,0
        ld de,block_asci
        call HL2ASCII
        xor a
        ld (de),a
        ld de,.label
        call print_ez1
        ld de,block_asci
        call PRINT
        pop bc
        ret
.label db "Initial error "
.phase db " "
.event db " "
        db ": ",0
