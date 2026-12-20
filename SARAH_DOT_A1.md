# SARAH 128 DOT – release kandidát 2.0 (sestavení A2.8)

## Stav k 20. 12. 2026

Vývojová větev `next-dot`. Samostatný spustitelný soubor [build/sarah](build/sarah), 49 152 B, SHA256 `005FA638BCFDC5DF9311385BFFBA5F807C8BC314E8698394761C44AB4F1A5669`.

Zkopírujte ho do `C:/DOT/sarah` a v NextBASICu spusťte `.sarah`. Pro spuštění z Browseru může mít kopie příponu `.DOT`. Ve zvoleném místním adresáři používejte `SARA.CFG` a `SARA.HLP` jako dosud.

**Požadavek na Wi-Fi firmware.** Před spuštěním ověřte, že ESP8266 podporuje pasivní příjem TCP pomocí příkazů `AT+CIPRECVMODE`, `AT+CIPRECVLEN?` a `AT+CIPRECVDATA`, ve formátu odpovědi popsaném v [poznámkách k firmwaru pro Next](NEXT.md). Starší nekompatibilní firmware bude vyžadovat aktualizaci. Sára již při chybě 53 zobrazí výzvu k aktualizaci Wi-Fi firmwaru.

```powershell
& 'D:\zx\Tools\SjasmPlus\sjasmplus.exe' --zxnext -Ddot_a2 --sym=build/dot-a2.sym --lst=build/dot-a2.lst assembly_next_dot.asm
node tests/next_dot_a1.cjs --a2
```

- TAP (včetně Amaurote), SNA, Z80 a NEX byly úspěšně spuštěny přímo ze Sáry na skutečném Nextu. TAP používá vlastní krátký pomocný BASIC, který se při spuštění smaže. Snapshoty a NEX používají systémová volání po ukončení DOT příkazu. Původní BASIC při spuštění hry může být nahrazen.
- Ukončení Q a stahování byly potvrzeny na hardwaru již v etapě A1. Q používá skutečný návratový kontext DOT příkazu. V volá systémový Browser.
- A2.3 respektuje `KeepWifi` při Q i spuštění hry. Při `KeepWifi=1` se živá FTP relace zachová a následující spuštění ji může využít. Při `KeepWifi=0` se odhlásí. Oprava opětovného přihlášení je potvrzena na skutečném Nextu.
- A2.4 opravuje V–local. Parametry systémového Browseru jsou v pracovním prostoru BASICu, při volání je obnoveno původní mapování a zásobník. Funkční Browser a upload jsou potvrzeny na skutečném Nextu.
- Help, CFG a záložky již také prošly testy na skutečném Nextu. A2.5 upravuje ruční aktualizace CS+U pro formát `.DOT` ve třetím řádku manifestu. Výběr názvu a validace přípony jsou ověřeny modelovým testem.
- A2.6 opravuje prohlížení SCR ve společném jádře BSDOS, esxDOS a Next. Po dobu stahování a zobrazování obrázku jsou vypnuty výpisy, posun FTP hlášení i zásah indikátoru Wi-Fi do obrazovky. Modelový test ověřil všechny přijaté obrazové bajty (6144 i 6912) ve všech třech sestaveních. Oprava SCR je potvrzena na skutečném Nextu.
- A2.7 sjednocuje název vydání na SARAH 128 2.0 ve všech třech sestaveních. Nadpis i podtržení jsou vystředěné na 64znakovém řádku, zachovává se označení platformy.
- A2.8 doplňuje do nadpisu zkrácené období vývoje `12/21-12/26`.
- Prodleva zhruba čtyř sekund před nahráváním TAP se projevuje také při spuštění téže hry přímo z Browseru NextZXOS.
- Rezidentní DOT včetně zásobníku zabírá 3 274 B, banka 6 má 9 122 B. Při migraci DOT byly BSDOS, esxDOS i původní standardní NEX binárně shodné s výchozí verzí až do společné opravy SCR. A2.6 přidává 8 B do pevné části všech tří aktuálních variant a obsahuje nové BSDOS a esxDOS loadery.
- Sestavení bez `-Ddot_a2` zachovává diagnostickou etapu A1. Referenční DOTTEST24–27 a jejich modelové testy jsou zachovány pro další vývoj.

Před finálním vydáním zbývá ověřit ruční aktualizaci a vzhled upraveného nadpisu na skutečném Nextu. Spouštění stažených DOT příkazů je odloženo.

## Historická etapa A1

## Stav k 18. 12. 2026

Větev `next-dot`, výchozí commit `07300495d60ef36f878bb5eaa23fef31f4a26ace`.
Výstup `build/sarah` bez přípony, 49 152 B.
SHA256 `73EA11F63F85D95DA8E628567F0FE8A8E0970D31BB3771DEC2F50543845794DD`.

První testovací sestava. Spuštění na CSpectu a fyzickém Nextu čeká na ověření.

## Sestavení

Z kořene projektu v PowerShellu:

```powershell
New-Item -ItemType Directory -Force build | Out-Null
& 'D:\zx\Tools\SjasmPlus\sjasmplus.exe' --zxnext --sym=build/dot.sym --lst=build/dot.lst assembly_next_dot.asm
```

SjASMPlus 1.20.3, 0 chyb, 0 varování. Kompletní log je v `build/dot-a1-build.log`.

