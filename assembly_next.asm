; Spolecna 128K aplikace, Next baleni bez prepsani systemovych promennych.
        DEVICE ZXSPECTRUM128
        DEFINE zx_next
        MODULE vnext
        INCLUDE "sarah_ftp_client.asm"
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
        SLOT 7
        PAGE 13
        SLOT 6
        PAGE 12
        ORG #C000
        INCBIN "build/next-bank6.bin"
        SLOT 7
        PAGE 17
        SLOT 6
        PAGE 16
        ORG #C000
        INCBIN "build/next-main.bin",0,#2000
        ORG #E000
next_bootstrap:
        di
        ld hl,#C000
        ld de,#6000
        ld bc,#2000
        ldir
        jp vnext.next_start
        SAVENEX OPEN "SARA_NEXT.NEX",next_bootstrap,#6000,8
        SAVENEX CORE 3,0,0
        SAVENEX CFG 0,0,0,0
        SAVENEX BANK 2,6,8
        SAVENEX CLOSE
        UNDEFINE zx_next
