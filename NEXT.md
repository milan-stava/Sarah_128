## Release kandidát DOT pro Next z 21. 12. 2026

Aktuální samostatná verze je [build/sarah](build/sarah). Vložte ji do `C:/DOT/sarah` a spusťte `.sarah` z NextBASICu. Spuštění TAP, SNA, Z80 a NEX je ověřené na skutečném Nextu. Podrobnosti a příkaz k sestavení jsou v [dokumentaci SARAH DOT](SARAH_DOT_A1.md).

## Doporučená instalace / Installation

```text
C:/DOT/sarah
C:/SYS/SARAH/SARAH.CFG
C:/SYS/SARAH/SARAH.HLP
```

Vytvořte adresář `C:/SYS/SARAH/` a zkopírujte do něj dosavadní `SARA.CFG` a `SARA.HLP` pod novými názvy uvedenými výše. Při prvním použití můžete využít dodané soubory `sara.cfg` a `sara.hlp`. Při přechodu ze starší verze použijte vlastní CFG s uloženými profily a záložkami.

V NextBASICu zadejte `.sarah` z libovolného pracovního adresáře. Kopii programu s příponou `.DOT` lze také spustit klávesou ENTER přímo z Browseru. Obě možnosti používají stejné absolutní cesty ke konfiguraci a nápovědě. Pracovní adresář se zachovává pro download a upload, volba V–local jej umožňuje změnit. Při ukládání konfigurace vznikají soubory `SARAH.TMP` a `SARAH.BAK` ve složce `C:/SYS/SARAH/`.

Ruční aktualizace CS+U stáhne soubor s příponou `.DOT` podle třetího řádku manifestu do aktuálního místního adresáře. Po ukončení Sáry můžete aktualizovaný program zkopírovat do `C:/DOT/sarah` bez přípony. Uživatelská konfigurace i nápověda zůstávají v `C:/SYS/SARAH/`.

Create `C:/SYS/SARAH/` and copy your existing `SARA.CFG` and `SARA.HLP` there as `SARAH.CFG` and `SARAH.HLP`. Keep your personal configuration when upgrading. Run `.sarah` from any working directory in NextBASIC, or press ENTER on a copy of the program with a `.DOT` extension in the Browser. Both use the same absolute configuration and help paths. The current directory remains the download/upload destination and can be changed with V–local. CS+U downloads the new `.DOT` file to that directory. After quitting SARAH, install it as `C:/DOT/sarah`, keeping the existing configuration and help.

## Důležité – firmware Wi-Fi modulu / Wi-Fi firmware requirement

