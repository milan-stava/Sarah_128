# SARAH 128 – NextZXOS DOT migration

## Zadání pro Codex / Hood, 18. 12. 2026

Cíl: jeden soubor `sarah` v C:/DOT/, spouštěný `.sarah`, bez externího NEX/BAS payloadu. Zachovat stávající funkce FTP klienta a ostatní platformy. Pracovat po etapách, nyní pouze DOT A1. Nepřepisovat funkční originály, nepushovat bez souhlasu.

## 1. Výchozí zdroj a audit

Použij nejnovější stabilní společné jádro z uživatelova projektu. Archiv `15 jako 12AI, ale delame Saru 128- Bytefest 2026 edition.zip` již obsahuje starší Next experimenty; není čistým baseline. `build/compare00441` je referenční kopie, nikoli automaticky vhodná náhrada celého projektu. Porovnej Git historii a lokální změny, zaznamenej konkrétní commit a diff. Zachovej necommitované uživatelské změny. Vytvoř samostatnou větev `next-dot` po kontrole stavu repozitáře. A1–A12 experimentální NEXy nepoužívej jako základ.

V archivu ověřeny tyto soubory:
- `assembly_next.asm`: generuje next-main.bin (#6000, #6000 bajtů), next-bank6.bin (#C000, #4000 bajtů), následně SAVENEX. Logická programová banka 6. Bootstrap kopíruje 8 KB do #6000. Různé konfigurace mají různé fyzické banky.
- `next_platform.asm`: next_start, next_page128, next_exit (reset); tabulka next_ram_banks při next_browser_direct. Mapování nelze slepě převzít jako bezpečné pro DOT.
- `next_tap_menu.asm`: next_basic_start, next_restore_os, pokusy IDE_SNAPLOAD, M_AUTOLOAD, tapload.bas; obsahuje také next_load_nex. Nepovažuj celý soubor za odstranitelný bez auditu závislostí.
- `next_launch_io.asm`: starý M_TAPEIN/M_AUTOLOAD handoff.
- `STAV-ROZPRACOVANO.md`: aktualizuj po každé etapě, zachovej historii.

Odstraň nebo izoluj experimentální Q/TAP/SNAP cesty pouze pro nový Next DOT build. Neměň BSDOS, esxDOS ani ostatní cíle; zachovej původní buildy. NEX loading není součástí tohoto experimentu, nesmí se nepozorovaně rozbít. Pokud je třeba dočasně vypnout akci v DOT A1, jasně ji označ a bezpečně vrať řízení do GUI.

## 2. DOT A1 – pouze start, FTP a návrat Q

Nejdříve prostuduj lokální dokumentaci NextZXOS_and_esxDOS_APIs.pdf a příklady nativních DOT aplikací. Ověř přesné API a ABI, zejména alokaci/uvolnění paměti, čtení vlastního souboru/payloadu, návratový kontext, omezení 8KB DOT oblasti #2000–#3FFF. Nevymýšlej čísla API ani adresy ROM.

Navrhni malý rezidentní bootstrap/trampolínu a připojený payload v jediném souboru. Ověř, jak spolehlivě získat handle/cestu vlastního DOT souboru; nespoléhej bez dokumentace na aktuální adresář ani na to, že OS automaticky načte data za 8KB. Pokud existuje vhodnější dokumentovaný mechanismus, popiš ho před implementací. Alokuj aplikační stránky podle dokumentace, nepřepisuj naslepo RAMdisk, BASIC ani systémové banky. Zachovej logické rozložení Sáry, minimalizuj změny společného kódu. Zkontroluj stack, bank6, transfer/directory buffery, video RAM a sysvars.

Před změnou kontextu ulož skutečný vstupní SP a všechny ABI-vyžadované registry/stav. Zmapuj, co Sára mění: MMU, paging a jeho systémové stíny, ROM, IY, alternativní registry, IM/IFF, turbo, Layer2, obrazovku, sysvars, stack, otevřené soubory a síť. Obnov potřebný stav ve správném pořadí; návratová trampolína a její data musejí zůstat dostupné až do RET. Nepoužívej reset, skok na odhadnutou ROM adresu ani uměle vytvořený BASIC stack. Při Q ukonči FTP korektně, zavři vlastní handly, uvolni vlastní stránky, obnov původní kontext a vrať se podle DOT ABI. Stejná bezpečná cesta při částečném selhání inicializace. Neobnovuj slepě starý snapshot sysvars přes legitimní změny OS.

A1: TAP/SNA/Z80 handoff zatím vypnutý; žádné nové loader experimenty. Zachovej GUI, FTP, konfiguraci, download/upload. Minimalizuj kód pod #C000, hlídej hranice a velikosti assembler ASSERTy. Sestav skutečným SjASMPlus, uveď příkaz, výstup, velikost, mapu a případné chyby. Výstup označ SARAH DOT A1; pro test kopie jako `sarah` bez přípony. Žádné tvrzení o úspěšném runtime testu bez jeho provedení.

Akceptace A1: `.sarah` z NextBASICu, GUI, login, listing, download/upload, Q do původního BASICu bez resetu; opakovaný start/Q; zachování existujícího BASIC programu a proměnných při Q; chyba inicializace bez zamrznutí; ověření ostatních buildů. Nejprve CSpect, následně skutečný Next KS3. Zastav po A1 a vyčkej na výsledky uživatele.

## 3. Ověřená reference DOTTEST24 (pro pozdější A2)

Uživatel potvrdil úspěšný test kombinovaného DOTTEST24 v CSpectu. Binární originál `dottest24`, 364 bajtů, SHA256 `0f856c2c52bf12fba819b83f9ed3f35b1f5bde6c3165d14a13b87a2d5cd7484f`. `DOTTEST24.asm` je ručně rekonstruovaný zdroj z tohoto originálu, nikoli nový testovaný build. Nejprve sestav a porovnej byte-for-byte (`fc /b dottest24 dottest24-rebuilt` ve Windows). Nezaměň originál za rekonstrukci, dokud porovnání neprojde.

Test: NEW, .dottest24, T/S/Z/Q. T: `10 .tapein "C:/AMAUR128.TAP"` a `20 SPECTRUM LOAD`. S: `10 SPECTRUM "C:/wolf2004level2-KM.sna"`. Z: `10 SPECTRUM "C:/GIHERO.Z80"`. Q: běžný RET s carry clear. Automatický start přes NEWPPC=10, NSPPC=0, RET do interpreteru. PROG=#5C53, VARS=#5C4B, NEWPPC=#5C42, NSPPC=#5C44. RST #18 / DW #1655 (MAKE_ROOM) v původním DOT kontextu; nepřenášej tuto rutinu do přemapovaného aplikačního kontextu bez obnovy OS. BASIC číslo řádku big-endian, délka těla little-endian včetně #0D. SPECTRUM=#A3, LOAD=#EF. `.tapein` je v této šabloně ASCII. Celkové délky šablon TAP=37, SNA=32, Z80=21 bajtů.

Ověřený Z80 řádek: `00 0A 11 00 A3 22 43 3A 2F 47 49 48 45 52 4F 2E 5A 38 30 22 0D` (21 bajtů). ASCII SPECTRUM nefungoval. Starší verze měly také chybný opcode LD BC; nevracet se k nim.

## 4. A2 – až po schválení A1

Převezmi mechanismus DOTTEST24, nikoli jeho pevná jména nebo testovací menu. Použij skutečnou lokální cestu po downloadu (ověř exp_name, drive a CWD). Dynamicky vytvoř tokenizované řádky a délky, kontroluj kapacitu bufferu, uvozovky, řídicí znaky a limity NextBASICu. Podporuj TAP/SNA/Z80 case-insensitive. TAP zatím ověřený přímý SPECTRUM LOAD, nikoli systémová nabídka volby stroje. Před handoffem korektně ukonči aplikaci a obnov OS, uchovej šablonu a cestu v bezpečné paměti až do použití. Původní DOTTEST24 vyžaduje PROG=VARS; při neprázdném BASICu odmítá změnu. V A2 nesmí dojít k tichému smazání programu; dohodni další strategii s uživatelem. Ověř také nedostatek paměti, neexistující soubor, dlouhou cestu, mezery a návrat při chybě. A3: širší testy, případná nabídka stroje, optimalizace.

## 5. Co neopakovat

NEX pokusy: M_AUTOLOAD fungoval jen u některých TAP; Amaurote a Batman selhávaly. IDE_BASIC z NEXu uměl jednoduchý BORDER, ale handoff tapload.bas byl nespolehlivý. Pokusy s IDE_SNAPLOAD vracely chyby. Q přes reset, umělý stack nebo M_GETERR neřešil návrat. Není důvod znovu zkoušet tyto cesty v A1. DOTTEST14 ověřil automatický TAP, DOTTEST23 ruční Z80, DOTTEST24 kombinovaný automatický handoff. Nezaměňuj test malého DOTu za ověření velké aplikace s přemapováním.

## 6. Výstup pro uživatele

Uveď baseline/commit, seznam změněných souborů, odstraněné/izolované experimenty, zdůvodnění paměťového návrhu, build příkaz a log, binární výstup, neověřené předpoklady a přesný testovací postup. Aktualizuj STAV-ROZPRACOVANO.md. Neprováděj push ani A2 bez souhlasu. Pokud dokumentace nedává bezpečný postup, zastav a popiš konkrétní blocker místo dalšího pokusu naslepo.
