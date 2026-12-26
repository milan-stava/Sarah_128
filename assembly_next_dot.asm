        DEVICE ZXSPECTRUM128
        DEFINE zx_next
        DEFINE next_dot
        DEFINE next_browser_direct
        MODULE vdot
dot_open_api equ #2020
dot_close_api equ #2023
dot_read_api equ #2029
dot_write_api equ #202C
dot_stat_api equ #202F
dot_fstat_api equ #2032
dot_unlink_api equ #2035
dot_rename_api equ #2038
dot_drive_api equ #203B
dot_getcwd_api equ #2044
dot_chdir_api equ #2047
dot_mkdir_api equ #204A
dot_getdate_api equ #204D
        IFDEF dot_a2
dot_prepare_launch_api equ #203E
dot_finish_launch_api equ #2041
        ENDIF
        INCLUDE "sarah_ftp_client.asm"
        ASSERT program_page == 6
        ASSERT program_page_len <= #4000
        SAVEBIN "build/dot-main.bin",#6000,#6000
        SLOT 3
        PAGE 6
        SAVEBIN "build/dot-bank6.bin",#C000,#4000
        PAGE 0
        ENDMODULE
        DEVICE ZXSPECTRUM48
        ORG #2000
        INCLUDE "next_dot_bootstrap.asm"
