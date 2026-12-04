Sarah 128: rucni vydani aktualizace

Server: sarah.speccy.cz, adresar /~update/
Prihlaseni: stejne verejne prihlaseni jako puvodni Sara.

VERSION.TXT je pripraveny vzor pro verzi 2.0.
Na server nejprve nahraj:
  SARA_ESX_LOADER.tap   pod jmenem SARA20ES.TAP
  SARA_BSDOS_LOADER.tap pod jmenem SARA20BS.TAP
NEXT radek je rezervovany; Next sestaveni jeste neexistuje.
Teprve potom nahraj/aktualizuj VERSION.TXT.
V tomto kroku se na server nic automaticky nenahrava.

Prvni ctyri radky jsou vzdy nejnovejsi vydani:
  2.0 (release on 3.12.2026)
  SARA20ES.TAP
  SARA20BS.TAP
  SARA20NX.TAP

Starsi ctyrradkove bloky mohou zustat pod nimi a starsi TAPy ve slozce.
Prvni blok musi byt uplny, bez prazdnych radku. Kazdy radek nejvyse
63 ASCII znaku. CRLF, LF i CR jsou podporovane. UTF-8 bez BOM lze
pouzit, pokud samotny obsah zustane ASCII. Sara cte nejvyse 512 B.

Verze ma dve ciselne casti 0..65535: MAJOR.MINOR. Nejde o desetinne cislo.
2.10 je novejsi nez 2.9. 2.0 a 2.00 jsou shodne. Treti ciselna cast
se nepouziva. Za cislem muze byt mezera a libovolny tisknutelny popis;
povoleno je take "2.0. (release on ...)". Datum nema vliv na porovnani.
Nazvy TAP jsou prevzate z manifestu, bez cest; neni nutne je odvozovat
z cisla verze. Nazev TAP nejvyse12 znaku (doporuceno8.3).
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

Ulozeni: aktualni mistni adresar, odkud se cte SARA.CFG.
ESXDOS: nazev TAP z prislusneho radku VERSION.TXT; pokud existuje, normalni downloader vytvori
cislovanou kopii. BSDOS: jmeno z BSDOS radku bez koncove .TAP (napr. SARA20BS) obsahujici TAP kontejner,
nikoli jiz rozbalene BASIC/CODE bloky. Pro spusteni v BSDOS je nutne
TAP rozbalit (TAPmaster). Automaticke spusteni zde neni implementovano.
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
   nez 512 B historie v manifestu. Nasledne overit bezny LIST/download.

Pri dalsim vydani zmenit cisla update_version_major/minor v
update_manifest_bank.asm a nadpis v sarah_ftp_client.asm; znovu sestavit
oba loadery.
