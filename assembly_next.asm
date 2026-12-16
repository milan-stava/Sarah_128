; Spolecna 128K aplikace, Next baleni bez prepsani systemovych promennych.
        DEVICE ZXSPECTRUM128
        IFDEF next_single
        DEFINE next_tap_menu
        ENDIF
        IFDEF next_tap_menu
        DEFINE next_browser_direct
        ENDIF
        DEFINE zx_next
        MODULE vnext
        INCLUDE "sarah_ftp_client.asm"
        IFDEF next_tap_menu
        SLOT 3
        PAGE 0
        ORG #BFC0
        jp next_basic_start
        ENDIF
        ASSERT program_page == 6
        ASSERT program_page_len <= #4000
        SAVEBIN "build/next-main.bin",#6000,#6000
        SLOT 3
        PAGE 6
        SAVEBIN "build/next-bank6.bin",#C000,#4000
        PAGE 0
        ENDMODULE
        DEVICE ZXSPECTRUMNEXT
        SLOT 5
        PAGE 5
        SLOT 4
        PAGE 4
        ORG #8000
        INCBIN "build/next-main.bin",#2000,#4000
        IFDEF next_browser_direct
        SLOT 7
        PAGE 41
        SLOT 6
        PAGE 40
        ELSE
        SLOT 7
        PAGE 13
        SLOT 6
        PAGE 12
        ENDIF
        ORG #C000
        INCBIN "build/next-bank6.bin"
        IFDEF next_browser_direct
        SLOT 7
        PAGE 43
        SLOT 6
        PAGE 42
        ELSE
        SLOT 7
        PAGE 17
        SLOT 6
        PAGE 16
        ENDIF
        ORG #C000
        INCBIN "build/next-main.bin",0,#2000
        ORG #E000
next_bootstrap:
        di
        IFDEF next_browser_direct
        db #ED,#91,#53,32      ; private application page at #6000
        ENDIF
        ld hl,#C000
        ld de,#6000
        ld bc,#2000
        ldir
        jp vnext.next_start
        IFDEF next_browser_direct
        IFDEF next_tap_menu
        IFDEF next_single
        SAVENEX OPEN "build/SARA128.NEX",#BFC0,#BFC0,21
        ELSE
        SAVENEX OPEN "build/SARAMENU.NEX",0,#7FF0,21
        ENDIF
        ELSE
        SAVENEX OPEN "build/SARA_BROWSER.NEX",next_bootstrap,#BFC0,21
        ENDIF
        ELSE
        SAVENEX OPEN "SARA_NEXT.NEX",next_bootstrap,#6000,8
        ENDIF
        SAVENEX CORE 3,0,0
        SAVENEX CFG 0,0,0,0
        IFDEF next_browser_direct
        SAVENEX BANK 2,20,21
        ELSE
        SAVENEX BANK 2,6,8
        ENDIF
        SAVENEX CLOSE
        IFDEF next_tap_menu
        IFNDEF next_single
        INCLUDE "next_menu_loader.asm"
        ENDIF
        ENDIF
        UNDEFINE zx_next