Sára128 vyžaduje kompatibilní AT firmware v modulu ESP8266 (ESP-01) s podporou pasivního příjmu TCP, tedy příkazů `AT+CIPRECVMODE`, `AT+CIPRECVLEN?` a `AT+CIPRECVDATA`. Starší firmware tyto příkazy nemusí podporovat. Espressif přidal pasivní příjem do řady Non-OS AT 1.7.0.0. [Poznámky k vydání ESP8266 Non-OS SDK 3.0](https://github.com/espressif/ESP8266_NONOS_SDK/releases/tag/v3.0).

**Ověřený firmware na skutečném Nextu má označení 3.0.6.** Fungovat mohou také starší verze, pokud podporují uvedené příkazy a odpovídají požadovanému formátu odpovědí.

Před prvním spuštěním ověřte firmware pomocí WiFi Setup nebo `AT+GMR`. Příkaz `AT+CIPRECVMODE?` musí vrátit platný stav a `OK`. Současná Sára očekává `+CIPRECVDATA,<délka>:<binární data>`. Firmware s odpovědí `+CIPRECVDATA:<délka>,<data>`, kterou uvádí dokumentace ESP-AT 2.1, tato sestava nepodporuje. Při explicitním odmítnutí `AT+CIPRECVMODE` Sára zobrazí chybu 53 a `CIPRECVMODE failed. Upgrade WiFi FW.` [Dokumentace ESP-AT 2.1 pro ESP8266](https://docs.espressif.com/projects/esp-at/en/release-v2.1.0.0_esp8266/AT_Command_Set/TCP-IP_AT_Commands.html).

### English

SARAH 128 requires a compatible ESP8266 AT firmware supporting passive TCP reception (`AT+CIPRECVMODE`, `AT+CIPRECVLEN?`, `AT+CIPRECVDATA`) and the `+CIPRECVDATA,<length>:<data>` response format. Older ESP-01 firmware may need updating before using SARAH. Check your AT version with `AT+GMR` or WiFi Setup. Error 53 (`CIPRECVMODE failed. Upgrade WiFi FW.`) indicates that the module rejected the required receive-mode command. Use firmware intended for your exact ESP module and flash size.

The firmware reported as 3.0.6 on the test Spectrum Next is confirmed to work. Earlier firmware may also work if it supports the required commands and response format.

## Historická testovací verze NEX z 16. 12. 2026

Spusťte jediný soubor `build/SARA128.NEX`. Klávesa V otevře systémový Browser, SPACE potvrdí místní složku. ENTER stáhne a spustí soubor NEX. Tyto funkce prošly testem na Nextu. Pro NEXLOAD v14 používáme název bez uvozovek, nejvýše 127 bajtů v ASCII.

Spouštění TAP v této verzi zůstává rozpracované. Při posledním testu se BASIC vrátil s hodnotami `FF FFFE` a hra nenaběhla. Dříve fungoval start Amaurote v režimu USR 0 přes dvojici `SARA128.BAS` a `SARAMENU.NEX` ze stejné složky. Spouští se soubor BAS.

Pro sestavení vytvořte složku `build` a spusťte z kořene projektu příslušný příkaz.

```
sjasmplus -Dnext_single --sym=build/single.sym assembly_next.asm
sjasmplus -Dnext_tap_menu --sym=build/tapmenu.sym assembly_next.asm
```

Následující popis platí pro původní variantu `SARA_NEXT.NEX` sestavovanou přes `build-all.ps1`.

# Sára128 pro ZX Spectrum Next — první testovací sestavení

Společný zdroj s BSDOS a ESXDOS, původní obrazovka 256×192 / 64 znaků.
Sestavení všech variant: `powershell -NoProfile -ExecutionPolicy Bypass -File .\build-all.ps1`.
Výsledky: `SARA_BSDOS_LOADER.tap`, `SARA_ESX_LOADER.tap`, `SARA_NEXT.NEX`.

NEX spouštět přes NextZXOS Browser nebo `.nexload SARA_NEXT.NEX`.
SARA.CFG a SARA.HLP patří do aktuálního místního adresáře. Na NextZXOS 2.08 fungovalo čtení FTP adresáře, stahování na SD a přímé spuštění TAPu v předchozí NEX sestavě. Výslednou sestavu je potřeba ověřit na stejném stroji.

## Paměť a rozhraní

Aplikace používá osm logických 16KB bank jako původní 128K Sára.
Fyzickou banku 7 nechává NextZXOS pro diskové služby; logická banka 7
je přes MMU mapovaná do fyzické banky 8. Ostatní čísla se nemění.
NEX obsahuje banky 2, 6 a 8. Bootstrap z banky 8 kopíruje program
na #6000, aby načtení NEXu nepřepsalo systémové proměnné v dolní části
banky 5. Po startu je prostor bootstrapu použitelný pro adresář.

Wi-Fi: dodaný `WifiBios21_NX.bin` (698 B), beze změn. Maximum BIOSu
je index 14 / 2 000 000 Bd. Detekce respektuje limit BIOSu. Upload
ponechává ověřenou rychlost, nepřepíná na nepodporovaných 2 304 000 Bd.
CPU používá NextReg07; poslední rychlost je 28 MHz místo 20 MHz.

Příjem od 15. 12. 2026: Next požaduje nejvýše 256 datových bajtů najednou,
aby v jeho 512B UART FIFO zbyla rezerva pro AT hlavičku a další hlášení.
Původních 2048 B nebylo bezpečných při průběžném parsování adresáře.
Limit platí pro adresář i download, nikoli pro velikost diskového bufferu.
BIOS zůstává beze změn. Zjištěné přetečení FIFO nyní vyvolá chybu52,
zneplatnění spojení a návrat k ovládání; poškozený přenos nepokračuje.
Oprava reaguje na hlášený timeout48 po FTP150 na dvou serverech; její
účinek na konkrétním Nextu musí potvrdit opakovaný test uživatele.

Disk: společná ESXDOS vrstva přes kompatibilní RST08 API NextZXOS,
otevření/čtení/zápis/uzavření souborů s podporou dlouhých názvů. Next varianta
nepoužívá diskové rutiny BSDOS. Přístup k disku a spouštění stažených
souborů je nutné ověřit na skutečném NextZXOS.

Klávesa Q po úklidu restartuje Next. Výběr místní složky přes V je odložený.

## Aktualizace a starší ESP firmware

Next čte třetí název souboru z VERSION.TXT a vyžaduje příponu `.NEX`.
Příklad názvu v limitu 8.3: `SARA21NX.NEX`.
Při explicitním ERROR na AT+CIPRECVMODE se ve všech variantách zobrazí
`CIPRECVMODE failed. Upgrade WiFi FW.` a čeká se na klávesu. Timeout
a busy nejsou vydávány za nepodporovaný příkaz. Číslo chyby je 53 (50 zůstává původní busy při detekci rychlosti).

## První zkouška

1. Spustit NEX, ověřit titul, klávesnici, detekci Wi-Fi a načtení CFG.
2. Přihlásit se a načíst malý adresář; potom velký přes všechny banky.
3. Stáhnout malý soubor, ověřit jeho obsah a velikost na SD kartě.
4. Vyzkoušet větší a hromadný download, upload, help a uložení CFG.
5. Ověřit přímé spuštění TAPu a ruční kontrolu aktualizace.

Reference použité při portu:
- https://wiki.specnext.dev/NEX_file_format
- https://wiki.specnext.dev/CPU_Speed_Register
- https://wiki.specnext.dev/Reset_Register
- https://explorer.specnext.dev/documentation/manual/rev3/chapter/22
- https://sarah.speccy.cz/sarah/nextzxos_api.pdf

Automatické ověření: po `build-all.ps1` spustit
`node tests/bios21_regressions.cjs`. Testy modelují hardware; Next test
navíc provádí bootstrap, kontroluje obsah NEXu, MMU a výběr aktualizace.

## Opravy po testu na skutečném Nextu (15. 12. 2026)

Uživatel potvrdil funkční načtení adresáře po omezení RX dávky na 256 B
 a úspěšné stažení souboru na SD. Spouštění přes ENTER však selhalo:
Z80 ze Sáry neběžel (z Browseru ano), TAP skončil na bílé obrazovce.

- Rozsypaná čísla: ASCII `0` bylo při portování omylem nahrazeno číslem
  NextReg CPU. Opraveno na `ld a,'0'`, bez změny délky kódu.
- Poslední atribut #5AFF je vyhrazen indikátoru aktivity; zavření dialogu
  jej už nepřebarvuje. Pasivní příjem a upload indikátor zapínají/vypínají.
- SNA/Z80 se uloží na SD a skutečný název se zobrazí pro ruční otevření v Browseru.
- TAP nadále používá M_TAPEIN/M_AUTOLOAD, ale před autoloadem nastavuje
  standardní bank0 přes #7FFD i BANKM a IM1/EI. Chybový návrat obnoví
  stránku Sáry, IX a DI. Účinek na bílé obrazovce musí potvrdit hardware.
- TRD/SCL zatím Next launcher nespouští: vrátí diskovou chybu15; nemá
  přecházet do TR-DOSu adresou #3D00 v ROM NextZXOS. BSDOS/ESXDOS beze změny.
- Kolize chybových kódů opravena: chybějící CIPRECVMODE má53, busy má50.

Testy ověřují sestavené rutiny a parametry předání OS, nikoli provedení
skutečné ROM NextZXOS. Nový test: tests/next_launch.test.js.
Reference: https://gitlab.com/thesmog358/tbblue/-/raw/master/docs/nextzxos/NextZXOS_and_esxDOS_APIs.pdf
(IDE_SNAPLOAD, M_TAPEIN, M_AUTOLOAD, M_P3DOS).
## Dlouhé názvy a stav spouštění

Next download nyní zachovává názvy do255 bajtů včetně mezer a přípony.
Při kolizi vytvoří např. 00001_Puvodni dlouhy nazev.tap, pak00002_…;
nejdelší jména se při kolizi zkrátí zleva na249 původních bajtů, aby se
vešla šestiznaková předpona. Stávající soubor nepřepisuje. FTP odesílací
buffer byl zvětšen také, takže dlouhý RETR/SIZE nepřepíše okolní data.
Názvy delší než255 bajtů se před kopírováním odmítnou. Jde o bajtové
názvy, nikoli novou podporu Unicode. Ruční editor uploadu má63 znaků.
BSDOS/ESXDOS zůstávají u svých původních názvů a limitů.

Přímo ze Sáry lze spustit TAP. SNA/Z80 se ukládají pro ruční spuštění v Browseru.
TXT/POK jsou prohlíženy jako text, obrazovky6144/6912B jako SCR.
Společný viewer posouvá TAB na další násobek8 sloupců (+13B v bance6).
Návrat z FTP textu navíc obnoví živý stav FTP jako návrat ze SCR (+3B
pevná RAM). Nejde o uložení historie zpráv serveru.
Progress: při každém obnovení přenosového údaje se pravá polovina řádku22
přebarví bíle. Červená/fialová původně zůstávala z Marked/Found.
Společná oprava pro download i upload, včetně jednotlivého souboru;
CYAN indikátor zůstává zachován. +15B banka6, -4B pevná RAM.
Oprava regrese STATUS4: clear_RX_buf nyni pouziva skutecnou delku RX
(TX_buf-RX_buf), nikoli polovinu souctu nestejne velkych RX/TX. Predtim
mazal i72B pripraveneho CIPSTART. Cilene reprodukovano testem; +0B.

K/help obnovuje ulozeny Speed/Host/Login/STATUS bez AT dotazu (+55B bank6).
Uzivatelsky test SNA stale konci BAD FILE NUMBER i s primym IDE_SNAPLOAD.
Stejny soubor funguje z Browseru; oprava snapshotu zatim neni hotova.

Aktuální Next sestava uloží SNA/Z80 a zobrazí skutečný název pro otevření v Browseru. Přímý start skončil BAD FILE NUMBER i v samostatném NEX testu. TAP lze dál spouštět přímo.

Na skutečném Nextu s NextZXOS 2.08 prošlo spuštění TAPu přes ENTER,
upload souboru 360 kB a restart přes Q.

Prioritou další změny je výběr místní cílové složky na SD přímo ze Sáry.
Cílem je vybrat složku v systémovém Browseru, vrátit se do stejné pozice
ve vzdáleném FTP adresáři a ověřit, že další download skončí ve vybrané
složce. Samostatně zůstává přímé spouštění SNA/Z80 v některé z dalších verzí.
