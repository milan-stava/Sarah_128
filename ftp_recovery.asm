; Fixed-RAM recovery. One reconnect attempt per failure, never replay the upload.
; error_recovering: 0=normal, 1=plain-error cleanup, 2=reconnecting.
ftp_recover_session:
        ld      c,36            ; orphaned socket detected before NOOP/LIST
        jp      error_handler

ftp_recovery_begin:
        ld      a,2
        ld      (error_recovering),a
        push    bc
        call    wifi_unwait
        pop     bc
        bit     6,(ix+0)
        jp      z,ftp_recovery_failed ; never send AT at an unknown baud
        call    ftp_mark_disconnected
        call    at_reset_stream
        call    at_probe_drain   ; bounded discard of replies from the old session
        ld      hl,at_cipclose5  ; drop BOTH old data and control connections
        IFDEF next_dot
        call    next_close_request
        ELSE
        call    at_send_ok
        ENDIF
        jr      nc,.closed
        cp      AT_ERROR
        ld      c,43
        jp      nz,ftp_recovery_failed
        ; ERROR may mean all sockets were already closed. Verify, never assume.
        ld      hl,cipstatus
        call    send_string
        ld      c,43
        jp      nz,ftp_recovery_failed
        call    at_status_response
        ld      c,43
        jp      c,ftp_recovery_failed
        ld      a,(at_status_haslink)
        ld      hl,at_status_data
        or      (hl)
        jp      nz,ftp_recovery_failed
.closed:
        call    at_probe_drain
        ld      c,49
        jp      c,ftp_recovery_failed
        call    at_reset_stream
        call    passive_receive_off
        call    ftp_upload_baud_restore ; link is now idle; restore before the new login
        IFDEF next_dot
        ld      a,(next_upload_phase)
        or      a
        jr      z,.normal_login
        ld      a,(ftp_last_error)
        ld      c,a
        jp      ftp_recovery_failed
.normal_login:
        ENDIF
        ld      a,(startup_cfg_pending)
        or      a
        jr      z,.profile_ready
        ld      bc,5            ; bez zive relace: take vychozi profil CFG
        call    menu_bank_call  ; pending startup CFG must precede recovery login
.profile_ready:
        ld      sp,basic_end-2  ; discard calls belonging to the failed operation
        bit     1,(ix+0)
        jp      nz,ftp_recovery_done ; A=NO: cleanup completes without a new login
        ld      hl,ftp_recovery_done
        push    hl
        jp      auto_login      ; configured host/user/password; fresh listing on success

ftp_recovery_done:
        xor     a
        ld      (error_recovering),a
        jp      key_loop

ftp_recovery_failed:
        push    bc
        call    ftp_mark_disconnected
        pop     bc
        IFDEF next_dot
        call    next_recovery_detail
        ENDIF
        call    display_error   ; one final error, then keyboard; no recursive reconnect
        jp      error_handler_exit

ftp_mark_disconnected:
        ld      a,3
        ld      (at_closed),a

; UI v bance 6; obalka zachova mapovani volajiciho.
; Meni AF, BC, DE, HL. Bez sitovych prikazu; zneplatni a smaze adresar.
ftp_idle_disconnected:
        ld      c,14
        jp      menu_bank_call
