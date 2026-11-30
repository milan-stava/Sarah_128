# Sára 128 – integrace WiFi BIOSu 2.1, 2026-11-05

Aplikační změna je jen INCBIN nového souboru WifiBios21_MB_EL.cod.
BIOS má 566 B proti původním 544 B. Původní soubor 2.0 je zachovaný.
Obě DOS varianty zůstávají bez HGFX a bank6 se nemění.

| Výstup | Velikost | Volno před BFE0 |
|---|---:|---:|
| SARA_LOADER.tap (BSDOS) | 29114 B | 6183 B |
| SARA_ESX_LOADER.tap (ESXDOS) | 28116 B | 6068 B |

TAPy mají stejnou velikost jako před integrací: hlavní CODE blok má pevný
rozsah. BIOS přidává 22 B do jeho dříve volné oblasti. Aktualizované jsou
i CODE-only SARAH12BSD.tap a SARAH12ESX.tap.

Sestavení obou variant: žádné chyby ani varování. Regrese: 57 běhů,
1160835 kontrol, žádné selhání. Nový bios21_integration.test.js má 115
kontrol skutečných TAPů, jejich checksumů, vložené binárky a nezměněných
oblastí proti HEAD. BASIC loader, bank6 a hlavní payload mimo oblast
BIOSu jsou shodné s HEAD 9c1af44. Podrobné výsledky jsou v
bios21-regression-results.json.

Existující testy nyní načítají BIOS21. Emulátor a jeho callbacky používají
adresy RX/TX odvozené z JR/JP tabulky, nikoli konstanty pro vnitřek BIOS20.
Test dokončení uploadu v ESXDOS dostal chybějící simulaci fClose;
produkční diskový kód nebyl změněn.

Pro Node regresní sadu je v této instalaci použit runtime VS Code:

    $env:ELECTRON_RUN_AS_NODE='1'
    & 'C:\Users\milan\AppData\Local\Programs\Microsoft VS Code\Code.exe' tests\bios21_regressions.cjs | Out-Host

Symboly pro testy byly sestavené s --sym=directory-test.sym pro BSDOS
a --sym=directory-esx-test.sym pro ESXDOS.

Na výslovnou žádost jsou obě Sářiny TAPky zkopírované i do FTP rootu
D:/zx, potvrzeného z FileZilla Server konfigurace. SHA256 odpovídá
projektovým souborům. Stejně byl vystaven aktualizovaný TAP WiFi Setupu1.8.
Záznam v bios21-ftp-deployment.json. Staré FTP kopie jsou v TEMP záloze
sara-before-bios21-20261105-093523.

Modelové testy nejsou HW ověření. Dosavadních8 čekajících HW bodů zůstává
neověřených. Bez commitu a bez pushe. Další krok: otestovat tyto TAPy na
skutečném MB03+/eLeMeNt včetně přenosů a návratů po chybě.