Sarah 128: rucni vydani aktualizace

Server: sarah.speccy.cz, adresar /~update/
Prihlaseni: stejne verejne prihlaseni jako puvodni Sara.

VERSION.TXT je pripraveny testovaci vzor; pred vydanim sjednot cislo
verze, datum a nazvy souboru se skutecne vydavanou sestavou.
Na server nejprve nahraj:
  SARA_ESX_LOADER.tap   pod jmenem SARA20ES.TAP
  SARA_BSDOS_LOADER.tap pod jmenem SARA20BS.TAP
  build/sarah           pod jmenem SARA20NX.DOT
Teprve potom nahraj/aktualizuj VERSION.TXT.
V tomto kroku se na server nic automaticky nenahrava.

Nejnovejsi blok je na zacatku; novy format s poznamkami:
  2.0 (release on 3.12.2026)

  WHATS NEW
  Fixed download buffer handling.
  Bookmarks verify the FTP session.

  SARA20ES.TAP
  SARA20BS.TAP
  SARA20NX.DOT

V samotnem souboru nejsou uvodni dve mezery tohoto prikladu.
Prazdny radek za verzi zacina text poznamek; dalsi prazdny radek jej
ukonci. Uvnitr odstavce tedy prazdne radky nepouzivat. Nadpis WHATS NEW
je soucast zobrazovaneho textu. Tri nasledujici radky jsou ESX/BSDOS/NEXT.
Stary format verze + tri nazvy bez prazdnych radku je stale podporovan.
Kazdy radek nejvyse63 tisknutelnych ASCII znaku; CRLF/LF/CR, bez BOM.
Cely nejnovější blok vcetne nazvu musi byt v prvnich4096 bajtech souboru.
Starsi bloky a TAPy mohou zustat za nim; historie se pri update nezobrazi.
Limit je pouze pro informacni text, nikoli velikost stahovane TAP.
Pri novejsi verzi se text zobrazi ve stavajicim prohlizeci:
Left/Right strankovani, BREAK zavre; potom Y/N pro stazeni.
Stejna/starsi verze zobrazi No newer version a ceka na klavesu.

Verze ma dve ciselne casti 0..65535: MAJOR.MINOR. Nejde o desetinne cislo.
2.10 je novejsi nez 2.9. 2.0 a 2.00 jsou shodne. Treti ciselna cast
se nepouziva. Za cislem muze byt mezera a libovolny tisknutelny popis;
povoleno je take "2.0. (release on ...)". Datum nema vliv na porovnani.
Nazvy TAP/DOT jsou prevzate z manifestu, bez cest; neni nutne je odvozovat
z cisla verze. Nazev souboru nejvyse12 znaku (8.3).
CRC ani velikost do manifestu nepatri.

Obsluha: CS+U. Platne spojeni k sarah.speccy.cz se pouzije znovu.
Jinak se stare spojeni uzavre a Sara se pripoji pevnym verejnym uctem
k sarah.speccy.cz:21 pomoci stejnych rutin jako bezne prihlaseni.
Host/User/Pass/Port profilu zustanou nedotcene v pameti i v CFG.
Po kontrole zustane spojeni k update serveru; navrat na puvodni server
vyberem profilu G. Y/N potvrzuje stazeni novejsi verze.
Po navratu se chybejici vypis adresare nacte automaticky, i po chybe
kontroly aktualizace, pokud FTP spojeni zustalo platne.
Manifest i TAP se nacitaji absolutni cestou, bez CWD.
Kontrola se pri startu sama nespousti.

Ulozeni: aktualni mistni adresar. BSDOS a ESXDOS v nem take ctou SARA.CFG.
ESXDOS: nazev TAP z prislusneho radku VERSION.TXT; pokud existuje, normalni downloader vytvori
cislovanou kopii. BSDOS: jmeno z BSDOS radku bez koncove .TAP (napr. SARA20BS) obsahujici TAP kontejner,
nikoli jiz rozbalene BASIC/CODE bloky. Pro spusteni v BSDOS je nutne
TAP rozbalit (TAPmaster). Automaticke spusteni zde neni implementovano.
NEXT DOT: nazev .DOT z tretiho radku. Stazeny soubor lze spustit z Browseru,
nebo po ukonceni Sary zkopirovat do C:/DOT/sarah (bez pripony).
Next DOT ma uzivatelskou konfiguraci C:/SYS/SARAH/SARAH.CFG a napovedu
C:/SYS/SARAH/SARAH.HLP. Pri aktualizaci ponech oba soubory na miste.
Behem kontroly/stahovani se bezici program ani puvodni verze neprepisuji.
Pro pripad chyby se overuje uspesne dokonceni FTP prenosu jako pri
beznych downloadech. Vlastni CRC aktualizace se nepocita.

Overeni na pocitaci:
1. Nahrat novou TAP Sary 2.0 a aktualni sara.hlp.
2. Serverovy manifest 2.0: CS+U ma oznamit, ze neni novejsi verze.
3. Pro kontrolovany test pouzit novejsi prvni radek (napr. 2.1) a
   existujici testovaci TAPy; Y stahne spravnou DOS variantu, N zrusi.
   Po testu vratit spravne cislo vydani; neoznacovat trvale binarku 2.0
   za 2.1, jinak bude pri kazde kontrole znovu nabizena.
4. Overit puvodni soubor, CFG a nastaveni; nesmeji byt prepsane.
5. Zkusit chybejici manifest, nedostupny TAP, B pri stahovani a vice
   nez 4096 B historie v manifestu. Nasledne overit bezny LIST/download.

Pri dalsim vydani zmenit cisla update_version_major/minor v
update_manifest_bank.asm a nadpis v sarah_ftp_client.asm; znovu sestavit
oba loadery a build/sarah (assembly_next_dot.asm s -Ddot_a2).
