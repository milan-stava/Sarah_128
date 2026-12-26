; NextBASIC +3DOS autostart. Keep .nexload and USR on the same line.
        ORG #8000
menu_header:
        db "PLUS3DOS",#1A,1,0
        dd menu_end-menu_header
        db 0
        dw menu_end-menu_basic,10,menu_end-menu_basic
        ds 127-($-menu_header),0
menu_sum = 0
        DUP 127,offset
menu_sum = menu_sum + {b menu_header+offset}
        EDUP
        db menu_sum & 255
menu_basic:
        db 0,10
        dw menu_first_end-menu_line
menu_line:
        db #FD,"65367",14,0,0,#57,#FF,0,13
menu_first_end:
        db 0,20
        dw menu_next-menu_load
menu_load:
        db #F5,34,"Loading SARAMENU.NEX",34,13
menu_next:
        db 0,30
        dw menu_end-menu_run
menu_run:
        db ".nexload SARAMENU.NEX:",#F5,34,"Starting Sarah",34,":"
        db #F9," ",#C0,"49088",14,0,0,#C0,#BF,0,13
menu_end:
        SAVEBIN "build/SARA128.BAS",menu_header,menu_end-menu_header
