; Stejne indexy CPU 0/1/2/3, odlisny posledni takt a par portu.
; Datovy port je vzdy select+256, existujici INC B zustava platne.
        IFDEF zx_next
cpu_select_port equ #243B
cpu_speed_register equ 7
cpu_fast_timeout equ 64          ; 28 MHz, polling nikoli casovac
        ELSE
cpu_select_port equ #783B
cpu_speed_register equ #30
cpu_fast_timeout equ 46          ; 20 MHz
        ENDIF