## Paměť

| Oblast | Obsah |
|---|---|
| #2000–#3FFF | Rezidentní DOT bootstrap, včetně zásobníku a mostů k systému |
| #4000–#5AFF | Obrazovka ULA, zálohovaná do samostatné alokované stránky |
| #5B00–#5FFF | Systémové proměnné NextZXOS |
| #6000–#AB5B | Společné jádro, Wi-Fi BIOS a DOT adaptér (19 292 B) |
| #AB5C–#BCBF | Rezerva 4 452 B |
| #BCC0–#BFBF | Historie FTP adresářů a aplikační zásobník |
| #C000–#E369 | Logická banka 6, využito 9 066 B, zbývá 7 318 B |

Bootstrap včetně pracovních proměnných a 512 B zásobníku zabírá 1 632 B v oblasti DOT, zbytek prvních 8 KiB je výplň. Za ní následuje 24 KiB hlavního programu a 16 KiB banky 6. Vstup získává vlastní handle přes M_GETHANDLE. IDE_BANK alokuje 16 samostatných 8KiB stránek (tři pevné, dvanáct pro logické banky 0, 1, 3, 4, 6, 7 a jednu pro obrazovku). Tabulka obsahuje skutečná čísla jednotlivých stránek.

Příkaz zůstává v aktivním DOT kontextu. Rezidentní mosty předávají diskovým hookům HL; aplikace nadále používá svůj běžný IX. Otevřené handly eviduje DOT a odmítá zavření cizího handlu. Browser se volá pomocí M_P3DOS v obnoveném mapování BASICu. Q se pokusí o QUIT a uzavření FTP socketu, zavře vlastní handly, obnoví obrazovku, mapování a CPU speed, uvolní stránky a vrátí se přes skutečný uložený vstupní zásobník. Systémové proměnné se plošně nepřepisují. A1 vyžaduje standardní obrazovku ULA a NextZXOS režim.

## Změny

- `assembly_next_dot.asm`, `next_dot_bootstrap.asm`, `next_dot_platform.asm` – nový build, rezidentní prostředí, mapování, diskové mosty, návrat Q a V.
- `sarah_ftp_client.asm`, `esxdos_launch_bank.asm`, `esxdos_launch_io.asm` – podmíněný build DOT A1, nadpis a bezpečné uložení spouštěných formátů bez automatického spuštění.
- `disk_operations_esxdos.asm`, `cfg_esxdos_bank.asm`, `cfg_write_bank.asm`, `next_filename_bank.asm`, `text_viewer_io.asm` – podmíněné diskové vstupy DOT.
- `tests/next_dot_a1.cjs` – test sestaveného bootstrapu s modelem API a nesousedícími RAM stránkami.

Experimentální NEX rutiny se do DOT sestavy nezahrnují. ENTER na TAP, SNA, Z80 a NEX stáhne soubor a oznámí, že automatické spuštění je v DOT A1 vypnuto. Formáty lze stahovat i běžnou funkcí D.

## Ověření

- DOTTEST24 rekonstruován s direktivou DEVICE; `fc.exe /b dottest24 dottest24-rebuilt` bez rozdílů, 364 B.
- Test bootstrapu v modelu prošel pro nesousedící stránky, selhání alokací, chybu vlastního handlu, chybu čtení i zkrácené čtení. Dále kontroluje návrat z Browseru, původní RAM a obrazovku, otevření a zavření souboru a odmítnutí cizího handlu.
- BSDOS, ESXDOS a standardní Next NEX přeloženy v oddělené pracovní kopii a binárně porovnány s HEAD. Všechny výsledky shodné.
- Model nesimuluje skutečný ROM NextZXOS ani Wi-Fi, takže zatím nepotvrzuje reálné fungování přechodů do systému, GUI, FTP a návratu Q.

## Test na CSpectu, potom na KS3

1. Zkopírovat `build/sarah` do `C:/DOT/sarah`. Testovat nejprve na kopii SD obrazu.
2. Spustit NextBASIC ve standardním režimu ULA. Zadat `.sarah`. Nadpis má být SARAH 128 DOT A1.
3. Ověřit start a Q bez připojení. Po návratu znovu zadat `.sarah`, zopakovat alespoň třikrát.
4. Ověřit zachování existujícího programu i proměnné, např. zadat `10 PRINT "ZACHOVANO"`, poté přímo `LET a=12345`, `.sarah`, Q, `LIST` a `PRINT a`.
5. Ověřit CFG, help, login, LIST, pohyb v adresáři, malý download i upload. Porovnat skutečný obsah souborů. Vyzkoušet V a návrat přes SPACE.
6. Vyzkoušet ENTER na TAP/SNA/Z80/NEX. Soubor se uloží a Sára nabídne návrat do GUI. Žádné automatické spuštění.
7. Q při aktivní FTP relaci, ověřit návrat do NextBASICu a opakovaný login.
8. Pokud start nebo funkce selže, zaznamenat přesnou hlášku, poslední obrazovku a zda bylo možné se vrátit. Zatím nepokračovat k A2.

Příručky: lokální `build/NextZXOS_and_esxDOS_APIs.pdf` (NextZXOS 2.08), ověření návratových registrů IDE_BANK podle referenční implementace z88dk v `libsrc/target/zxn/esxdos/z80/asm_esx_ide_bank_alloc.asm`.
