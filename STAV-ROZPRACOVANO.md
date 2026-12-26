## 26. 12. 2026 - BSDOS dlouhe nazvy adresaru

SARA_BSDOS_LOADER.tap. Hlavicka +6 az +31, 26 znaku, doplneni mezer, kolize prvnich max. 20 znaku a _00001. Preklad bez chyb a varovani. Instrukce z TAP overeny pro delky 1-40 vcetne pozice pripony a hranic hlavicky. Node nedostupny. Dalsi krok: vyzkouset na BSDOS dlouha jmena a kolize SEADX pri kopirovani stromu. HLP doplnen, commit a push next-dot schvaleny.

## 26. 12. 2026 - BSDOS TAP volby v menu

SARA_BSDOS_LOADER.tap, 35642 B. CS+T Run a SS+T Del aktualizuji Y/N ihned v zelenem menu, bile atributy #5A8B a #5A91. Preklad bez chyb, kontrola binarky: 64 znaku, pozice 23 a 34, masky FTP a C. Testy upraveny, Node nedostupny. Uzivatel potvrdil vzhled na BSDOS. Commit a push na next-dot schvaleny. Dalsi krok: po praci na BSDOS browseru pripravit vydani na itch.io, pred zverejnenim overit prepinani a navrat z dialogu.

## 26. 12. 2026 - Next A2.47 test stromu Platoterm

FileZilla 000088, 20:10:49 az 20:17:15, 68 RETR a 151 LIST, vsechny 226, 3954726 B dle SIZE, 386 s vcetne predbezneho pruchodu. Bez zmen kodu. Dalsi krok: overit na Nextu SS+ENTER a CS+U, opakovat upload. Bez pushe.

## 26. 12. 2026 - Next A2.47, navrat k verzi 65

Verze 66 IE D:52 E 52, 122880 B. Vracime 65 bez RX fronty, build/sarah shodny SHA256 B4D3E393AE737BF7926D21D54F2354EB7A9B0DAF46F0CE7DC0D648107D2F7BC4. Vsechny tri preklady bez chyb. Next GAUNT3.TAP 51 s, shoda 344602 B. Dalsi krok: opakovany upload, SS+ENTER a filtr, navrat V/U, CS+U a kopirovani stromu na Nextu. Node nedostupny. Commit a push next-dot schvaleny.

## 26. 12. 2026 - Next A2.48 test 66, zaloha 65

Overena verze build/saraha65.dot A2.47, 51 s, 344602 B shodnych, SHA256 B4D3E393AE737BF7926D21D54F2354EB7A9B0DAF46F0CE7DC0D648107D2F7BC4. Nova build/saraha66.dot = build/sarah SHA256 3BFA7EB22E38CC4EC6C476556EBBF373166BAE5840F61565E641407513B41048. RX behem TX, vlastni FIFO 255 B, 159 T pri prazdnem RX, Speed 12, 40 ms, 3,5 MHz, 2048 B. Preklad bez chyb, Node nedostupny. Dalsi krok: GAUNT3.TAP do build, overit log a obsah, pri uspechu zvazit 133 T. Bez pushe.

## 26. 12. 2026 - Next A2.47 test 65 overen

FileZilla 000087 STOR GAUNT3.TAP 14:37:54 az 226 OK 14:38:45, 51 s proti 52 s verze 64. Build/GAUNT3.TAP shoda vsech 344602 B. Dalsi krok: opakovat 65 pro overeni stability. Bez pushe.

## 26. 12. 2026 - Next A2.47 test 65

Build/saraha65.dot = build/sarah SHA256 B4D3E393AE737BF7926D21D54F2354EB7A9B0DAF46F0CE7DC0D648107D2F7BC4. Preklad bez chyb, proti 64 jen B=4 misto 6, 159 T, Speed 12, 40 ms, 3,5 MHz, 2048 B. Dalsi krok: GAUNT3.TAP proti 52 s, overit obsah. Bez pushe.

## 26. 12. 2026 - Next A2.46 test 64 overen

Build/GAUNT3.TAP z 14:35:04, 52 s, shoda vsech 344602 B s originalem. Dalsi navrh: 159 T (B=4), Speed 12, 40 ms, 3,5 MHz, 2048 B. Bez pushe.

## 26. 12. 2026 - Next A2.46 test 64

FileZilla 000087 .156 STOR GAUNT3.TAP 14:34:12 az 226 OK 14:35:04, 52 s. Obsah na prani uzivatele nekontrolovan. Dalsi krok: opakovat test 64 pro stabilitu. Bez pushe.

## 26. 12. 2026 - Next A2.46 test 64

Next build/saraha64.dot = build/sarah SHA256 EB879504020C60472A71B280C500C9BF39C50944D533B22382A6C4FD9CC2D8EB. Proti 63 jen Speed 12, 185 T, 40 ms, 3,5 MHz, 2048 B. Preklad bez chyb. Dalsi krok: GAUNT3.TAP, overit log a shodu obsahu, pri S:52 diagnostika RX behem TX. Bez pushe.

## 25. 12. 2026 - Next A2.45 upresneni S:52

WifiBios21_NX.a80 receive_byte vraci CY z bitu 2 #133B (RX overflow), ftp_read_byte pri CY hlasi 52. S:52 tedy konkretne preteceni RX pri cekani na SEND OK. Dalsi navrh: diagnostika RX behem DATA, otestovat 185 T pri Speed 12 a pauze 40 ms a porovnat obsah, pripadne prodlevy mezi davkami. Zatim bez implementace a bez pushe.

## 25. 12. 2026 - Next A2.45 test 63 selhal

FileZilla 000086 STOR GAUNT3.TAP 12:43:06, 150 bez 226. IE S:52 E 52 pri cekani na SEND OK, RX chyba UART. 28672 B (14 bloku), prvni rozdil offset 27697 od nuly, 730 rozdilnych B. Testy zatim preruseny. Dalsi krok: vyjit z fungujici 58 (60 s) nebo 62 (64 s, 224 T, shoda celeho souboru), pri dalsim ladeni rozlisit framing/overflow, testovat shodu obsahu. Bez commitu/pushe.

## 25. 12. 2026 - Next A2.45 posledni test pro tuto chvili

Next build/saraha63.dot = build/sarah SHA256 96F6CDC5D260AE7E10419915B10A63E266423280B9B6BA2C4D2A350B15E0572C. Smycka 185 T pri volnem TX (B=6), pauza 40 ms, Speed 14, 3,5 MHz, blok 2048 B. Preklad bez chyb, kontrola listingu, Node nedostupny. Dalsi krok: vyhodnotit GAUNT3.TAP proti 64 s verze 62 a 60 s verze 58, overit shodu obsahu. Dalsi ladeni pozdeji podle vysledku. Bez commitu nebo pushe.

## 25. 12. 2026 - Next A2.44 test 62 overen

FileZilla 000084 STOR GAUNT3.TAP 12:40:17 az 226 OK 12:41:21, 64 s, shoda vsech 344602 B s originalem. A2.40 60 s, A2.41 68 s. Dalsi navrh: 185 T pri stejne pauze 40 ms, Speed 14, 3,5 MHz, blok 2048 B. Bez commitu/pushe.

## 25. 12. 2026 - Next A2.44 test 62

Uzivatel zkousi 62. Dalsi navrh: zrychlit smycku po mensich krocich s pauzou 40 ms a snizit rezii mimo data. Mezi bloky Next pouziva KEYSCAN, lze vyuzit ftp_poll_cancel jako pri cekani na ACK. Timeout S:48 nastava pri cekani na SEND OK. Dalsi krok: vyhodnotit STOR, delku a shodu s originalem pred dalsi zmenou. Bez commitu/pushe.

## 25. 12. 2026 - Next A2.44, pauza 40 ms

A2.43 verze 61 IE S:48 E 48, FileZilla 000083 12:35:38 STOR GAUNT3.TAP, 249856 B (122 bloku) shodnych s originalem, bez 226. A2.44 build/saraha62.dot = build/sarah SHA256 0834469E83A1FDA5B7C5DCEC8F861DF7B4EA17F5F1DE21D95B0F178F5D01E66D. Pauza #1500 40 ms, 224 T, 3,5 MHz, Speed 14, 2048 B. Preklad bez chyb, Node nedostupny. Dalsi krok: test 62, porovnat hash a cas, pri selhani zkusit Speed 12 pri stejne smycce. Bez commitu/pushe.

## 25. 12. 2026 - Next A2.43, omezeni tempa TX

A2.42 verze 60 selhala: FileZilla 000082 STOR 12:33:14, 150, 0 B, 421 Kicked by Administrator 12:34:03, bez 226. A2.43 build/saraha61.dot = build/sarah SHA256 07C41808CC2090FDB7D25322FA7B41705BDE8CDEC8B4AD2D4BD2370C26EE4857. Pauza 20 ms, 224 T misto 84 T na bajt, 3,5 MHz, Speed 14, 2048 B. Preklad bez chyb, kontrola listingu, Node nedostupny. Dalsi krok: GAUNT3.TAP, kontrola obsahu, pri chybe IE a faze. Bez commitu/pushe.

## 25. 12. 2026 - Next A2.41 test 59

FileZilla 000082 STOR GAUNT3.TAP 12:31:34 az 226 OK 12:32:42, 68 s, 344602 B, SHA256 shodny s originalem FC6D9BB71F0D2205890A9B63CB0EE9E259ADE6386269A00DE1D1242311698363. Uzivatel hlasi zpomaleni ke konci. Dalsi krok: porovnat 60 s A2.40 a 68 s A2.41 s testem 60 (A2.42), overit hash. Bez commitu/pushe.

## 25. 12. 2026 - Next A2.41 a A2.42, dva testy uploadu

build/saraha59.dot A2.41 pouze pauza #0A80 (20 ms), SHA256 87978AF45E3A43625E44675ABF08FCA49E6B612E837C56AE434785704AD777A2. build/saraha60.dot = build/sarah A2.42 navic next_upload_data, 84 T na bajt pri pripravenem TX, kontrola #56, timeout, RX chyby. SHA256 8092E4B15FEBD3987963C61D9C4020F952189BEA5713E48B8D0F7AE225B71625. Obe 3,5 MHz, 2 Mbaud, 2048 B. Preklady bez chyb, kontrola listingu, Node nedostupny. Dalsi krok: dva STOR GAUNT3.TAP v poradi 59 a 60, porovnat s 60 s A2.40, zkontrolovat delku a obsah. Overit SS+ENTER a navrat z Browseru. Bez commitu/pushe.

## 25. 12. 2026 - Next A2.40 Speed 14 potvrzen

Upload 60 s pri 2 Mbaud, 3,5 MHz, 2048 B. Odhad: upl_tx_start_wait #1500 cca 40 ms x 169 = 6,75 s. Navrh testu pouze Next DOT #0A80 (20 ms), ostatni parametry stejne, opakovane GAUNT3.TAP a kontrola obsahu. Potom pripadne zkratit smycku send_data pri zachovani TX empty, chyb RX a timeoutu. Zatim bez implementace. Otestovat SS+ENTER a navrat z Browseru. Bez commitu/pushe.

## 25. 12. 2026 - A2.40 Next upload overen

FileZilla 000081 .158 GAUNT3.TAP 344602 B, STOR 12:26:10 az 226 OK 12:27:10, 60 s proti 63 s A2.38. CPU 3,5 MHz, blok 2048 B, cil 2 Mbaud. Zbyva overit Speed 14, SS+ENTER a navrat z Browseru. Bez commitu/pushe.

## 25. 12. 2026 - A2.40 Next 2 Mbaud

A2.39 7 MHz selhal, FileZilla 000080 STOR GAUNT3.TAP 12:23:29, 150 bez 226, 54708 B z 344602 B. Next build/saraha58.dot = build/sarah SHA256 9F2517EF0A96681741CA995851DFABA2D3F5B6D99A7DD9DD3A71DA6F7F9C3778. Navrat k 3,5 MHz A2.38, 2048 B, index 14 (2000000 Bd, maximum BIOSu). Preklad bez chyb, kontrola listingu, Node nedostupny. Dalsi krok: Speed 14, GAUNT3.TAP proti 63 s, pri chybe IE a delka. Overit SS+ENTER a navrat z Browseru. Bez commitu/pushe.

## 25. 12. 2026 - A2.39 Next upload 7 MHz

A2.38 Speed 12 potvrzen uzivatelem, 63 s. Next build/saraha57.dot = build/sarah SHA256 8BC397212EF9E44870B01C247E5E077AB618D25BF4F5750E4D0E153BA9B41B6E. 7 MHz jen send_data, 3,5 MHz pred i po, zachovane AF, 2048 B, 1152000 Bd. Next preklad bez chyb, kontrola listingu, Node nedostupny. Dalsi krok: GAUNT3.TAP proti 63 s, pri chybe zapsat IE a delku na serveru. Overit SS+ENTER a navrat z Browseru. Bez commitu/pushe.

## 25. 12. 2026 - A2.38 upload Next overen

FileZilla 000079 .158 GAUNT3.TAP 344602 B, STOR 12:17:57 az 226 OK 12:19:00, 63 s proti 64 s A2.37. UART cil 1152000 Bd, skutecny Speed nepotvrzen. Dalsi navrh: 7 MHz jen pri odesilani dat, 2048 B, stejny UART, zachovat casovani pauzy po promptu a timeoutu. Overit SS+ENTER a navrat z Browseru. Bez commitu/pushe.

## 25. 12. 2026 - A2.38 Next upload 1152000 Bd

Next build/saraha56.dot = build/sarah SHA256 F91A2229799D1359107C9E58BD8AFB1C1EA2D9D5DC1433990F77002A8867BF23. Cil index 12 pro overene rychlosti 0-14 pokud BIOS dovoluje, obnova puvodni rychlosti. 2048 B, CPU 3,5 MHz. Next preklad bez chyb, kontrola listingu, Node nedostupny. Dalsi krok: GAUNT3.TAP proti 64 s, sledovat Speed, pripadne IE a pocet bajtu na serveru. Otestovat SS+ENTER a navrat z Browseru. Bez commitu/pushe.

## 25. 12. 2026 - A2.37 Next upload overen

FileZilla 000078 .158 GAUNT3.TAP 344602 B, STOR 12:14:20 az 226 OK 12:15:24. 2048 B za 64 s, 1024 B za 71 s. Dalsi navrh: 1152000 Bd, 2048 B, 3,5 MHz, overit skutecnou rychlost UARTu a srovnat se 64 s. Zbyva overit SS+ENTER a navrat z Browseru. Bez commitu/pushe.

## 25. 12. 2026 - A2.37 Next 2048 B, FIND s obnovou

Next build/saraha55.dot = build/sarah SHA256 9B084C0E81C8D9F0FC21D5F2EA7C958050FD7A82315A1A88AFE1B5F814D879CF. Next upload #800, limit 230400 Bd a CPU 3,5 MHz. I: ENTER hleda hned, SS+ENTER (#03) provede directory_retrieve a obnovi normalizovany dotaz z find_cache pres find_copy_pattern, pri chybe nepokracuje. Tri preklady bez chyb, kontrola listingu, Node nedostupny. Dalsi krok: GAUNT3.TAP proti 71 s, vyzkouset I s novym souborem na FTP, filtrem, BREAK a SS+I, navrat z Browseru. Bez commitu/pushe.

## 25. 12. 2026 - A2.36 upload Next overen, dalsi krok

FileZilla 000077 .158 GAUNT3.TAP 344602 B, STOR 12:09:14 az 226 OK 12:10:25. 1024 B za 71 s proti 512 B za 109 s. Navrh dalsiho testu: 2048 B, limit 230400 Bd, CPU 3,5 MHz. Pri dalsi uprave uploadu zapracovat schvalene I: ENTER hleda hned, SS+ENTER nejprve obnovi adresar a pak hleda. SS+ENTER vraci #03 v inkey.a80, ENTER #0D. Jen pro FIND, zachovat dotaz ve find_cache pres directory_retrieve, vyuzit obnovu vzoru z find_next_run, zachovat filtr a SS+I. Overit BREAK, chybu obnovy a navrat z Browseru. Zatim bez implementace a bez pushe.

## 25. 12. 2026 - TODO: volitelna aktualizace adresare pred I

Navrh k rozhodnuti. I prohledava ulozeny vypis. Na menicim se FTP muze chybet novy soubor, ale automaticky LIST by zdrzel kazde hledani. Zvazit volitelne obnoveni po potvrzeni dotazu, pred hledanim. Zachovat dotaz mimo INPBUFF, filtr a pri chybe nehlasit nulovy vysledek. SS+I ma dal prochazet stejne vysledky. Zmerit dobu na velkem adresari. Zatim bez implementace, aktualni test A2.36 viz nize.

## 25. 12. 2026 - A2.36 Next 1024 B a navrat z Browseru

Next build/saraha54.dot = build/sarah SHA256 67DE478E924BC7E5FACFA60014B3FDCE51888D9C1C927AA596A059BE2512148C. Limit 230400 Bd, CPU 3,5 MHz, blok #400. V a U na Nextu volaji pws2, PWD jen pri ftp_ready a platnem adresari, jinak titulek. BSDOS/ESXDOS NMI neprekresluje obrazovku, print_whole_screen sdili kontrolu. Tri preklady bez chyb, kontrola listingu, Node nedostupny. Dalsi krok: otestovat V a U se SPACE v podadresari a offline, GAUNT3.TAP proti 109 s, NMI na BSDOS/ESXDOS. Bez commitu/pushe.

## 25. 12. 2026 - A2.35 Next upload overen

FileZilla 000076 .158 GAUNT3.TAP 344602 B, STOR 12:02:15 az 226 OK 12:04:04, 109 s oproti 130 s A2.34. Dalsi test 1024 B pri limitu 230400 Bd a 3,5 MHz, stejny soubor. Overit skutecny index UART, soucet vyberu a CS+U. Bez commitu/pushe.

## 25. 12. 2026 - A2.35, soucet oznacenych a Next UART

Next build/saraha53.dot = build/sarah SHA256 D262A2F5CC225F9D7D9C9AAABF9618723442B9709BB81582051A97D68DAFEA28. Upload Next limit index 8 (230400 Bd), 512 B, 3,5 MHz. SPACE/M/I a filtr prepocitaji soucet LIST pres batch_scan, NLST a preteceni bez souctu. Banka 6 +158 B, BSDOS CFG limit 3942 B, CS+U sdili cfg_record, manifest 4096 B. Vsechny tri preklady bez chyb, Node nedostupny. Dalsi krok: otestovat vyber, filtr, CS+U, GAUNT3.TAP proti 130 s, potom pripadne 1024 B pri stejne rychlosti. Bez commitu/pushe.

## 25. 12. 2026 - Next A2.34, upload overen na realnem stroji

FileZilla 000075 (.158) GAUNT3.TAP 344602 B, 11:52:56 az 11:55:06, 226 OK. 512 B za 130 s proti 256 B za 201 s (000071 .157). Dalsi krok po domluve: Next 230400 Bd, 512 B, 3,5 MHz, stejny soubor, porovnat STOR az 226 a delku. Overit LIST abbr po D na BSDOS. Bez commitu/pushe.

## 25. 12. 2026: A2.34 - Next 512 B, rezim LIST po D

Next A2.32 GAUNT3.TAP 344602 B za 201 s, ESX xelda1 131103 B za 14 s, oba 226. A2.33 saraha51.dot Next upload 512 B, 3,5 MHz a 115200 Bd. A2.34 po D navrat do key_loop, zabrani dalsimu prikazu pri A=44, po stromu prekresli LIST/abbr. Tri preklady bez chyb, action_guards BSD/ESX, tree vsechny tri, next_upload --dot 29 kontrol prosly. TAPy v koreni, Next build/saraha52.dot = build/sarah SHA256 644C13EDCF8104EFD272E1DF4D56BD05B0CF4329CEA8BF36D2B1FE6934E26587. Dalsi krok: realny test LIST abbr a 512 B. Navrh souctu oznacenych souboru SPACE/I zatim bez implementace. Bez commitu/pushe.

## 25. 12. 2026: Next A2.32 - upload 115200 Bd

A2.31 po smazani zamceneho souboru: relace 000069 STOR 07:06:56, 150, 5632 B, bez 226, IE S:48. Predchozi P2:6 pokusy 000067/68 po 150 dostaly 550 cannot access file. Next DOT pri uploadu omezi UART na index 7 (115200), pouzije overeny index z IX+7 a AT kontrolu, po prenosu obnovi puvodni rychlost. CPU 3,5 MHz. Preklad bez chyb, next_upload --dot 29 kontrol, DOT A2 a tree next prosly. build/saraha50.dot = build/sarah SHA256 59145F1D7CF5209360FF41E273C81C6E7CEF1A5DBEB29105365116FF5596BE51. Dalsi krok: zkusit novy cil, sledovat Speed a 226. Bez commitu/pushe.

## 25. 12. 2026: Next A2.31 - srovnani 3,5 MHz

A2.30 opet P2:6 a E6, relace 000068 STOR 07:04:13, odpojeno 07:04:14. A2.31 jedina zmena oproti 48.dot je CPU 3,5 MHz misto 7 MHz pro bloky uploadu, UART stejny. Preklad bez chyb, next_upload --dot 23 kontrol a DOT A2 prosly. build/saraha49.dot = build/sarah SHA256 FD337997A4B9551C7D7B1B1048F2CF7C8B57E8C91EF657AD9275A3BEA166453F. Dalsi krok: realny test, zjistit Speed a fazi. Bez commitu/pushe.

## 25. 12. 2026: Next A2.30 - TX FIFO a stabilni takt

A2.29 IE P2:6 / E6, FileZilla 000067 STOR 07:00:23 150, odpojeno 07:00:24. Next DOT pri uploadu drzi 7 MHz pres CIPSEND, data i ACK, faze D ceka na TX empty (bit 4 #133B) misto pevne prodlevy na bajt. Spec https://wiki.specnext.dev/UART_TX a https://wiki.specnext.dev/UART_RX . Prikazy nadale sleduji TX full, 256 B bloky. BSD/ESX TAPy beze zmeny. Preklad bez chyb, model next_upload --dot 23 kontrol, DOT A2 a tree next prosly. build/saraha48.dot = build/sarah SHA256 F52256D4BBAF0CACF92D4AC83D37FC3C6B8F077541CDAAECEF1709CFD206FB4C. Dalsi krok: opakovany upload na realnem Nextu, zaznamenat Speed, fazi, delku a FTP 226. Bez commitu/pushe.

## 25. 12. 2026: Next A2.29 - S:48

A2.28 po 30464 B (119 bloku) zustala relace 000066 otevrena, B nereagovalo a Next hlasil IE S:48 / Err 48. A2.29 pokus s tempem TX, +36 us na bajt binarnich dat pri 7 MHz, kontrola B a timeoutu pri ACK kazdych 4096 misto 65536 pollu, B pres zotaveni, zapamatovani busy pro S6:48. Preklad bez chyb, next_upload --dot 22 kontrol a DOT A2 prosly. build/saraha47.dot = build/sarah SHA256 F7DA355A0B84C999D5435B4977B263D07C50A5E54AC12FFA2125A2E54B92C47F. Dalsi krok: realny prenos GAUNT3.TAP, kontrola 226, delky a B. Bez commitu/pushe.

## 25. 12. 2026: Next A2.28 - S6:8

Milan hlasi Initial error S6: 8AP, error 8. FileZilla 000065 STOR 06:52:39, odpojeno 06:52:40, 3840 B. Next pri cekani na SEND OK po payloadu po busy pokracuje v omezenem cekani, bez opakovani dat, pred promptem busy nadale zamitnuti. Vymazani zbytku jmena pred diagnostikou. Test next_upload --dot 22 kontrol, DOT A2, tree next prosly. build/saraha46.dot = build/sarah SHA256 225BCDDE2B27753D2DC7702B2729217E9ADA58DD692DB38C80DD0BAADA0E8BFB. Dalsi krok: opakovany realny upload, kontrola 226 a delky. TAPy A2.27. Bez commitu/pushe.

## 25. 12. 2026: A2.27 - kurzor bez spojeni

cls_9 maze take atributy #5900-#59FF, kl10 cisti okno, draw_cursor vyzaduje ftp_item_ready. Tri sestavy bez chyb, model offline atributu vsechny tri, idle a item_position BSD/ESX, DOT A2 a next_upload prosly. TAPy v koreni, build/saraha45.dot = build/sarah SHA256 7AB7064D903A81B7A2981007A3BA0E63ECF2EA751C7E740FBE8F5812726C56BC. Dalsi krok: realny test odpojeni a Next upload s fazi Initial error. Bez commitu/pushe.

## 25. 12. 2026: Next A2.26 - puvodni chyba pred ABOR

A2.25 hlasila 16/16, FileZilla 000064 STOR 06:48:29, odpojeno 06:49:01 bez ABOR/226, GAUNT3.TAP 59136 B (231 bloku). Next pri selhani promptu, TX nebo SEND OK pouzije primo zotaveni s kodem 6/5/8, bez ABOR. P/S doplneny o AT event 2 ERROR, 5 SEND FAIL, 6 BUSY. Preklad bez chyb, next_upload --dot 19 kontrol a DOT A2 prosly. build/saraha44.dot = build/sarah SHA256 761338C114DA484968C20872BDE11EEBF09098D7CD1EF79C47BC94AD3DA8C2C4. Dalsi krok: opakovat upload a zachytit cely Initial error. Bez commitu/pushe.

## 25. 12. 2026: Next A2.25 - diagnostika uploadu

Milan potvrdil automaticky prechod z lokalniho serveru na vychozi profil CFG po 23040 B. Next po chybe uploadu uklidi spojeni, ukaze puvodni chybu a fazi P prompt, S SEND OK, C close, F FTP, bez automatickeho prihlaseni. Test next_upload --dot 17 kontrol, next_dot_a1 --a2 a tree next prosly. build/saraha43.dot = build/sarah SHA256 9F9613AEDA78797CCC99E1FB9470F071BA59C2F6344B1E12B0CBED5FB374A193. Dalsi krok: opakovat upload na lokalni FTP a zachytit fazi a kod. Bez commitu/pushe.

## 25. 12. 2026: Next A2.24 - log FileZilla

FileZilla Server 192.168.0.105, Next .157, relace 000063: RETR saraha42.dot 49152 B potvrzeno 226. 06:45:39 SIZE GAUNT3.TAP 75008 B, 06:45:47 STOR v build/ s 150, 06:45:55 disconnected bez ABOR/226/426; lokalni build/GAUNT3.TAP ma 23040 B = 90 bloku. Predchozi relace 000062 06:30:51 STOR 150, 06:31:06 disconnected. Server nepotvrdil dokonceni; log sam neurcuje duvod ani iniciatora odpojeni. Dalsi krok: zjistit hlasku na Nextu, rozlisit chybu a zotaveni. Bez zmeny binarky, bez commitu/pushe.

## 25. 12. 2026: Next A2.24 - chyba 43 po 2 KB

Milan potvrdil BSDOS sipku vpravo A2.23. Next A2.23 upload skoncil po cca 2 KB chybou 43. Ta muze vzniknout pri CIPCLOSE=1 nebo sekundarne pri zotaveni CIPCLOSE=5/STATUS. A2.24 pouze Next: maximalne 3 pokusy o CIPSEND hlavicku nebo CIPCLOSE pouze pri vyslovnem AT_BUSY, bez opakovani dat, na chybe/zruseni uvolnit vlastni upload handle. Pri sekundarni chybe ukazat Initial error vedle konecne chyby. Preklad 0 chyb/varovani, next_upload --dot 16 kontrol, next_dot_a1 --a2 a tree next prosly. Next build/saraha42.dot = build/sarah SHA256 26F327A2FCEDAE55F1766955D4454D99BDBBA0275A745DC26595DE89F7067075. Dalsi krok: opakovany realny upload stejneho souboru, pri selhani oba kody, posledni stav a velikost na FTP. Skutecna pricina 43 zatim nepotvrzena. Bez commitu/pushe.

## 25. 12. 2026: A2.23 - CS+8/5 a Next UART TX

Milan potvrdil BSDOS upload a upresnil sipku vpravo pro posun o stranku. Spolecny page_move o 8 viditelnych polozek, doraz na prvni/posledni, vybrana polozka nahore. Opraveno prepisovani Z pri RL B a DJNZ z nuly, usetreno 204 B pevneho kodu. BSD test matice CS+8/5 0->8->16->16->8->0, item_position BSD/ESX, action_guards, TAP, tree prosly. Next DOT send_byte pouziva next_uart_tx: bit 1 #133B TX full, bit 3 RX near full nesmi vyvolat opakovani OUT. BIOS bin potvrzen 1F 1F 38 xx ED 59 01 E6 02 1F 1F, puvodni CY po OUT z bitu 3. Bit 2/6 vede k chybe 52. Test 256 B pres 512 kontrol FIFO, chyby RX, ACK timeout, DOT A2 prosly. Tri sestavy 0 chyb/varovani. TAPy v koreni, Next build/saraha41.dot = build/sarah SHA256 49CC3E63700E775EBCB6C36646159C0842A3D01782D8CB2757E9B84E924BE688. Dalsi krok: realny BSDOS sipka vpravo, Next 344KB opakovane, pri 48 zachytit posledni stav a delku na serveru. Bez commitu/pushe.

## 25. 12. 2026: A2.22 - Uploading a jmeno na vsech platformach

Milan potvrdil BSDOS vyber pres NMI na realnem stroji. Spolecna rutina upload_name vypisuje Uploading: a jmeno, Next poslednich 29 znaku, BSDOS docasne ukonci 10B jmeno v dir_print_buf. Preklady 0 chyb/varovani, test vypisu kratkeho a dlouheho jmena vsechny tri, BSD action_guards, ESX local_io, Next DOT a upload prosly. TAPy v koreni, Next build/saraha40.dot = build/sarah SHA256 64ED502C03F37E420C213658B4860A8428B69BCC602CA979DCB5223C581C7C1A. Dalsi krok: upresnit BSDOS sipku a po dotestovani diagnostikovat Next upload 48. Bez commitu/pushe.

## 25. 12. 2026: Next A2.21 a BSDOS sipka

Next upload aBbort misto B:stop, build/saraha39.dot = build/sarah SHA256 D47313FF372DC96904154C37CF1FF9FE8C5D4FBE4DB5ED4B574DD192DE2D789D, DOT a next_upload test prosly. BSDOS A2.20: model skutecne matice CS+6 a CS+7 pres INKEY, KEYSCAN, TAP wrapper a key_loop prosel (54548 kontrol item_position). Milan hlasi nefunkcni sipku dolu, zjistit fyzickou klavesu a zda jde o stranku nebo radek. Bez commitu/pushe.

## 25. 12. 2026: A2.20 - hvezdicka v G a Next upload

G zobrazi * pred jmenem profilu Default=1, vcetne 31 znaku. Tri sestavy 0 chyb/varovani, +24 B RAM6, BSD CFG 4100 B. Next B:stop a poslednich 33 znaku jmena. Testy cfg_edit BSD/ESX, action_guards BSD, esxdos_local_io a DOT A2 prosly. TAPy v koreni, Next build/saraha38.dot = build/sarah SHA256 A4C7806B531314CD33DA79A6FD08005DB774899F1BBB7874FED5965EF3398604. Milan hlasi opakovane selhani uploadu Next, naposledy chyba 48. Po dotestovani rozlisit cekani na prompt, SEND OK a FTP odpoved, zjistit posledni hlasku a zbyvajici bajty. Bez commitu/pushe.

## 25. 12. 2026: BSDOS A2.19 - U a load-kurzor

U ukazuje jmeno z GETCST/GETSUB, Y pouzije cislo souboru bez SEASX, N rucne, B/BREAK/EDIT zrusi. Press NMI to select, bez nove volby. NMI 1.67 vyzaduje HW stav SafeNMI/LIFO, nepouzivat JP 102. Pri cekani kontrola disku, adresare a cisla kazdych 256 prazdnych cyklu a pred Y. Po zmene obnovi dialog. BSDOS +309 B pevneho kodu, RAM6 beze zmeny. Preklad 0 chyb/varovani, action_guards 1722, tree a transfer_stats prosly. Dalsi krok: realny BSDOS SARA_BSDOS_LOADER.tap, U, NMI T, navrat, kontrola jmena a Y, N, B. Next saraha37.dot stale test uploadu, ESX A2.17 potvrzen. Bez commitu/pushe.

## 25. 12. 2026: Next A2.18 - jmeno pri uploadu

Milan potvrdil ESXDOS A2.17. Next A2.16 ze tri pokusu jednou 0 B, jednou cca 53 z 344 KB. A2.18 ukazuje pri prenosu Up B:stop a poslednich 30 znaku jmena pred Progress. Beze zmeny protokolu. Preklad 0 chyb/varovani, next_upload.test.js --dot (769 B, ACK timeout a B), next_dot_a1 --a2 prosly. Next build/saraha37.dot = build/sarah SHA256 9130B3CE6A766CEA9ED473414673E498BE0A8B8372990F18F362C564C2A26928. Dalsi krok: zjistit presnou chybu, stav a posledni FTP odpoved pri nedokoncenem uploadu, test stejnych dat pod novym jmenem. BSDOS load-kurzor zatim jen navrh. Bez commitu/pushe.

## 23. 12. 2026: A2.17 - ESXDOS upload z clipboardu Bob Fossil

U v ESXDOSu zkusí systemovy disk ($) /tmp/clip.tmp (Bob NMI SS+C na souboru, BREAK do Sary). Cte max 256 B a zavira vlastni handle, overuje typ 1, absolutni cestu, terminator, 1..12 znaku 8.3 jmena a vylouci ridici znaky/wildcard. Pri platnem zaznamu zobrazi konec cesty vcetne jmena, Y potvrdi upload, N prejde na rucni zadani, B/BREAK/EDIT zrusi. Pri chybejici/neplatne schrance rovnou puvodni rucni dialog (funguje i s nativnim NMI). Otevre potvrzeny absolutni soubor na aktualnim disku, CWD ani clipboard nemeni, FTP odesila jen basename. Pouziva stejny upload od SIZE/STOR. Schranku nelze spolehlive rozlisit podle NMI varianty ani urcit puvodni disk, je nutne potvrdit konkretni cestu na aktualnim disku. Narust ESX cca 15 B pevneho kodu, +316 B RAM6, CFG 4817 B. ESX preklad 0 chyb/varovani; esxdos_local_io (344898), action_guards (1700), transfer_stats (671), tree, item_position (54526) prosly. Model overil take absenci/odmitnuti/cancel, cizi handle, chyby cteni/zavreni, omezene cteni, dlouhou cestu a navazani na SIZE. K testu SARA_ESX_LOADER.tap; BSDOS TAP A2.15 a Next build/saraha36.dot A2.16 zustavaji. Help aktualizovan. Dalsi krok: LMN/realny ESXDOS s Bobovym NMI, SS+C/BREAK/U/Y, pote N a bez schranky. Bez commitu/pushe.

## 23. 12. 2026: ESXDOS - vyzkum vyberu uploadu v NMI menu

Bob Fossil Browser v1.00/1.01 lokalni manual a changelog, plugin _CLP z D:/zx_original/1zx/emul/LMNho emul/esxdos/BIN/BPLUGINS/_CLP: SS+C kopiruje vybrany soubor do schranky, BREAK vraci do prerusene aplikace. Staticka analyza _CLP (kod od offsetu #006C) potvrzuje, ze na systemovy disk ($) do /tmp/clip.tmp zapisuje nejprve jeden bajt operace (1=copy), potom aktualni cestu z F_GETCWD #A8 (bez NUL) a kratke jmeno vcetne NUL. Soubor tedy obsahuje odkaz, nikoliv kopii obsahu. Potencialni reseni bez zmeny Browseru: uzivatel fyzicky otevre NMI, SS+C, BREAK, v Sare U nabidne nacist cestu ze schranky s potvrzenim konkretniho jmena (pozor stary zaznam a disk), nebo rucni zadani. Na realnem ani v emulu zatim neovereno. Bob CS+L external command vraci jmeno pouze do BASICu pri .browse, plugin _EXT explicitne odmitne NMI; nevhodne pro bezici Saru. Nativni UB880D NMI je nezavisly modul, nenasel se obecny dokumentovany navrat libovolneho jmena, pouze specialni vyber TAP a diskovych obrazu. Oficialni esxdos.org uvadi 0.9.0 LFN do 65 znaku a nezavisle NMI.SYS. Dlouhodobe nejspolehlivejsi nativni F_OPENDIR/F_READDIR/F_CLOSE a maly vlastni vyber souboru, spolecny s BSDOS, nebo domluvit s Bobem dokumentovane API. Browser clipboard rozhrani soukrome a zalezi na verzi. Odkazy https://esxdos.org/index.html a https://www.thefossilrecord.co.uk/category/coding/ . Zatim pouze vyzkum, A2.16 beze zmeny.

## 23. 12. 2026: A2.16 - Next U vyber souboru v Browseru

Milan schvalil implementaci zatim jen Nextu; BS-DOS NMI menu je jeho vlastni, upravitelne v dalsi etape. U otevre stejny IDE_BROWSER pres rezidentni DOT most jako V, s odlisnou napovedou. ENTER vraci LFN z RAM7 (preneseno do rezidentniho bufferu 256 B pred obnovou MMU a uvolnenim prostoru BASICu), prevod #FF na NUL; SPACE/BREAK nebo chyba bez uploadu. Obnovuje GUI, border, drive a strankovani, predava jmeno a delku do puvodniho file_exist, SIZE, STOR/APPE/STOU a downloaderovych diskovych sluzeb pro upload. Plnych 255 znaku, zadny editor jmena na Nextu; ostatni platformy zachovavaji stavajici chovani. Narust pevneho kodu Next +32 B proti A2.15 (bios_start AE1B->AE3B), delka RAM6 beze zmeny (CFG 4939 B); rezidentni DOT +468 B vcetne 256 B bufferu, vysledny DOT stale 49152 B. Test next_dot_a1 --a2 overil jmeno pres hranici 8KB, 255 znaku, odmitnuti neplatneho a neukonceneho jmena, zruseni, navrat V, U pres SIZE/STOR, vsechny ostatni DOT regrese. Tree Next take prosel. Preklad 0 chyb/varovani. SARA.HLP doplnena. Next build/saraha36.dot = build/sarah SHA256 C214FE8EFCD37615DDC2E6C3469A744D237A9B08D46DCA25902C6E7483295F90. Dalsi krok: realny Next U, vyber souboru v podadresari a dlouheho jmena, SPACE/BREAK, V a skutecny upload. BSD/ESX TAPy A2.15 zustavaji aktualni. Bez commitu/pushe.

## 23. 12. 2026: Navrh vyberu lokalniho souboru pro upload

Milan chce vyber jednoho souboru v menu misto rucniho psani. Next IDE_BROWSER #01BA pres M_P3DOS #94: dokumentace build/next-api.odt potvrzuje C=1 Z=1 pri ENTER, HL kratke jmeno, DE dlouhe jmeno, oba #FF v RAM7; SPACE/BREAK C=1 Z=0. Soucasny V uz pouziva wildcard *: a overeny dot_browser; nutno ziskat a zkopirovat LFN pred ztratou mapovani RAM7, obnovit GUI a navazat na ftp_upload_file pred file_exist. BSDOS: nalezen Milanův zdroj D:/zx_original/1zx/projekty/bsdos/nmi menu bsdos/nmi167_mb03/nmi_menu.asm; KEY_T/SET_FIL nastavuje load-kurzor sluzbou #15, GETCST #12 vraci D/E adresar/disk, HL cislo souboru, GETSUB #16 32B hlavicku. Existujici NMI umoznuje nastavit cislo souboru a vratit se, ale neni dolozen obecny dialog s navratem jmena z grafickeho vyberu. ESXDOS vestaveny NMI nezjisten dokumentovany navrat libovolneho vybraneho souboru do volajici aplikace; standardni F_OPENDIR #A3 / F_READDIR #A4 / F_CLOSE #9B poskytne maly vlastni prohlizec, BSD alternativne KOLKOX #18/GETSUB #16. Oficialni zdroje https://gitlab.com/thesmog358/tbblue/-/tree/master/docs/nextzxos , https://esxdos.org/index.html , https://busy.speccy.cz/tvorba/mb308asm.htm . Navrh nejdrive nativni Next, BSD zkusit NMI s load-kurzorem, pripadne jednotny maly lokální prohlizec pro ESX/BSD. Zatim pouze vyzkum, binarky A2.15 beze zmeny.

## 23. 12. 2026: A2.15 - smisena stromova davka a velikost pred downloadem

D pro oznacene soubory a adresare: pokud je mezi viditelnymi oznacenymi polozkami adresar, zaznamena presna jmena a typy do volne casti CFG scratch. Dva pruchody vsemi vybranymi koreny, po navratu do rodice znovu LIST, vyhledani dle jmena a typu; spolecny soucet a F/D/procenta/KB/s, obnova lokalniho i FTP adresare a kurzoru. Bezne davky jen souboru nadale puvodnim downloaderem. Pred stromovym downloadem zobrazi Total: n KB (cela KiB) a ceka na klavesu, BREAK/B zrusi pred vytvorenim souboru/slozek. Pokud velikost nezname, preskoci vypis. Seznam korenu omezen docasnym prostorem do #FC00 (BSD 1288 B pro typy a jmena vcetne terminatoru); pri preteceni Transfer incomplete pred kopirovanim. Narust proti A2.14 +17 B RAM6 a cca 355 B pevneho kodu, CFG BSD 4124 B, minimum zachovano. Tri preklady 0 chyb/varovani; tree_directory BSD/ESX/Next testuje dva adresare a jeden soubor v davce (SPACE/FIND), celkove soucty, KB, zruseni pred prenosem a navrat; prosly. Regrese action_guards/transfer_stats BSD/ESX a DOT A2 take prosly. TAPy v koreni, Next build/saraha35.dot = build/sarah SHA256 90CF2402F9D15D5AD757DD21354B965E330AEE0613A85B33F71BB704BD73ADE0. Dalsi krok: prakticky test smisene davky, KB a Page Down. Bez commitu/pushe.

## 23. 12. 2026: A2.14 - download jednoho oznaceneho adresare

D pri jedine oznacene polozce (SPACE/FIND) vyhleda oznacenou polozku i mimo kurzor a pri typu adresar spusti existujici tree_download. Soubor ponecha bezne davce. Vice oznacenych adresaru nebo smisena davka zatim nepodporuje rekurzivni kopirovani. Spolecna oprava, tri sestavy 0 chyb/varovani; tree_directory test BSD/ESX/Next uspesny vcetne SPACE a FIND s kurzorem na jine polozce. Action guards BSD/ESX prosly. Aktualni TAPy v koreni, Next build/saraha34.dot = build/sarah SHA256 CE9C9B8445F6D5AEE92CCCC40C33DC8EA6B21544AA4F691359D58C0862A17DE1. Dalsi krok: prakticky test D po SPACE/FIND, Page Down a rychlosti. Bez commitu/pushe.

## 23. 12. 2026: A2.13 - Page Down/Up

Po obsluze klaves #09/#08 se dispatcher vraci primo do key_loop. Predtim mohl zmeneny registr A spustit druhou akci, vcetne opacneho strankovani. Spolecna oprava +10 B pevneho kodu, RAM6 beze zmeny. Regrese action_guards (1700 kontrol na variantu) a item_position (54526 kontrol, 3580 kroku na variantu) prosly BSD/ESX. Fyzicky test Page Down v BSDOS zbyva. Aktualni TAPy v koreni, Next build/saraha33.dot = build/sarah, SHA256 F9F04C5C4CA471274F11399CBC962522A3AA7D1D579FB6A05787E6A9B322143F. Mereni KB/s: porovnat stejny velky soubor na stejnem stroji a serveru, skutecne bajty / sekundy / 1024. RTC vzorkovani po blocich nepridava FTP prikazy ani cekani; skutecnou rezii overit A/B merenim. Dalsi krok: prakticky test strankovani a rychlosti, potom LFN ESXDOS. Bez commitu/pushe.

## 22. 12. 2026: A2.12 - KB/s a pocty adresaru, tri sestavy

Milan potvrdil spravnou strukturu v ESXDOSu A2.11 a schvalil KB/s a D: dokoncene/celkove adresare vedle F: souboru. V A2.12 se po potvrzenych blocich pocita kumulativni objem dat, RTC sekundovy vzorek pri prekroceni 2KB (Next 4KB), rozdil skutecnych KiB za uplynule sekundy, zobrazeni vpravo dole. Neni-li RTC platny, --KB/s. Zadne zmeny UART/interrupt, jedna rutina pro download a upload, pretrvava napric stromem. D: pocitadlo ze stejneho predbezneho LIST, zapocitava koren i prazdne slozky, kontrola poctu pri dokonceni. Next pri kolizi slozky pouzije stavajici next_unique_name_bank pro LFN, zachova case a ocislovanou kopii. LMN ROM README.md a ESXDOS.bin potvrzuji ESXDOS 0.8.9, ktery uklada kratka jmena velkymi pismeny; Sára uz predava case beze zmeny. Milan souhlasi nejprve dokoncit tento krok a nasledne prevzit LFN rutiny pro novy ESXDOS 0.9.0, se zpetnou kompatibilitou 8.3 v jedne TAP. Dokumentace https://www.esxdos.org/index.html uvadi LFN do 65 znaku v 0.9.0; konkretni M_DOSVERSION a diskove API overit pred integraci. LFN ESXDOS zatim neimplementovano.

Vsechny tri preklady bez chyb/varovani. Test stromu ve vsech trech variantach overil pocty F/D, realne vypocty 32/16/8 KB/s, prechod 59->0, nedostupny RTC, reset a kontinuitu mezi soubory, smiseny case a Next LFN/kolize. Regrese transfer_stats a download_buffer BSD/ESX, komplet DOT A2 prosly. Proti A2.11 +399 B pevneho kodu BSD/ESX, +369 B Next; RAM6 +39 B BSD/ESX a +42 B Next. CFG 4141 B BSD, 5150 B ESX, 4956 B Next; zachovano min 4097 B. K testu oba TAPy v koreni SARA_ESX_LOADER.tap (34441 B), SARA_BSDOS_LOADER.tap (35450 B), Next build/saraha32.dot = build/sarah (49152 B, SHA256 A623C79EC431C88004DD4F878B7691E84EEF1E3598AB3926AB984F93725F596C), 22:01:19. Dalsi krok: prakticky test KB/s a F/D v LMN a na Nextu, potom LFN ESXDOS. Bez commitu/pushe.

## 22. 12. 2026: Navrh ukazatele prenosove rychlosti

Milan se pta na cenove usporne zobrazeni KB/s. Aktualni Sara bezi pri prenosech DI, nelze spolehat na BASIC FRAMES. MB/eLeMeNt uz pouziva RTC72421 pro NOOP; sekundy jsou na portech #0003 (jednotky) a #0103 (desitky), overeno v D:/zx/projekty/bsdos/MB03Boot/rtc72421.a80. Next API M_GETDATE #8E vraci H=sekundy a L=setiny (pokud RTC podporuje), C=nedostupny RTC; dokumentace build/next-api.odt. Navrh: rozdil skutecne prenesenych bajtu za cca 2-4 s (opakovane vzorkovani po hotovem bufferu), celociselne KiB/s, zachovat existujici pocitadla a vyuzit prevod HL2ASCII. Pro strom vyuzit batch_done + prave prenesene bajty, pro upload merit potvrzene bloky. Pri chybejicim/neplatnem RTC udaj nezobrazovat, bez zasahu do UART nebo preruseni. Predbezny odhad 150-220 B kodu a male pocitadlo; v RAM6 po A2.11 BSDOS jen 83 B nad minimem CFG, pripadny presah dat do pevneho kodu. Zatim pouze navrh, A2.11 aktualni pro test.

## 22. 12. 2026: A2.11 - celkove procento potvrzeno v emulovanem ESXDOSu

Milan potvrdil, ze celkove procento pri stahovani adresaroveho stromu funguje. Dalsi krok: dokoncit prakticky test obsahu stromu, velikosti pismen, pretrvani udaje mezi soubory a polohy kurzoru po vypnuti filtru; potom BSDOS a Next. Bez dalsi zmeny binarky, bez commitu/pushe.

## 22. 12. 2026: A2.11 - celkovy prubeh kopirovani stromu, filtr a velikost pismen

Milan predbezne potvrdil spravne kopirovani souboru v A2.10 v emulovanem ESXDOSu, hlasi stale cislo 4507 (delka prvniho souboru), mizejici prubeh mezi soubory a velka pismena cilovych adresaru. Schvalil predbezny soucet a zluty ctverecek. A2.11 pouziva stejny pruchod stromem dvakrat: pouze LIST pro soucet souboru a 32bitovych velikosti (bez SIZE/dat/zapisu na disk), potom vlastni download. Spolecny batch parser a pocitadla, soucet pri kopirovani odpovida celemu stromu, ukazatel na dolnim radku zustava mezi FTP prikazy, 100 % az po dokonceni stromu, zluty ctverecek pri pocitani. Pri prekroceni 32bitove velikosti pouze pocet souboru, limit 65535 souboru. ESXDOS neprevadi jmeno adresare na velka pismena (ulozena velikost pismen dle DOSu). Pri vypnuti filtru obnoven fyzicky ukazatel a banka aktualni polozky. Kod ukonceni a kontrol souctu presunut do pevne RAM kvuli kapacite CFG.

Vsechny tri preklady 0 chyb/varovani. Model stromu overil ruzne delky vcetne prvniho 4507 B, celkovy soucet 193502 B, 100 %, trvaly radek a zluty indikator, smisenou velikost pismen, kolize a chyby. Filter/bulk regrese BSDOS/ESX a komplet DOT A2 prosly. Proti A2.10 +276 B pevneho kodu u vsech; RAM6 +9 B ESXDOS, +3 B BSDOS/Next, CFG 5189/4180/4998 B. Nove SARA_ESX_LOADER.tap (34402 B), SARA_BSDOS_LOADER.tap (35411 B), build/saraha31.dot = build/sarah (49152 B, SHA256 07D6C79B430CEC68A39A0D40BDBAA5254496081ABAF640929B915FF3D6864F68), cas 21:42:31. Dalsi krok: prakticky test A2.11 v LMN (zluty ctverec, celkovy jmenovatel, prubeh mezi soubory, velikost pismen, zruseni filtru), potom BSDOS a Next. Bez commitu/pushe.

## 22. 12. 2026: Pristi uprava filtru - zachovani kurzoru

Milan chce pri vypnuti filtru zustat na stejne FTP polozce, na ktere aktualne stoji kurzor, i kdyz se jeji poradi po odkryti ostatnich zmeni. Pricina soucasneho chovani: filter_edit_bank vola filter_apply_bank, ktery konci na synteticke polozce ..; filter_key potom vola dir_move1. Navrh pro pristi sestaveni: pred aplikaci ulozit dvojici cur_item_addr/cur_item_addr_page (fyzicka adresa a banka), pri zmene z aktivniho na vypnuty filtr ji obnovit a vykreslit pres dir_move3 a stavajici item_position_bank. Bez noveho FTP LIST, bez seznamu jmen, co nejvice v RAM6. Overit soubor/adresar, masku i typovy filtr a hranice bank. Zatim ponechat aktualni tri A2.10 binarky pro probiha-jici test kopirovani stromu.

## 22. 12. 2026: SARAH 128 2.0 A2.10 - rekurzivni download, tri sestavy

Milan schvalil implementaci vsech tri platforem, prednostne prakticky test ESXDOS v LMN, co nejvice kodu RAM6. Hotovy spolecny pruchod stromem v tree_directory_bank.asm, pevne mosty v tree_directory_io.asm, mistni obsluha v tree_directory_fat.asm a tree_directory_bsdos.asm. V LIST abbr bez oznaceni stisk D na slozce: vytvari nove slozky vcetne prazdnych postupne pri sestupu; jediny LIST buffer, navrat rodice s overenim poradi a presneho jmena. Max hloubka 32, kumulativni zasobnik jmen 2048 B v docasnem CFG workspace, bez VRAM. Ignoruje filtr po dobu kopirovani, pri navratu ho obnovi. Pri obsazenem cilovem jmenu zalozi jinou slozku; BSDOS vybira neexistujici cislo a vytvari prazdny adresar pomoci CREATX, GETSUB/OWSUB, ERASEX pouze noveho docasneho souboru, nazev/rodic pres hlavicku. FAT pri kopirovani souboru pouziva create-noexist; B/BREAK zastavi, pri bezne chybe oba CWD obnoveny, pri fatalni chybe uklid lokalniho souboru/CWD a zneplatneni FTP cache. Zamerne prvni verze D na jedine slozce, blokove oznacene soubory puvodni chovani. Upload stromu zatim neni soucasti.

Preklady BSDOS/ESXDOS/Next DOT 0 chyb/varovani. Test tests/tree_directory.test.cjs ve vsech trech variantach pres skutecny vstup D, bankovany parser a diskove rutiny s modelovanym FTP/DOS: vnorene/prazdne slozky, kolize, CWD/list/file chyby, zmena rodice a preruseni; prosly. Regrese bulk + update BSD/ESX a komplet DOT A2 take prosly. Na emulatoru/HW dosud netestovano. Narust BSDOS +557 B pevneho kodu, +488 B RAM6 (CFG 4183 B); ESX +303 B, +685 B (CFG 5198 B); Next +301 B, +635 B (CFG 5001 B). Zachovano minimum 4097 B. BSDOS diskove rutiny z duvodu prostoru v pevne RAM. Help doplneny. Zmeny pouze lokalni, bez commitu/pushe.

K testu oba aktualni TAPy v koreni SARA_ESX_LOADER.tap (34393 B), SARA_BSDOS_LOADER.tap (35408 B), Next build/saraha30.dot = build/sarah (49152 B, SHA256 2BF8434BEA45B24AFB2AB9D7695C9A4EA5874A9A2152C96ED40FC9EB6FB52324), sestaveno 21:13:16-17. Dalsi krok: LMN ESXDOS nejdriv mala FTP slozka s jednim podadresarem/prazdnou slozkou, D, kontrola obsahu/velikosti, navrat CWD. Druhy pokus se stejnym adresarem musi vytvorit novou kopii; pak B, BSDOS na testovacim disku a Next. Predchozi A2.9 build/saraha29.dot i lokalni eksperimety zachovany; release az po overeni.

## 22. 12. 2026: Overeni mechanismu BSDOS pro kopirovani stromu

Milan potvrdil, ze v praxi opakovane potrebuje stahnout celou adresarovou strukturu, a chce vzdy zkontrolovat prazdny cil nebo vybrat novy volny adresar. Navrh: pro kazdy zdrojovy adresar nove dosud nepouzite cislo na aktualnim BSDOS disku; nepouzit ani existujici prazdny pojmenovany adresar bez vyberu uzivatelem, zadne prepisovani dat. Overeno ve zdroji BS-DOS 308 pro MB03 (https://github.com/z00m128/mb-02plus/blob/master/bsdos308/bsdos308-mb03.a80): SETDIR #14 prepne cislo; KOLKOX #18 vraci DE=0 pro neexistujici adresar; CREATX #26 pri vytvoreni prvniho souboru pouzije radds/radnew a alokuje adresar; GETSUB #16 (BC=0) a OWSUB #1B (HL=0) ctou a prepisuji nultou polozku adresare, vcetne aktualizace XOR jmena. Format nulte polozky ma ofset #05 cislo rodice a #06..#0F desetiznakovy nazev (Busy MB-02 Datasheet, https://www.zxpress.ru/eng/ezines/adventurer/13/detailed-guide-to-working-with-western-disk-systems-mdos-and-mb02-for-zx-spectrum-bios-subroutines). To umoznuje zachovat strukturu bez primeho zapisu sektoru. Pro prazdne adresare zvazit docasny nulovy soubor v nove alokovanem adresari a jeho nasledne odstraneni; nutno overit na testovacim disku. Dalsi krok: kratky izolovany assemblerovy test novy adresar, nazev, rodic, prazdny adresar a navrat puvodniho cisla; az pak integrace rekurzivniho downloadu do Sary. Produkcni kod zatim beze zmen.

## 22. 12. 2026: Cilove adresare v BS-DOS

Milan zvazuje bud plochy download vseho do jedne slozky, nebo zachovani jednoho ciloveho adresare pro kazdy zdrojovy. Preferovany navrh je druha moznost: pro FTP slozku zalozit na aktualnim BSDOS disku vlastni volne cislo adresare, dodrzet desetiznakovy nazev a hierarchii, pokud to diskove sluzby umozni; pri kolizi jmen nebo vycerpani cisel zabranit smichani dat. BS-DOS 308 dokumentuje 256 cislovanych adresaru (0..255), vyhledavani podle jmena a prepinani cisla aktualniho adresare. Existenci potomku potvrzuje autor utility DIRS (https://ci5.speccy.cz/progs/utilita-dirs-pro-bs-dos); presny mechanismus bezpecneho zalozeni proverit v dokumentaci pred kodovanim. Dosavadni funkce D pro soubory zachovat. Zatim dohoda o navrhu, zadna zmena programu.

## 22. 12. 2026: Poradi vyvoje - adresare pred grafickymi rozsirenimi

Milan preferuje dokončit kopirovani celych adresaru jeste v ramci univerzalni 128K Sary, teprve pote HGFX a grafiku Nextu, pozdeji rozvoj s platformni rozsirujici pameti. Pro prvni realizaci navrzena rekurzivni operace FTP -> lokalni disk, znovupouziti existujiciho downloaderu, jedna sada adresarovych bank a maly stav kazde urovne mimo VRAM. BS-DOS 308 ma vlastni cislovane adresare, dokumentovane sluzby GETCST (#12), SETDIR (#14) a SEADX (#1A), vytvareni a vazbu na rodice je treba proverit podle dokumentace formatu a BASIC prikazu. Zdroj https://busy.speccy.cz/tvorba/mb308asm.htm . ESXDOS/Next pouzit diskove systemove API. Vychozi A2.9 je kandidat k vydani, pred zmenami zachovat jeji stav; nejprve potvrdit konkretni rozsah kopirovani a architekturu diskovych rutin. Zadna implementace zatim neprobehla.

## 22. 12. 2026: Rozvaha vydani 2.0 a dalsi graficke verze

Milan predbezne povazuje stavajici 2.0 za schopnou vydani; dalsi rozvoj grafiky chce pro eLeMeNt HGFX 512x384 i pro Next. Navrh: zachovat spolecne jadro, oddelit platformni vykreslovani. Next ma HW Tilemap 80x32 znaku (640x256 px, 5120 B mapy s atributy a font; pamet bank 5/7 vyzaduje respektovat systemove promene) nebo Layer 2 640x256/16 barev (80 KiB ve vlastnich alokovanych bankach). Pro textove GUI je vhodny Tilemap v textovem rezimu; pred implementaci overit bezpecne ulozeni a obnovu obrazu, systemovych grafickych registru pri Q/V/launch a pripadne zvolit Layer 2. Dokumentace https://wiki.specnext.dev/Tilemap a https://wiki.specnext.dev/Layer_2. Kopirovani adresaru zvazit po grafice. Dalsi krok pro 2.0: dokoncit potvrzeni Browser/CFG-save/CS+U na HW, commit/push podle pokynu, rozhodnout vydani. Aktualni binarky nemenime.

## 22. 12. 2026: Pametova rozvaha - kopirovani adresaru a budouci HGFX

Milan zvazuje rekurzivni download adresaru a chce ponechat rezervu na HGFX 512x384. Z aktualnich symbolu A2.9 a binarne shodnych BSDOS/ESXDOS: volno pevneho kodu pred #BFE0 je 5714 B BSDOS a 5608 B ESXDOS, Next DOT pred #BCC0 (historie a zasobnik) 4408 B. RAM6 vyuzito 10145/8933/9180 B, fyzicky volno 6239/7451/7204 B, realna kapacita CFG 4671/5883/5636 B. Pri zachovani soucasneho minima 4097 B pro CFG/update zbyva pro rozsireni kodu RAM6 574/1786/1539 B. Izolovany preklad existujiciho HGFX64x24 (512x192) BSDOS pridal 276 B pevneho kodu a 18 B RAM6, 0 chyb, 1 varovani (bookmarks_bank.asm, zkraceni atributu #FF80); zustava 5438 B pevneho kodu a 556 B RAM6 nad minimem CFG. Nejde o preklad budouciho rezimu 512x384. Produkcni sestaveni beze zmen.

Navrh: opakovane pouzit LIST abbrev, CWD/CDUP, existujici pruchod polozkami a downloader; pri sestupu prepsat jednu sadu adresarovych bank, pro navrat ulozit maly stav kazde urovne a znovu nacist rodice. Pro mistni adresare proverit diskove API jednotlivych platforem; BS-DOS stavajici vrstva pracuje se soubory v aktualnim disku a nema mkdir. Pracovni data mimo VRAM. Rozpocet kodu pred implementaci pouze odhad, nejprve resit kapacitu CFG/update v RAM6, zachovat pevnou rezervu pro HGFX. Dalsi krok: rozhodnuti Milana o poradi funkci a podpore platforem; zadny novy kod kopirovani ani HGFX, nadale ceka test Browser/CFG-save/CS+U A2.9.

## 22. 12. 2026: A2.9 - CFG/HLP pri .sarah potvrzeny na HW

Milan potvrdil, ze po prejmenovani souboru na SARAH.CFG a SARAH.HLP v C:/SYS/sarah vse funguje. Dalsi krok: overit ENTER z Browseru, ulozeni profilu po V-local a CS+U, pote commit/push na pokyn.

## 22. 12. 2026: A2.9 - nazvy konfigurace a helpu na karte

Milan hlasi, ze pri spusteni .sarah nelze nacist CFG ani HLP. Potvrdil, ze v C:/SYS/sarah ma soubory SARA.CFG a SARA.HLP, zatimco A2.9 podle domluvene struktury hleda SARAH.CFG a SARAH.HLP. Velikost pismen na FAT karte neni rozhodujici, chybi pismeno H v nazvu. Dalsi krok: prejmenovat oba vlastni soubory, znovu spustit A2.9 a overit G/K a zachovani pracovniho adresare. Zatim bez dalsi zmeny binarky, vysledek HW testu ceka.

## 21. 12. 2026: SARAH 128 2.0 RC A2.9 - centralni instalace Next DOT

Milan urcil C:/DOT/sarah (bez pripony), C:/SYS/SARAH/SARAH.CFG a C:/SYS/SARAH/SARAH.HLP. Obe spusteni (.sarah z NextBASICu i ENTER na kopii s priponou .DOT v Browseru) pouzivaji stejne absolutni cesty. Aktualni mistni disk/adresar zustava pro download/upload, V-local jej muze zmenit. CFG transakce uklada TMP a BAK do stejne systemove slozky. Pri prechodu ze starsi verze zkopirovat vlastni SARA.CFG a SARA.HLP pod novymi nazvy; pri dalsich aktualizacich vymenit pouze program. Format CFG/HLP zachovan.

Zmeny pouze pro Next DOT, assembler, -9 B pod #C000, +58 B banka 6 (celkem 9180 B, kapacita CFG 5636 B). Sestaveno bez chyb/varovani, samostatne sestaveni binarne shodne. Model overil absolutni cesty CFG a HLP, zachovani pracovniho disku, ulozeni CFG a rollback pri chybe, vyber .DOT z tretiho radku manifestu a zachovani profilu pri CS+U, vsechny dosavadni DOT testy prosly. CS+U stahuje nove pojmenovanou kopii do aktualniho pracovního adresare, CFG se neprepisuje. BSDOS, ESXDOS i puvodni standardni NEX bajtove shodne s predchozimi sestavami. Instalacni pokyny aktualizovany v NEXT.md, SARAH_DOT_A1.md a update-server/README.txt.

K testu build/saraha29.dot, shodny build/sarah i build/SARA20NX.DOT (49152 B, SHA256 D87D6E5FD306590EDD2A9BB4B097DAAF39C9BB0B3C6FF48428822C9E12D56771). Dalsi krok: na realnem Nextu vytvorit systemovou slozku, zkopirovat vlastni CFG/HLP, spustit z jineho adresare obema zpusoby, overit G/K, V a ulozeni profilu po zmene mistniho adresare, download/upload do vybrane slozky, CS+U s platnou novejsi .DOT verzi na serveru. Po potvrzeni commit/push na pokyn. Lokalni NEX experimenty i sara.cfg zachovany; server beze zmeny.

## 20. 12. 2026: SARAH 128 2.0 RC A2.8 pushnut

Commit fcb1885f8732bb0297d889f9a05c01130951033a s datem potvrzenym na HW a aktualnimi tremi binarkami je na origin/next-dot, oba ref shodne. Dalsi krok: posledni CS+U test a release 2.0. Instalacni pokyny a FW v NEXT.md; stare lokalni NEX experimenty a sara.cfg zachovany.

## 20. 12. 2026: SARAH 128 2.0 RC A2.8 - datum potvrzeno

Milan spustil aktualni saraha28.dot a potvrdil datum 12/21-12/26 v nadpisu. Schvaleno commitnout a pushnout stejnou upravu pro BSDOS, ESXDOS i Next DOT; vsechny tri binarky aktualni, oddelene sestaveni a model prosly. SHA256 Next 005FA638BCFDC5DF9311385BFFBA5F807C8BC314E8698394761C44AB4F1A5669. Dalsi krok: release 2.0 po pripadnem poslednim CS+U testu, lokalni NEX experimenty a sara.cfg zachovat.

## 20. 12. 2026: Pricina chybejiciho data - predchozi A2.7

Milan potvrdil, ze spustil saraha27.dot. Datum je az v aktualni saraha28.dot, bajtove shodne build/SARA20NX.DOT a build/sarah. Vsechny tri lokalni aktualni binarky jej obsahuji. Dalsi krok: vyzkouset 28/SARA20NX, nikoliv starsi 27. Bez zmeny kodu.

## 20. 12. 2026: Datum neni videt pri HW testu - provereny binarky

Milan hlasi, ze datum v nadpisu porad neni. Byte kontrola aktualnich build/sarah, build/saraha28.dot, SARA_BSDOS_LOADER.tap, SARA_ESX_LOADER.tap obsahuje presne SARAH 128 2.0, ZX FTP client, Hood, 12/21-12/26, + platforma; saraha27.dot oproti tomu datum nema. Adresa title #8D01, wifi_type az #8D32, title_len 53 a centrovani 5. Zatim neni dolozeno, kterou binarku na karte Milan spustil. Pripravena identicka kopie build/SARA20NX.DOT (005FA638BCFDC5DF9311385BFFBA5F807C8BC314E8698394761C44AB4F1A5669) pro snadnou identifikaci. Dalsi krok: rozlisit skutecne spustenou verzi a presny viditelny nadpis; pro .sarah vymenit C:/DOT/sarah. Zatim zadna dalsi zmena kodu/commitu/pushe.

## 20. 12. 2026: SARAH 128 2.0 - datum v nadpisu A2.8

Milan chce zachovat kratke datum od zacatku vyvoje do soucasnosti. Vsechny tri buildy maji vystredeny nadpis SARAH 128 2.0, ZX FTP client, Hood, 12/21-12/26, + platforma (53 znaku, sloupec 5), identicky podtrzeni. V koreni projektu aktualni SARA_BSDOS_LOADER.tap a SARA_ESX_LOADER.tap, Next build/saraha28.dot (shodna build/sarah, 49152 B, 21:09:51, SHA256 005FA638BCFDC5DF9311385BFFBA5F807C8BC314E8698394761C44AB4F1A5669). +13 B text, preklad 0 chyb/varovani, model DOT vcetne nadpisu prosel. Predchozi A2.7 pushnut a6db29c, A2.8 zatim lokalne. Dalsi krok: vizualni kontrola a CS+U, pripadne commit/push a release.

## 20. 12. 2026: SARAH 128 2.0 RC A2.7 pushnut, Milan odchazi

Commit a6db29cf1397546a519cd93443581ee0bd76374d s poslednimi opravami a centovanym nadpisem 2.0 je uspesne na origin/next-dot. HEAD a remote ref shodne. Otestovany build/sarah (saraha27.dot), SARA_BSDOS_LOADER.tap, SARA_ESX_LOADER.tap jsou v commitu; aktualizacni server zatim beze zmeny. Nove centrovani a CS+U prosly modelem, cekaji na posledni HW overeni. Dalsi krok po navratu: test CS+U se skutecnym .DOT, opticka kontrola nadpisu, pripadne vydat release 2.0. Instalace C:/DOT/sarah, C:/SARAH/SARA.CFG a SARA.HLP, FW 3.0.6 kompatibilni. Lokalni NEX experimenty a sara.cfg zachovany.

## 20. 12. 2026: SARAH 128 2.0 - RC A2.7 k vydani

Milan potvrdil opravu SCR v A2.6 na realnem Nextu, schvalil commit/push a pozadal pred odchodem sjednotit nadpis na verzi 2.0 a vycentrovat. Nadpis SARAH 128 2.0, ZX FTP client, Hood, + platforma ma 40 znaku a zacina na sloupci 12, podtrzeni stejne. Sestaveny SARA_BSDOS_LOADER.tap, SARA_ESX_LOADER.tap, build/sarah (saraha27.dot, 49152 B, 20:22:05, SHA256 9AAA62AE5747CD662972C4E0BD3CB60503154E8AB5A14E01103570E0056994D6). Vsechny preklady 0 chyb/varovani; oddelene sestaveni shodne; model overil nadpis, 312 SCR kontrol pro kazdou platformu a vsechny DOT testy. Do tohoto commitu zahrnout zmeny od dfc4fca: V Browser, CS+U .DOT, SCR, nadpis 2.0, dokumentace instalace a FW 3.0.6, tri binarky. Stare NEX experimenty a sara.cfg ponechat lokalne. Dalsi krok: vyzkouset vzhled nadpisu, CS+U s realnym DOT na update serveru (server dosud nemenime), pote release.

## 20. 12. 2026: SCR - oprava poskozeni dvou radku a atributu

Milan hlasi SCR se dvema poskozenymi radky v horni tretine. Pricinu tvori print_ftp_message: i pri vypnutem tisku provede posun dvou radku #4080/#40A0 v obrazove RAM pri prijeti FTP226. Oprava ve spolecnem sarah_ftp_client.asm: kontrola bitu 4 pred posunem, vypnuti tisku pred prvnim payloadem, zhasnuti Wi-Fi pred prijmem a passive_receive_off_silent po obrazku bez prepisu posledniho atributu. +8 B pevneho kodu, bez zmeny RAM6. Test tests/screen_download.test.js nyni provadi skutecny print_ftp_message a kontroluje vsechny bajty SCR pred navratem; stary build test neprosel. 312 kontrol pro BSDOS, ESXDOS i Next DOT, komplet DOT A2 model vcetne update/V/launch prosel. Vsechny tri buildy assembler 0 chyb/varovani. Sestavena SARA_BSDOS_LOADER.tap, SARA_ESX_LOADER.tap a build/saraha26.dot (shodna build/sarah, 49152 B, 20:12:44, SHA256 EA9A6DCF6AAC9DCA2681A9A41267F0FBB461C073D86C902A18FB8FBA7596E87F). Dalsi krok: vyzkouset stejny poskozeny SCR na HW v A2.6, idealne 6912 B a 6144 B a navrat k adresari. Potom test CS+U. Bez commitu/pushe.

## 20. 12. 2026: Instalacni pokyny a overeni CS+U pro Next DOT

Milan schvalil doporucene usporadani C:/DOT/sarah (bez pripony), C:/SARAH/SARA.CFG, C:/SARAH/SARA.HLP; v NextBASICu z aktualniho C:/SARAH spustit .sarah. V Browseru mohou byt vsechny tri vedle sebe jako sarah.dot, CFG/HLP jsou relativni k CWD a V-local CWD meni. Doplneny instalacni pokyny CZ/EN v NEXT.md. CS+U A2.5 vybere treti radek a akceptuje .DOT/.dot, soubor neprepisuje bezici aplikaci, stahuje do mistniho CWD. Lokalne upraven vzor VERSION.TXT na SARA20NX.DOT a update-server/README. Oddelene sestaveni aktualniho DOT je shodne s build/saraha25.dot, SHA256 450029052C1DAC5A825D0820874BE0F33EB0991B94EFD96EF69366D398A3DA2A. Model A1/A2, manifest a standardni Next test (108 kontrol) prosly; binarky BSDOS, ESXDOS i standardni NEX shodne s vychozim 0730049. Preklad 0 chyb/varovani. Na serveru se nic nemenilo. Dalsi krok: test CS+U s platnym novejsim cislem v VERSION.TXT a existujicim .DOT na sarah.speccy.cz/~update/, pote commit/push na pokyn a release.

## 20. 12. 2026: SARAH DOT A2.5 - aktualizace pro priponu DOT

Milan potvrdil Help, CFG a zalozky na HW (A2.4). Pred release nalezena chyba migrace: CS+U v Next DOT stale pozadoval .NEX. Opraven podmineny validacni kod v RAM6 pro .DOT (0 B narust), ostatni varianty zachovavaji stavajici .TAP/.NEX. Lokalni update-server/VERSION.TXT a README aktualizovany na tretim radku SARA20NX.DOT; server se nemenil. build/saraha25.dot (shodna build/sarah, 49152 B, 20:06:37, SHA256 450029052C1DAC5A825D0820874BE0F33EB0991B94EFD96EF69366D398A3DA2A), 0 chyb/varovani, model A2 i validace .DOT/.dot, odmitnuti .NEX/.TAP, zachovani jmena prosly. Dotaz Milana na instalaci: C:/DOT/sarah se spousti .sarah odkudkoli, CFG/HLP se stale berou relativne z CWD jako v BSD/ESX; po V-local se CWD meni i pro nasledny CFG/HLP. V dokumentaci uveden aktualni stav. Dalsi krok: dohodnout pripadny centralni adresar CFG/HLP, serverovy test CS+U, pote release. Bez commitu/pushe.

## 20. 12. 2026: SARAH DOT A2.4 - V a upload potvrzeny na HW

Milan potvrdil, ze V-local v saraha24.dot funguje a upload je take OK. Oprava Browseru tedy overena na realnem Nextu, predchozi A2.3 zachovani FTP a A2.2 spousteni TAP/SNA/Z80/NEX take potvrzene. Aktualizovana dokumentace RC A2.4 (SHA256 build/sarah 226AAF96E3EC262C95D6DD1DF32E30F004C85FB4B9186C7C8D8CF297671829D0), firmware 3.0.6 a poznamka k pasivnimu prijmu CZ/EN. Dalsi krok: zkusit CFG, zalozky a update, pote release; commit/push pouze na pokyn. Lokalni NEX experimenty a sara.cfg zachovat.

## 20. 12. 2026: Next DOT V - parametry Browseru mimo VRAM

Milan: V otevre Browser, ale bez souboru, uprostred zustane obraz Sary, horni dva a spodni tri radky jsou približne OK. Nalezena pravdepodobna pricina: filetypes a help byly ve VRAM #4000, kterou Browser prepisuje; pouzivan rezidentni DOT stack a DI. build/saraha24.dot (49152 B, 19:54:37, SHA256 226AAF96E3EC262C95D6DD1DF32E30F004C85FB4B9186C7C8D8CF297671829D0): obnovi originalni mapu a skutecny entry stack, BC_SPACES alokuje 53 B ve workspace BASICu (hlidany rozsah), parametry mimo VRAM, dokumentovany ROM CLS, IM1/EI a M_P3DOS IDE_BROWSER. Po navratu DI, RECLAIM_2 pouze pomocneho prostoru, obnoveni mapy a zasobniku aplikace, zachovani AF; V refresuje drive a obnovuje obraz/border, zobrazi syrovy +3DOS error pri selhani. Model overil uspesny/navrat chybou i nedostatek workspace, presnou tabulku po CLS, uvolneni parametru, obnoveni stranek, V UI a predchozi KeepWifi/launch testy. Preklad 0 chyb/varovani. Banka6 beze zmeny, rezident +78 B. Milan rovnez uvedl overeny FW 3.0.6 (oznaceni modulu), doplneno do NEXT.md CZ/EN; nizsi kompatibilni verze mohou fungovat. Dalsi krok: zkusit V v saraha24.dot, zvolit slozku SPACE, overit lokalni cestu downloadem a Q. Bez commitu/pushe.

## 20. 12. 2026: Firmware ESP8266 jako podminka release pro Next

Milan chce pred vydanim upozornit uzivatele na kompatibilni AT FW. Do NEXT.md a SARAH_DOT_A1.md doplnena viditelna poznamka i anglicka verze: AT+CIPRECVMODE, AT+CIPRECVLEN?, AT+CIPRECVDATA a format +CIPRECVDATA,<delka>:<data>. Espressif dolozil zavedeni v Non-OS AT 1.7.0.0, novejsi ESP-AT 2.1 dokumentuje jiny format; samotne cislo verze nezarucuje kompatibilitu. Kod jiz ma pri explicitnim ERROR na CIPRECVMODE chybu 53 a Upgrade WiFi FW. Vyžadan presny AT+GMR/Firmware: AT z testovaneho Nextu pro doplneni konkretni funkcni verze pred release. Bez zmeny binarky, bez commitu/pushe.

## 20. 12. 2026: SARAH DOT A2.3 pushnut

Commit dfc4fcac1745848e7d1760f35a44d6f804c83d11 s ověřenou opravou KeepWifi byl uspesne pushnut na origin/next-dot; HEAD a vzdaleny ref shodne. build/sarah je aktualni release kandidat, lokalni NEX experimenty a sara.cfg zachovany. Dalsi krok: finalni release testy, pripadne vydani.

## 20. 12. 2026: SARAH DOT A2.3 - KeepWifi potvrzeno na HW

Milan potvrdil, ze oprava v build/saraha23.dot funguje. Tento commit aktualizuje build/sarah na SHA256 95D2B582B289C6F88178DAE325D35E25A9C08E1779268EF78632AD36CDAC8F4B, pridava podminene zachovani relace pri Q i spusteni hry a modelovy test obou stavu KeepWifi. Oddelene sestaveni z vybranych zdroju je binarne shodne a preklad i model prosly. BSDOS/ESXDOS jiz KeepWifi respektovaly, tyto buildy se nemeni. Schvaleno commitnout a pushnout do origin/next-dot. Dalsi krok: finalni release test V/upload/CFG. Lokalni NEX experimenty a sara.cfg mimo commit.

## 20. 12. 2026: Next DOT - zachovani FTP relace podle KeepWifi

Milan upozornil, ze po kazdem opusteni Sary se musi znovu prihlasit. Pricina: next_close_ftp posilal QUIT a AT+CIPCLOSE=5 pri Q i startu hry bez ohledu na KeepWifi; lokalni CFG ma KeepWifi=1. Oprava: bit 3 flag1 preskoci celou uzaviraci sitovou rutinu pri KeepWifi=1, KeepWifi=0 zachovava puvodni ukonceni relace. OS cleanup, handly a strankovani se provadeji vzdy. Pri novem startu existujici get_status_ftp CIPSTATUS/NOOP zjisti, zda relace stale zije; pokud ji server mezitim uzavrel, normalni autoconnect. +6 B pod C000, ostatni platformy beze zmeny. build/saraha23.dot (49152 B, 10:07:13, SHA256 95D2B582B289C6F88178DAE325D35E25A9C08E1779268EF78632AD36CDAC8F4B), assembler 0 chyb/varovani; model tests/next_dot_a1.cjs --a2 overil Q i launch pro KeepWifi=0/1 a pripojeny/nepripojeny stav, predchozi testy prosly. Dalsi krok: na Nextu s KeepWifi=1 spustit ../saraha23.dot, Q a ihned znovu ./... podle instalace, sledovat CIPSTATUS/NOOP a zda se neodesila USER/PASS; pak stejne po hre, pokud server spojeni mezitim neuzavrel. Bez commitu/pushe, release 414ada9 zachovan.

## 20. 12. 2026: Release kandidat A2.2 pushnut

Push na vyslovny pokyn Milana probehl uspesne na origin/next-dot. HEAD a remote-tracking ref shodne: 414ada9f0142cef3919777eaab361aa935272456. GitHub: https://github.com/milan-stava/Sarah_128/tree/next-dot . Otestovany build/sarah je soucasti commitu; ostatni platformy beze zmeny, lokalni CFG a experimenty NEX nebyly odeslany. Dalsi krok: finalni HW test Q/V/upload/CFG, pripadne vydani release. Tento checkpoint je lokalni zapis po pushi.

## 20. 12. 2026: Release kandidat A2.2 ulozen v tomto commitu

Commit na vetvi next-dot obsahuje pouze overeny DOT build, zdroje, referencni probe/testy a dokumentaci. Samostatne sestaveni z presne vybranych zdroju oproti 0730049 reprodukuje SHA256 31D8CF6BC04D372EC287C52DB09240F9FEB4F487064AEC1F78926CC64C73ECCD; druhy preklad 0 chyb/varovani. DOTTEST24 je bajtove shodny s originalem, modely A1/A2 a DOTTEST25-27 prosly. TAP prodleva overena take v nativnim Browseru, bez zmeny RC. Puvodni experimentalni NEX soubory a uzivatelsky sara.cfg zustavaji lokalni. Dalsi krok: push next-dot pouze na vyslovny pokyn, finalni HW test Q/V/upload/CFG.

## 20. 12. 2026: Release kandidat, priprava commitu vetve next-dot

Milan potvrdil, ze 4s prodleva pred TAP je i pri nahrani stejne hry z nativniho Browseru NextZXOS. Vznika po zmizeni Sary; kod nemenime. Schvaleno ulozit kandidata jako commit s popisem zmen od 0730049. Dodavany build/sarah je binarne shodny s HW overenym build/saraha22.dot. Do commitu patri DOT zdroje, podminene zmeny sdileneho jadra, reference/testy, dokumentace a canonical build/sarah; stare experimentalni NEX zmeny, sara.cfg a lokalni vysledky zustavaji mimo commit. Dalsi krok: overit reprodukovatelne sestaveni a commit; push pouze pokud Milan vyzada.

## 20. 12. 2026: SARAH DOT A2.2 - vsechny ctyri formaty na HW funkcni

Milan potvrdil build/saraha22.dot na realnem Nextu: TAP se spusti (pred startem cca 4 s), SNA/Z80 snapshoty i NEX funguji. Jedna binarka SARAH DOT je uspesna; mechanismus RST #20 overen take v cele aplikaci. Pri startu se ukoncuje FTP (QUIT a AT+CIPCLOSE=5), u TAP navic vytvari/nacita maly autostart BASIC. Pricinu 4 s z HW zatim neurcujeme, neni treba zasahovat do funkcniho loaderu. Diskutovano, ze dalsi spousteni stazenych DOT souboru lze pozdeji doplnit pres nativni M_EXECCMD po RST #20; nyni odlozit. Dalsi krok: zachovat A2.2, overit Q/Browser po poslednich zmenach, pripadne opakovany TAP a zda pomocny BAS zmizel. Commit/push pouze na pokyn Milana.

## 20. 12. 2026: SARAH DOT A2.2 - integrace overeneho RST #20

Milan potvrdil DOTTEST27 T (Amaurote), S i Z pres BASIC na HW. D (prime M_TAPEIN/M_AUTOLOAD) skoncil Nonsense in BASIC 2:9, muze byt 48K rezim; D se nepouziva. DOTTEST26 predtim potvrdil S i N, tedy native IDE_SNAPLOAD po opusteni DOT. Nova build/saraha22.dot (shodna build/sarah, 49152 B, 09:40:34, SHA256 31D8CF6BC04D372EC287C52DB09240F9FEB4F487064AEC1F78926CC64C73ECCD) pouziva v next_dot_launch.asm po FTP cleanupu, obnoveni mapy a uvolneni vsech bank uzavreni vlastniho DOT handle, skutečný ERR_SP, BC_SPACES a RST #20. TAP: relativni skutecne jmeno, generovany +3DOS BASIC s autostartem, vyhradne vytvoreny SARA00.BAS az SARA99.BAS dle kolizi, pridan dokumentovany ERASE radek 5 pro samo odstraneni pomocnika (tento krok jeste neoveren HW); pak puvodni radky 10/20 dot tapein/SPECTRUM LOAD. SNA/Z80: primy IDE_SNAPLOAD s FF terminatorem a raw +3DOS chybovym kodem. NEX: nativni nexload pres M_EXECCMD mimo DOT podle .run, HW jeste neoveren. Odstranena podminka prazdneho BASICu dle Milana. Q zachovava puvodni DOT RET. Resident DOT vcetne stacku 3196 B (proti A2.1 -1050 B); banka6 9122 B (-39 B), pevna aplikacni cast beze zmeny. Model A1 i A2 prosel vcetne obnovy mapy, uvolneni stranek, explicitniho close, RST20 pred spustenim, kolizi a chyb. A1 d5 SHA256 binarne shodne s HW overenym d5; izolovane sestavene BSDOS/ESXDOS/standardni NEX binarne shodne s HEAD. Preklad 0 chyb/varovani. Dalsi krok: Milan vlozi build/saraha22.dot na kartu, spusti ../saraha22.dot, ENTER na AMAUR128.TAP, SNA, Z80 a NEX, pote Q pri samostatnem startu. Pri chybe TAP zapsat presne hlaseni/line a zda zmizel SARA00.BAS. Bez commitu/pushe.

## 19. 12. 2026: DOTTEST26 S i N uspesne na HW; TAP self-contained DOTTEST27

Milan potvrdil oba S i N v DOTTEST26 na skutečnem Nextu, tedy i primy IDE_SNAPLOAD po RST #20 bez pomocneho BAS. T: File not found, BASIC zadny spousteci radek, následne potvrzeno, ze DT25T.BAS v aktualni slozce chybi. Neni to dosud dokaz selhani TAP mechanismu. Sestaven DOTTEST27.asm -> dottest27.dot (934 B, SHA256 589F481A1A21EDE20F275451DAEDB6A7223030181F6619707F5BA70E9BD3B109), T sam vytvori DT27T.BAS a po korektnim RST #20 vola M_AUTOLOAD mimo DOT, D zkusi prime M_TAPEIN/M_AUTOLOAD mimo DOT bez BAS. S/Z/B jsou dostupne stejnou cestou. Podminky ve zdroji DOTTEST25 zachovavaji originalni binarni SHA256. Model tests/dottest25.cjs --27 overil vytvoreni hlavicky, relokaci, exit pred loaderem, chyby i primy TAP; 0 chyb/varovani assembleru. Dalsi krok: vlozit dottest27.dot k AMAUR128.TAP, spustit ../dottest27.dot, nejdriv T a pote D. Jde o nezavisly test; Sara zatim beze zmen. Bez commitu/pushe.

## 19. 12. 2026: DOTTEST25 autostart funguje, chyba pri prevzeti stroje; DOTTEST26

Milan: T M_AUTOLOAD -> Bad file number 20:1; rucni RUN ihned po chybe stejnou TAP spusti. S Bad file number, ale spusteni stejneho DT25S.BAS primo z Browseru korektne spusti snapshot. Z (chybejici soubor) File not found. B prefix M_AUTOLOAD, zbytek nezachycen. Je potvrzeno, ze autostart BASIC programu funguje (T l.20), jeho obsah i herni soubory jsou funkcni, chyba se vyskytuje jen pri automatickem prechodu z DOT kontextu. V lokalnim oficialnim zdroji build/run-load.asm nalezen postup uzavreni vlastniho DOT handle, SP=(ERR_SP), BC_SPACES, kopie stubu, RST #20 s HL=start; provedeno v izolovanem DOTTEST26.asm, dottest26.dot (408 B, SHA256 49C53F6C99CD19F60F19D7097C64BD00B53B5845292A06CA57F20F07F502FA8C), bez uprav Sary. T/S/Z/B nactou jiz vytvorene DT25*.BAS, ale M_AUTOLOAD volaji mimo DOT; N vola IDE_SNAPLOAD mimo DOT. Chyby +3 API syrovym kodem. Model tests/dottest26.cjs overil relokaci, parametry, poradi exit/loader a chybove cesty; SjASMPlus 0 chyb/varovani. Dalsi krok: vlozit dottest26.dot do stejneho adresare jako DT25T.BAS/DT25S.BAS a hry; ../dottest26.dot, T a S, pokud S nepujde zkusit N. Bez commitu/pushe.

## 19. 12. 2026: Prvni HW test DOTTEST25

Milan: S -> Bad file number, T -> OPEN error 12 (hex #12 = 18, esx_eexist, DT25T.BAS uz existuje), Z -> File not found (GIHERO.Z80 ve slozce neni). Z nasvedcuje autostartu, zatim neni dolozen. Vyžadan vysledek B (PRINT) a LIST po chybe S. Dalsi krok: rozlisit chybu M_AUTOLOAD od chyby prikazu SPECTRUM. Pro opakovani T nejdrive smazat jen DT25T.BAS vytvoreny testem. Sara zatim beze zmen.

## 19. 12. 2026: DOTTEST25 - dokumentovany diskovy M_AUTOLOAD

Milan na realnem Nextu potvrdil, ze i original dottest24 skonci OK 0:1; relativni jmeno bez C:/ spusti hru az po rucnim RUN. Problem neni specificky pro obnovu kontextu Sary, referencni NEWPPC/NSPPC neprovadi autostart na tomto OS. Na zadost Milana sestaven samostatny DOTTEST25.asm -> dottest25.dot (789 B, SHA256 85D21F087038CE810D1589E5365FC9B73039DD87D35FADF047559A133EB37194), bez uprav Sary. Relativni cesty v aktualnim adresari. B = PRINT DOT25 AUTOSTART OK, T/S/Z stejne hry jako dottest24. F_OPEN #06 create-new, standardni +3DOS BASIC hlavicka 128 B s autostartem radku 10, F_WRITE, kontrola delky, F_CLOSE, M_AUTOLOAD #90 s HL jmeno a A=*. Vytvari DT25B/T/S/Z.BAS, existujici soubor neprepise, zamerne ponechava pro diagnostiku. Model tests/dottest25.cjs overil 4 hlavicky, obsah, checksum, poradi API a chyby; SjASMPlus 0 chyb/varovani. Dalsi krok: zkopirovat dottest25.dot do adresare s hrami, spustit ../dottest25.dot, B a pote T/S/Z (bez RUN); pokud opakovane, smazat jen prislusny testovaci BAS. Po vysledku rozhodnout o integraci. Bez commitu/pushe.

## 19. 12. 2026: A2.1 automaticky start stale nefunguje na HW

Milan potvrdil, ze A2.1 se chova stejne jako A2: vytvoreny BASIC lze spustit rucne, automaticky start chybi. Upresnil, ze Sara je samostatna aplikace, pri ENTER na hru neni potreba zachovavat predchozi BASIC program; Q ma dal pouzivat skutecny navratovy kontext. Dohodnuto zjednoduseni ochrany pri startu hry. Vyžadan referencni test originalu dottest24 na stejnem realnem Nextu po NEW; dosud byl autostart reference overen pouze v CSpectu. Podle vysledku odlisit chovani interpretu od chyby obnovy kontextu Sary. Lokalni API popisuje M_AUTOLOAD (#90) pro soubor BASIC na disku s autostartem, pokud referencni NEWPPC nefunguje. Zatim bez nove binarky, commitu/pushe.

## 19. 12. 2026: A2 predava spravny BASIC, RUN rucne spusti TAP/SNA

Milan potvrdil na HW z Browseru i NextBASICu, ze A2 ulozi spravny BASIC program a po rucnim RUN se TAP i SNA spusti, automaticky start zatim chybi. Rozdil oproti DOTTEST24: predtim instalace pred obnovou ulozenych registru. build/saraha21.dot 20:57:16 SHA256 60A0625B4CCBC7336725F2ADEE0764AFF643719D36FDB3557A09E66248A3B515 nyní nejdrive kompletne obnovi kontext, pak tail JP dot_install_program s presnym skutecnym vstupnim SP, konec HL=10, NEWPPC, NSPPC, XOR A, RET jako DOTTEST24. Model overil vstupni stack i sablony; preklad 0 chyb/varovani. Dalsi krok: z prazdneho NextBASICu ../saraha21.dot a ENTER na stejnou TAP/SNA bez RUN. Pokud stale selze, overit original dottest24 na stejnem realnem Nextu, protoze jeho autostart byl potvrzen jen v CSpectu. Bez commitu.

## 19. 12. 2026: SARAH DOT A2 sestavena se spoustenim TAP/SNA/Z80/NEX

- Milan na skutecnem Nextu potvrdil start d5, navrat Q z Browseru i NextBASICu a download, schvalil prechod k TAP a snapshotum a upozornil na NEX. A1 V/upload dalsi HW testy zatim nepotvrzeny. Funkcni d5 (E745C33C9DB5BB476B2EBD12E458E10CAC97AC54CAC5A134AA7E7E1E341F04AF) zachovana.
- build/saraha2.dot (shodne build/sarah, 49152 B), 20:44:39 SHA256 BB60E8638881666CB4F7106AE6A78FF3FD91CE4837961D118CA5C484A1BA0345. Preklad --zxnext -Ddot_a2 --sym=build/dot-a2.sym --lst=build/dot-a2.lst assembly_next_dot.asm, 0 chyb/varovani (build/dot-a2-build.log). Jen jeden soubor pro beh.
- next_dot_launch.asm v rezidentnim DOT: ENTER po uspesnem downloadu overi PROG=VARS, skutecny drive/CWD (F_GETCWD), exp_name a existenci F_STAT. TAP: tokenizovane 10 .tapein s absolutni cestou a 20 SPECTRUM LOAD. SNAP: 10 SPECTRUM s absolutni cestou. NEX: .nexload s aktualnim lokalnim jmenem bez uvozovek, limit 127 a kontrola default drive. Cesty max255 ASCII, zakazane ridici znaky, uvozovky/wildcards, neplatna cesta. Pri neprázdnem BASICu nebo chybe ulozeni nachysta hlasku v GUI a odmitne automaticky start. Po uspechu se dot_finish_launch dostane k osvedcenemu DOTTEST24 MAKE_ROOM az po FTP cleanup, uzavreni handlu, obnoveni mapy a uvolneni vsech vlastnich stranek, na skutecnem ulozenem BASIC SP. Znovu overuje prazdny program. NEX legacy M_EXECCMD ani M_AUTOLOAD/IDE_SNAPLOAD z NEX nepouziva.
- Oproti prvni A1 pevna cast +10 B (19302 B, rezerva 4442 B), banka6 9161 B, rezidentni DOT vcetne bufferu/stacku 4246 B. Sestava bez -Ddot_a2 ponechava A1. Model tests/next_dot_a1.cjs --a2 prosel vcetne sablon 4 formatu, kolizi a mezer, neplatnych/ dlouhych cest, chybejiciho souboru, neprázdneho BASICu, obnovene mapy pred MAKE_ROOM a simulovane chyby nedostatku pameti. Model A1 take prosel. Vsechny tri standardni buildy znovu binarne shodne s HEAD.
- Dalsi krok: Milan vlozi build/saraha2.dot do C:/TESTWIFI, z prazdneho NextBASICu ../saraha2.dot (nebo z Browseru). Prvni ENTER na PAGECHK.TAP, pak AMAUR128.TAP, wolf2004level2-KM.sna, GIHERO.Z80 a NEX. Zapsat presne projevy/chyby, HW jeste nepotvrzeno. Pri testu neprázdneho BASICu ma automaticky start odmitnout a soubor ponechat ulozeny. Q normalne. Zadne commit/push.

## 19. 12. 2026: Q z NextBASICu potvrzen na HW

Milan ma build/sarahd5 na karte jako C:/TESTWIFI/sarahd5.dot, nikoliv C:/DOT/sarahd5. Browser start a navrat Q potvrzen; v NextBASICu z aktualniho TESTWIFI funguje ../sarahd5.dot a Q vraci do NextBASICu. M_GETHANDLE pada v CSpectu, na HW spusteni z prejmenovane cesty doklada funkcni nacteni payloadu; explicitni fallback cesta zde neodpovida instalaci. Dalsi krok: opakovany start/Q a zachovani testovaciho BASIC programu/promenne; potom G/K/V a FTP. Zda cekani na klavesu je v BASICu neupresneno. Bez zmeny binarky, commit/push ani A2.

## 19. 12. 2026: Q z DOT na HW vraci do Browseru

Milan spustil d5 z Browseru a Q po dalsim stisku klavesy vraci do Browseru. Normalni Q cesta next_exit -> dot_finish -> dot_return neobsahuje akey. Pravdepodobne systemove pozastaveni po DOT akci Browseru; overit z NextBASICu primo .sarahd5 (pripadne .sarahd5.dot dle skutecneho jmena v C:/DOT). Zjistit zda ceka i zde a pripadny text promptu. Mistni browser.cfg DOT:../|; dokumentovano : navrat do menu, < Browser, ; BASIC. Zatim bez zmeny programu nebo systemove konfigurace.

## 19. 12. 2026: SARAH DOT d5 se na skutecnem Nextu spustila

Milan potvrdil uspesny start .sarahd5 na HW; stejna binarka v CSpectu padala 6/05. Konkretni cesta M_GETHANDLE/fallback na HW neni znama. Dalsi postup: Q do NextBASICu, 3 opakovane starty/Q, zachovani radku testovaciho BASICu a promenne LET a=12345, G/K, V+SPACE, FTP login/LIST, download a upload malych souboru, Q pri aktivni relaci. A2 zustava odlozena. Zadna zmena binarky, commit ani push.

## 19. 12. 2026: Prace prerusena do testu doma

Milan jde spat. Dalsi krok je test presne build/sarahd5 (49152 B, 00:16:50, SHA256 E745C33C9DB5BB476B2EBD12E458E10CAC97AC54CAC5A134AA7E7E1E341F04AF) na skutecnem Nextu, C:/DOT/sarahd5 a .sarahd5. V CSpectu stale stage 6 code 05. Jestli se rozbehne, overit Q, opakovany start, zachovani BASICu a FTP. Pokud chyba, zaznamenat celou hlasku. Browser.cfg v mistni distribuci obsahuje DOT:../|; po dokonceni A1 lze podporit spusteni souboru sarah.dot z Browseru. Zatim netestovat prejmenovane diagnosticke binarky, fallback je vazany na nazev. Zadny commit/push ani dalsi experiment dnes.

## 19. 12. 2026: d5 opakovane 6/05, presun testu na skutecny Next

CSpect lokalne 2.19.6.0 (2024). Ani M_GETHANDLE, ani otevreni explicitni cesty v bezne RAM zatim neuspech. Uzivatel navrhuje test na HW; dalsi krok: stejne build/sarahd5 z 00:16:50 do C:/DOT a .sarahd5 na skutecnem Nextu, porovnat fazi/chybu. Zatim bez dalsi upravy binarky.

## 19. 12. 2026: stage 6 code 05

Explicitni F_OPEN na d4 vraci soubor nenalezen. d5 predava HL i IX=#4000 a A=* s explicitni cestou C:/DOT/sarahd5 (docasne zalohuje a obnovi dotcenou VRAM), canonical C:/DOT/sarah. Obe sestavy a model prosly. build/sarahd5 00:16:50. Dalsi krok: spustit .sarahd5 a zaznamenat hlasku. Bez commitu.

## 19. 12. 2026: stage 6 code 07 pri fallbacku

Screenshot potvrzuje 6/07, muze byt vlastni validace BC nebo F_OPEN invalid filename. Vynechano parsovani BC, canonical build/sarah otevre explicitne C:/DOT/sarah, specialni build/sarahd4 (00:14:54, -Ddot_diag4) C:/DOT/sarahd4. Obe sestavy a model prosly. Dalsi krok: zkopirovat sarahd4 do C:/DOT a spustit .sarahd4. Bez commitu.

## 19. 12. 2026: Opakovane stage 6 code 01, fallback F_OPEN/F_SEEK

Presun M_GETHANDLE nepomohl. build/sarahd3 (shodne build/sarah), 00:12:54, pri chybe #8D pouzije dokumentovany vstupni BC (jednoduchy nazev do 8 znaku), otevre C:/DOT/<nazev> pres #9A a #9F nastavi offset 8192; vlastni handle zavre po payloadu nebo pri chybe. Stage 6 open, stage 9 seek. Preklad i model fallbacku/chyby prosly. Dalsi krok: spustit .sarahd3 z DOT, zaznamenat hlasku. Bez commitu.

## 19. 12. 2026: Stage 6 code 01

HW screenshot potvrzuje stage 6 code 01. M_GETHANDLE presunut pred IDE_BANK a pred zmenu SP, Carry pred volanim vynulovan. Code 01 muze byt i handle 1 pri zachovanem Carry, zatim nepotvrzeno. build/sarahd2 (shodne build/sarah), 00:10:29, preklad i model prosly. Dalsi krok: spustit .sarahd2, zaznamenat hlasku nebo start GUI.

## 19. 12. 2026: Stejne stare hlaseni po vymene

Binarka build/sarah 00:04:35 prokazatelne obsahuje pouze Sarah A1 stage, bez Sarah DOT A1 error. Vytvorena bajtove shodna kopie build/sarahd pro odlisnou cestu v C:/DOT. Dalsi krok: vlozit pri vypnutem emulatoru, spustit .sarahd, precist presny stage/code. Bez dalsi zmeny kodu.

## 19. 12. 2026: Prvni HW test DOT A1 vraci vlastni chybu init

Uzivatel hlasi Sarah DOT A1 error, 0:1. Interpret nasel DOT a vratil se po chybe. Pricina zatim nezjistena. build/sarah z 00:04:35, SHA256 66A1C0D31C659B47A8DD44414F3BBB1956841D62AB0EEE0E90F6E17C1D626BCE, doplnen vystup Sarah A1 stage N code XX: 1 DOSVERSION, 2 MMU2, 3 port Layer2, 4 display reg69, 5 IDE_BANK, 6 M_GETHANDLE, 7 F_READ, 8 kratke cteni. Model prosel, preklad 0 chyb/varovani. Dalsi krok: uzivatel vymeni soubor a posle presnou hlasku. Bez commitu.

## 18. 12. 2026: SARAH DOT A1 sestavena, ceka na test Milana

- Vetev next-dot, baseline 07300495, user zmeny NEX/CFG zachovany. Zadny commit ani push.
- build/sarah 49152 B, SHA256 73EA11F63F85D95DA8E628567F0FE8A8E0970D31BB3771DEC2F50543845794DD. Sestaveni assembly_next_dot.asm --zxnext 0 chyb/varovani. Mapa a testovaci postup v SARAH_DOT_A1.md. Rezidentni DOT 1632 B vcetne stacku, pevne jadro 19292 B, rezerva 4452 B, banka6 9066 B, volna 7318 B.
- DOTTEST24 rekonstrukce shodna s dottest24 (364 B, FC bez rozdilu). M_GETHANDLE pro payload, IDE_BANK 16 samostatnych stranek, residentni DOT HL diskove mosty, evidence vlastnich handlu, V pres M_P3DOS a puvodni mapu, Q pres skutechny SP, pokus QUIT/CIPCLOSE, obnova obrazovky, MMU, rychlosti a uvolneni. TAP/SNA/Z80/NEX ENTER jen ulozi a oznami vypnute spousteni. Experimenty NEX v DOT nepritomny.
- Model tests/next_dot_a1.cjs prosel (nesousedici banky, castecnou alokaci, chybu handle/cteni/kratke cteni, Browser a obnovu puvodni RAM/obrazovky, vlastnictvi handlu). Standardni BSDOS, ESXDOS, Next NEX v izolovanem buildu binarne shodne s HEAD.
- Dalsi krok: Milan zkopiruje build/sarah do C:/DOT/sarah na kopii SD obrazu, v CSpect NextBASIC .sarah, Q, opakovani a zachovani programu/promennych, potom GUI/FTP a KS3. Skutecny ROM/FTP beh dosud neoveren. STOP po A1, zadna integrace TAP/SNA/Z80 do potvrzeni.

## 18. 12. 2026: Next DOT - audit A1, implementace zatim nedokoncena

- Vytvorena vetev next-dot z 07300495d60ef36f878bb5eaa23fef31f4a26ace (spolecne jadro novsi nez 00441a0, vcetne oprav zalozek a statistik). Zachovany lokalni zmeny NEX experimentu, sara.cfg i vsechny nesledovane soubory. Zadny push ani commit.
- DOTTEST24.asm bez DEVICE nelze sestavit SjASMPlus 1.20.3 (SAVEBIN vyzaduje emulaci). V build/DOTTEST24-rebuild.asm je kopie s uvodni DEVICE ZXSPECTRUM48. Sestaveni 0 chyb/varovani, fc.exe /b dottest24 dottest24-rebuilt: no differences encountered. Oba 364 B, SHA256 0F856C2C52BF12FBA819B83F9ED3F35B1F5BDE6C3165D14A13B87A2D5CD7484F. Originaly zachovany.
- Lokalni dokumentace build/NextZXOS_and_esxDOS_APIs.pdf a odpovidajici next-api.odt, NextZXOS 2.08. DOT muze mit rezidentni kod v #2000-#3FFF, payload za offsetem 8192 se cte pres M_GETHANDLE/F_READ. IDE_BANK #01BD pres M_P3DOS alokuje/uvolnuje jednotlive 8KB stranky. V DOT kontextu se adresy esxDOS predavaji v HL misto IX. RST #20 ukonci DOT kontext, jak upozornuje dokumentace; aplikace vyzadujici navrat bez resetu musi mit bezpecnou navratovou strategii. Pro A1 navrh ponechat DOT aktivni, s vlastni rezidentni trampolinou a ulozenym skutecnym vstupnim SP.
- Nutna uprava adapteru: soucasny next_platform mapuje logicke banky natvrdo. SARA bezi od #6000, stack #BFC0 a adresar/buffer/program bank6 v #C000. Pro DOT potrebuje 3+12 alokovanych 8KB stranek (logicke 0,1,3,4,6,7), zalohu obrazovky (dalsi 8KB, pokud zachovavame fyzickou RAM5). Skutecne ID evidovat po jednotlivych strankach, nikoli predpokladat sousedni dvojice. Soucasny IDE_BROWSER primo CALL #01BA v next_browser_direct.asm nelze prevzit do aktivniho DOT kontextu; dokumentovane M_P3DOS C=7 a vlastni navratovy most. Zkontrolovat F_OPEN/F_READ/F_WRITE/F_STAT/F_FSTAT/F_UNLINK/F_RENAME v disk_operations_esxdos.asm, cfg_esxdos_bank.asm, cfg_write_bank.asm, next_filename_bank.asm, text_viewer_io.asm.
- Kriticka cast zatim nevyresena: bezpecny prechod mezi aplikacnim mapovanim a skutecnym kontextem NextBASICu pri OS volanich (stack, MMU, systemove promenne, data v bank6). Dokumentace potvrzuje odlisne ABI a omezeni, ale stavajici adapter toto neumi. Nesmime pouzit stare NEX experimenty ani tvrdit, ze pouhy wrapper pro HL nebo RST #20 zajisti zachovani BASICu.
- Dalsi krok: dokoncit rezidentni DOT trampoline, alokacni/payload loader s rollbackem, dokumentovane diskove mosty s kontrolou mapovani a uzavirani handlu, Q/FTP cleanup a restore kontextu. Potom build a test A1. Zadny soubor sarah zatim nevytvoren, A1 nebyla dokoncena. TAP/SNA/Z80 A2 zatim neresit.

## 16. 12. 2026: PAGECHK ze Sary zelena na Nextu

Uzivatel potvrdil zelenou PAGECHK.TAP po nasazeni build/SARA128.NEX 15:23:12. BASIC, LOAD CODE a prepnuti bank 0/1 prosly. Zaloha build/verified-pagechk-3F020972/SARA128.NEX SHA256 3F02097219B393C1DB33328628D9D58D1C6C220FB997E0C3D44F2CDDE4E3F037. Dalsi krok: stejnou sestavou ENTER bez M na AMAUR128.TAP. Rezim USR 0 ani kompatibilitu hry zatim nelze ze zelene vyvodit. Bez commitu.

## 16. 12. 2026: Primy TAP v samostatnem NEXu

Po navrhu kolegy overeno M_TAPEIN + M_AUTOLOAD v API 2.08. Puvodni next_launch_io.asm uz kombinaci mel. Nova build/SARA128.NEX 15:23:12 pri ENTER po stazeni ukonci aktivni FTP, obnovi OS, pouzije aktualni disk * a exp_name. Pri chybe TAPEIN A=xx nebo AUTOLOAD A=xx. Podrzeni M na konci downloadu zachova puvodni experimentalni menu. Model --single prosel vcetne simulace obou chyb. Dalsi krok: ENTER bez M na PAGECHK.TAP a pak AMAUR128.TAP, zjistit barvy a hlaseni. Snapshoty odlozene. Bez commitu.

## 16. 12. 2026: Snapshoty odlozeny na prani Milana, dalsi tema TAP

- HW NextZXOS 2.08: stejny stazeny SNA z Browseru fungoval, drive fungoval i SNA/Z80 pri startu Sary pres BASIC. U samostatneho NEX selhava prime IDE_SNAPLOAD i skutecny DOT .run (uzivatel potvrdil i sestavu 15:06:51). Izolovany SNA_PROBE bez FTP drive hlasil stejnou chybu.
- Sestavy 15:09:40 i 15:13:39: azurove bliknuti pred RST 8 / #94, pak cerny border a Bad file number. Ani SNAP C=x A=xx, ani BASIC ERR=xx pres vlastni ERR_SP se neobjevily. Skutecne A a Carry nezname, nelze tvrdit, ze A=1D nebo 0D. Model fdfm1 zavira soubor jednou. Pricinu jsme neprokazali.
- Posledni lokalni build/SARA128.NEX 15:20:34 ma NAVIC neovereny test pri drzeni 1 pri startu pred diskovymi operacemi Sary a FTP. IDE_SNAPLOAD zkusi SRNO7F3A.SNA, pri neexistujicim souboru cekame SNAP C=0 A=17 hex (rc_nofile). Prosel jen model. Uzivatel nyni test delat nechce. Pred vydanim odstranit diagnostiku a neoznacovat snapy za funkcni. Bez noveho commitu, lokalni sara.cfg zachovat.
- Dalsi krok: vyckat na postup spousteni TAP od kolegy, potom jej porovnat s NextZXOS 2.08 a dosavadnim kodem. Drzet jediny NEX, funkcni spousteni NEX a Browser V. Snapshoty dal neresit do nove domluvy.

## 16. 12. 2026: Azurova, cerna, Bad file number bez vypisu A/C

Na HW se neukazal navrat z M_P3DOS. Nova build/SARA128.NEX 15:13:39 pridava ramec ERR_SP na #BFBE a BASIC ERR=xx pro chybu pres BASIC, SNAP C=x A=xx pri navratu API, okamzity cerveny border pro obe cesty. Model obou cest prosel. Dalsi krok: stejny snapshot na Nextu, zaznamenat hlasku a border. Bez commitu.

## 16. 12. 2026: Rozbor Carry a F_CLOSE, prima diagnostika A/C

Navrh kolegy overen proti API 2.08. Model fdfm1 vola F_CLOSE jednou, pri CY smeruje na error_handler C=15. Drivejsi IDE_SNAPLOAD netlumocil chyby esxDOS. Jen build/SARA128.NEX 15:09:40 nyni opet primo #94/#00FD misto .run, azurovy okraj pred vstupem, po navratu cerveny + SNAP C=x A=xx. Simulace 1D/NC, 0D/C a 00/NC prosly. Dalsi krok: precist skutecny vystup na HW a porovnat stejnou kopii SNA z Browseru. Bez commitu.

## 16. 12. 2026: BAD FILE NUMBER i pri IDE_SNAPLOAD, test skutecneho .run

V binarce 13:40:57 overeno HL=BB89, FF, EXX, DE=00FD, C=7, IM1/EI, RST8/94 dle zaslaneho navrhu. HW Bad file number. Nova jednosouborova build/SARA128.NEX 15:06:51 predava SNA/Z80 pres M_EXECCMD run s uvozovkami, explicitne MMU2=10 a Layer2 off. Nad 63 B pouze ulozi (run.c name[64]). Test --single overil predani i RUN RETURN=1B v modelu. Dalsi krok: HW ENTER wolf2004level2-KM.sna, sledovat vypis .run ci kod. Bez commitu.

## 16. 12. 2026: Samostatny NEX s IDE_SNAPLOAD

Jen build/SARA128.NEX 13:40:57 (49664 B), zadna nova BAS dvojice. ENTER Z80/SNA po stazeni vola #00FD pres M_P3DOS C=7, jmeno s FF, obnovene sysvars a mapovani, NextReg 08 bit7. SP v RAM2, M_P3DOS se stara o TSTACK. Pri chybe SNAPLOAD ERROR=xx, pak reset. Preklad 0 chyb, model tests/next_tap_menu.cjs --single prosel vcetne simulovane chyby 1B. Dalsi krok: HW ENTER wolf2004level2-KM.sna a Z80, overit start ci kod. TAP stale nedoreseno. Bez commitu.

## 16. 12. 2026: Overeni Shrekova tipu .run a .tapein

Oficialni 2.08 revize 7224b604 dot/RUN v1.4 a dot/TAPEIN v1.1 overeny v build plus zdroje z88dk run-load.c a run-load.asm. TAP se pouze pripoji, v NextBASICu nasleduje LOAD t: a LOAD prazdneho jmena bez nabidky rezimu. Snapy SNA/Z80 pouzivaji IDE_SNAPLOAD 00FD pres M_P3DOS C=7, HL' jmeno s FF, .run obnovuje SP z ERR_SP a odemyka 7FFD. IDE_BASIC naopak C=0, SP mezi STKEND a RAMTOP. Kontrola Sary: obnovuje 5B00-5FFF a MMU3, nastavi ROM3 a RAM0 pred M_P3DOS, samostatny NEX vytvari vlastni ERR_SP. Dalsi krok: izolovane overit nativni SNAPLOAD, pro TAP zachovat volbu USR0, proverit stav BASICu. Bez zmeny programu.

## 16. 12. 2026: BAS nabehl, N Statement lost po ENTER pred nabidkou

Dvojice 13:16 startuje, chyba po volbe PAGECHK jeste pred menu. Nova build/SARAMENU.NEX 13:31:54 pouziva dve volani M_P3DOS, chrani druhou radku v MMU46 a zachyti vysledek L/R misto RET do nahrazeneho BASICu. BAS staci ponechat, samostatny NEX nezmenen. Oba modely prosly. Dalsi krok: vymenit SARAMENU.NEX, spustit pres BAS a overit PAGECHK, pripadne precist radek L/R. Bez commitu.

## 16. 12. 2026: N Statement lost hned po startu BAS

Uzivatel upresnil chybu pred startem Sary. Dvojice build/SARA128.BAS + build/SARAMENU.NEX 13:16:48 ma samostatny CLEAR, Loading SARAMENU.NEX a Starting Sarah, predani TAP na 4000 jako pri puvodnim uspechu. Model overil delky radku a predani, samostatny SARA128.NEX binarne nezmenen. Dalsi krok: spustit novou dvojici po resetu, zapsat posledni text a cislo radku nebo vyzkouset PAGECHK pres 0. Bez commitu.

## 16. 12. 2026: Browser USR0 potvrzen, samostatna Sara R 0B FFFE

PAGECHK.TAP pres SS+ENTER a 0 v Browseru zelena. Samostatny NEX 13:07:26 hlasi R 0B FFFE. Obe sestavy predavaji shodnou sablonu na BB89, overeno v binarkach i modelech. Dalsi krok: spustit SARA128.BAS vedle SARAMENU.NEX z 13:07:26, zkusit PAGECHK a 0, sledovat i zda se objevila nabidka. Bez zmeny binarek.

## 16. 12. 2026: PAGECHK v Browseru zelena, srovnani vstupu

Stejna stazena kopie PAGECHK.TAP v Browseru zelena. Obe sestavy z 13:07:26 nyni volaji M_P3DOS s radkou na BB89 bez zapisu do VRAM, testy prosly. Dalsi krok: build/SARA128.NEX -> PAGECHK pres ENTER a 0. Pokud selze, porovnat s build/SARA128.BAS + build/SARAMENU.NEX (spustit BAS) se stejnou volbou. Rozdil zustava v kontextu BASICu a SP. Bez commitu.

## 16. 12. 2026: PAGECHK ze Sary zustava bily

HW bila plocha, dole tri radky atributu, nahore nekolik cernych atributu a pixely. Bez potvrzeni BASICu, zadny zaver o strankovani. Zkontrolovany bloky TAP i autostart na radku 10. Dalsi krok: stejnou stazenou kopii PAGECHK.TAP po resetu otevrit v nativnim Browseru SS+ENTER a 0. Podle vysledku odlisit samotnou TAP od predani ze Sary. Aktualni NEX zatim nemenit.

## 16. 12. 2026: PreserveNextRegs nepomohlo, test PAGECHK

HW stale bila po vyberu. Prepinac vracen, build/SARA128.NEX binarne stejny jako pred experimentem. tests/tap_paging.asm generuje build/PAGECHK.TAP. Dalsi krok: z FTP ENTER a 0 v Sare, porovnat s nativnim Browserem. Azurovy border = BASIC, zelena = CODE a strankovani, cervena = CODE bez prepnuti bank, bila = bez potvrzeni startu BASICu. Bez commitu.

## 16. 12. 2026: Bila obrazovka po vyberu stroje

Na HW nabidka funguje, po volbe bila obrazovka. USR0.BIN 2.08 nastavuje bily okraj pred LOAD. Testovaci build/SARA128.NEX se od predchoziho build/before-preserve.nex lisi jen offsetem 134 (PreserveNextRegs 0 na 1), porovnano binarne. Model obou sestav prosel. Dalsi krok: po restartu zopakovat stejnou TAP a volbu, zaznamenat napis/pruhy nebo start hry. Zmena je experiment, ne potvrzena oprava. Bez commitu.

## 16. 12. 2026: L 0B FFFE, overeni proti oficialnimu NextZXOS 2.08

Z GitLab thesmog358/tbblue master stazeno build/NextZXOS_and_esxDOS_APIs.pdf a next-api.odt (text uvadi 2.08). Revize 7224b604 browser.cfg a build/tapload208.bas potvrzuji adj=1, GOTO 1 a vlastni tapein na radku 750. Stary obraz CSpect nepouzivat jako referenci. Samostatny build/SARA128.NEX nyni jedna radka z 4000 pres M_P3DOS jako funkcni dvojice, SP FF50 nad usr0.bin, bez druheho mountu a bez CLEAR uvnitr IDE_BASIC. Oba modely prosly. Dalsi krok: HW ENTER na AMAUR128.TAP, 0, sledovat start a navrat. Zatim bez commitu.

## 16. 12. 2026: 0B FFFE po CLEAR

Prvni radek CLEAR + LOAD byl primo ve VRAM, kterou muze CLEAR smazat. Novy build/SARA128.NEX ho cte z pevne RAM2 (.prefix), druhou radku chrani stranka 46. Oba modely prosly i se smazanim obrazovky pred docitanim LOAD. HW nepotvrzeno. Dalsi krok: zjistit pismeno pred kodem a overit nabidku na Nextu, porovnat skutecny BROWSER.CFG a TAPLOAD.BAS po dodani.

## 16. 12. 2026: Samotne M_TAPEIN nestacilo

HW hlasi stejnou chybu. V build/SARA128.NEX doplnen CLEAR 65367 pred LOAD stejne jako v BAS loaderu a lokalnim CSpect BROWSER.CFG. Model obou variant prosel. Lokalni obraz ma GOTO 10, funkcni dvojice adj=1 a GOTO 1, proto zatim ponechano druhe. Dalsi krok: porovnat TAPLOAD.BAS a BROWSER.CFG ze skutecne karty po dodani do build, pripadne otestovat zmenu CLEAR. Bez commitu.

## 16. 12. 2026: Pripojit TAP pred nabidkou stroje

Po pushi 0730049 zjisteno v lokalnim CSpect TBBlue.img, ze NEXTZXOS/BROWSER.CFG vola .tapein pred tapload.bas. Samostatny build/SARA128.NEX ted vola M_TAPEIN B=0 s exp_name pred predanim rizeni. Model otestoval poradi, skutecne jmeno i chybu pripojeni pred smazanim obrazovky. Dvojice i NEX testy prosly. Dalsi krok na Nextu: po restartu ENTER na AMAUR128.TAP, 0 pro USR 0, overit start hry a pak jinou 48K TAP. Zatim bez noveho commitu.

## 16. 12. 2026: Test TAP skoncil FF FFFE, verze pro sdileni

Na Nextu funguje V a spusteni NEXu. ENTER na TAP v samostatnem build/SARA128.NEX se vratil s FF FFFE bez spusteni hry. FF neni chyba BASICu. Dalsi krok po commitu a pushi: porovnat stav BASICu po vyberu stroje s funkcni dvojici BAS + NEX, ponechat spousteni NEX beze zmen. G/B/A overeno v modelu, HW nepotvrzeno.

## 16. 12. 2026: Dalsi test TAP pred commitem a pushem

V build/SARA128.NEX druha prikazova radka s nazvem TAP ulozena do MMU stranky 46 na offset 0500 a obnovena na 4000 az po LOAD tapload.bas. Testy obou variant prosly i se smazanim obrazovky a BB89 v modelu. NEX spousteni nezmeneno. Dalsi krok: uzivatel zkusi AMAUR128.TAP, 0 pro USR0. Po vysledku chce commit a push bez ohledu na uspech TAP. Zachovat lokalni zmeny sara.cfg mimo commit.

## 16. 12. 2026: Spousteni NEX na Nextu potvrzeno

Uzivatel potvrdil uspesne spusteni NEX ze Sary po odstraneni uvozovek pro nexload. Zachovat tento zpusob predani. Dalsi krok: v build/SARA128.NEX overit ENTER na AMAUR128.TAP, volbu 0 (USR 0) a pripadny diagnosticky radek. G/B/A take ceka na HW overeni. Bez commitu.

## 16. 12. 2026: G/B/A uklada aktualni PWD

ADD bere cestu z aktualni relace i pri jinem vybranem profilu, bez rucniho dialogu. Bez spojeni nebo pri chybe PWD CFG nemeni. Banka 6 o 71 B mensi. Sestaveny obe TAP a Next vcetne build/SARA128.NEX. Testy zalozek 123 kontrol na kazdem DOS, model obou Next loaderu prosel. Dalsi krok: HW overit G/B/A v podadresari, stale ceka overeni TAP a NEX viz nize. Bez commitu.

## 16. 12. 2026: R TAP BASIC CODE=0B FFFE pred nabidkou

HW s prikazem v BB89 selhal jeste pred nabidkou. Novy build/SARA128.NEX vraci prikaz na 4000, oddeluje IDE_BASIC LOAD (L) od LET a GO TO (R), E znamena ERR_SP. Oba modely prosly vcetne simulace prepsani BB89. Dalsi krok: ENTER na AMAUR128.TAP, 0 pro USR0, zaznamenat nabidku a pripadny cely radek. NEX bez uvozovek zatim HW nepotvrzen. Bez commitu.

## 16. 12. 2026: Bad filename a TAP FF po vyberu stroje

HW hlasi NEXLOAD Bad filename, TAP cista nabidka a FF. V lokalnim CSpect TBBlue.img overen DOT/NEXLOAD v14 kopiruje argument vcetne uvozovek do F_OPEN, max 127 B. Nova build/SARA128.NEX predava jmeno bez uvozovek, delsi nazvy odmita spustit. TAP prikaz v BB89 jako dvojice, diagnostika R (RET) / E (ERR_SP), kod a PPC hex. Oba modely prosly. Dalsi krok: HW ENTER na SARA128.NEX a AMAUR128.TAP, 0 pro USR0, zaznamenat cely radek. Bez commitu.

## 16. 12. 2026: NEXLOAD error 0, TAP stale nejde

Na HW vraci nexload vlastni chybu. V build/SARA128.NEX ted bezprostredne volame M_GETERR B=1 IX=HL a vypisujeme text. Single TAP opet prime IDE_BASIC ROM2/RAM0, SP FF50 pod RAMTOP, vycisteni obrazovky. Model obou variant prosel vcetne vlastni chyby, HW neovereno. Dalsi krok: precist text a jmeno po ENTER na SARA128.NEX, u AMAUR128.TAP sledovat nabidku a start USR 0. Bez commitu.

## 16. 12. 2026: SARA128.NEX chyba 15, TAP reset po volbe stroje

Na HW NEXCHECK zeleny, SARA128.NEX chyba 15, u TAP nabidka s rozpadlymi spodnimi radky a reset po volbe. Novy build/SARA128.NEX prepina pred nexload RAM0, obnovuje IX, pri chybe zobrazi NEXLOAD error + kod a lokalni jmeno. Single TAP cisti obrazovku a pouziva M_P3DOS jako dvojice, prikaz stale #4000. Oba modely next_tap_menu.cjs prosly, skutecny OS neoveren. Dalsi krok: ENTER na SARA128.NEX a AMAUR128.TAP, zaznamenat presne hlaseni a start po volbe USR 0. Bez commitu.

## 16. 12. 2026: NEXCHECK na skutecnem Nextu uspel

Uzivatel potvrzuje zeleny okraj a svetle zelenou plochu, presne odpovida NEXCHECK (#04 a #64). ENTER a .nexload overeny na testovacim NEX. Dalsi krok po resetu: ve stejne sestave SARA128.NEX zkusit ENTER na AMAUR128.TAP, overit nabidku a spusteni hry. Bez commitu.

## 16. 12. 2026: soubezny test spousteni NEX a TAP

Predchozi single po SPACE atributy. Do build/SARA128.NEX i dvojice SARA128.BAS + SARAMENU.NEX pridan ENTER pro .NEX, M_EXECCMD nexload se skutecnym exp_name. Single TAP pouziva opet prikaz na #4000 se skrytymi atributy a primo IDE_BASIC bez PAUSE. Dvojice ponechava TAP na BB89 pres M_P3DOS. Predchozi dvojice ulozena build/verified-tap. Testy next_tap_menu.cjs a --single prosly pro obe pripony, ROM je modelovana. Dalsi krok: z FTP ENTER na build/NEXCHECK.NEX (zelena, reset) a na AMAUR128.TAP (nabidka), zacit single. V naposled fungovalo. Bez commitu.

## 16. 12. 2026: po CLEAR zustaly atributy, samostatny NEX zkousi primo ROM2

Uzivatel hlasi visici atributy bez BASIC OK. V build/SARA128.NEX ted IDE_BASIC primo CALL 01C0 s ROM2/RAM0, pred volanim azurovy okraj, prvni BASIC prikaz BORDER 4, PAUSE 0, pak puvodni LOAD tapload.bas s adj=1. Pri navratu obnovi ROM3 pro ERR_NR. Model obou variant prosel, dvojice stale stejna. Dalsi krok: na Nextu ENTER, pri zelenem okraji klavesa, zaznamenat konecnou barvu a nabidku.

## 16. 12. 2026: atributy, bila a reset pred ERR_NR

Samostatny NEX na HW nezobrazil diagnostiku. build/SARA128.NEX nyni pred LOAD v IDE_BASIC vykona CLEAR 65367, CLS, PRINT BASIC OK - press a key a PAUSE 0. Model predani a chyboveho navratu prosel. Dalsi krok: na Nextu ENTER na TAP, zjistit zda se pred resetem ukaze BASIC OK, pripadne stisknout klavesu a sledovat nabidku. Funkcni dvojice SARA128.BAS + SARAMENU.NEX zachovana.

## 16. 12. 2026: V v samostatnem NEX funguje, TAP resetoval

Po IDE_BASIC byl explicitni JP next_exit, zda se doslo az k nemu neni znamo. Aktualni build/SARA128.NEX nastavuje RAMTOP 65367, SP EF00 a ERR_SP s vlastnim navratem. Pri navratu ukaze cerveny okraj a TAP BASIC ERR_NR=xx. Model --single overil i vypis 0B. Dalsi krok: na Nextu spustit novy samostatny NEX, ENTER na AMAUR128.TAP, zjistit nabidku, presny kod ci reset. Dvojice BAS+NEX zustava overena.

## 16. 12. 2026: samostatny build/SARA128.NEX pripraven

Uzivatel potvrdil V u BAS+NEX. Jednosouborova sestava -Dnext_single --sym=build/single.sym assembly_next.asm, PC/SP BFC0, IDE_BASIC bere SP z RAMTOP minus 256. Q reset. Test tests/next_tap_menu.cjs --single a model Browseru prosly. Dalsi krok: spustit primo SARA128.NEX na Nextu, V, SPACE a ENTER na AMAUR128.TAP, overit nabidku a start. Otestovana dvojice zustava. Bez commitu.

## 15. 12. 2026: nabidka TAP i Amaurote potvrzeny na Nextu, oprava VRAM

Uzivatel potvrdil nabidku i uspesny start Amaurote. Pred nabidkou dva horni mikroradky poskodil zapis prikazu na #4000. Novy build/SARAMENU.NEX obsahuje pouze dve zmeny adres #4000 na #BB89, delka stejna, build/SARA128.BAS shodny. Test next_tap_menu.cjs kontroluje vsech 6912 B VRAM az do M_P3DOS a hranici pri 255B nazvu. Dalsi krok: na karte vymenit jen SARAMENU.NEX, spustit SARA128.BAS, overit cisty prechod do nabidky a start hry. Bez commitu.

## 15. 12. 2026: test systemoveho TAP menu pres NextBASIC

Uzivatel chce primo nabidku spusteni TAP, druha 48K hra predtim prosla. Sestava -Dnext_tap_menu --sym=build/tapmenu.sym assembly_next.asm. Na SD do stejne slozky build/SARA128.BAS a build/SARAMENU.NEX, spustit BAS. NEX PC=0 + USR 49088 uchova BASIC SP, RAM0 a workspace. Po stazeni pres ENTER IDE_BASIC spousti c:/nextzxos/tapload.bas s f$=exp_name, adj=1 a GO TO 1 podle druhe akce browser.cfg. Test tests/next_tap_menu.cjs overil hlavicku, vstup a prikaz po hranici ROM. Overeny i standardni a Browser buildy. Dalsi krok: HW overit zobrazeni nabidky po ENTER na AMAUR128.TAP, pak 128K. Zatim bez commitu.

## 15. 12. 2026: 48K hra funguje

Uzivatel hlasi funkcni 48K hru po domluve o testu pres ENTER a testovaci TAP z Browseru v USR 0. Presny rezim M_AUTOLOAD zatim nepotvrzen. Dalsi krok: porovnat totozny AMAUR128.TAP v Browseru v rezimech 48K, USR 0 a 128K, vcetne vysledku po uvodnim obrazku. V funguje.

## 15. 12. 2026: navrh systemove nabidky TAP

Uzivatel navrhuje otevrit nastaveni TAP pred nahranim. Oficialni master nextzxos/browser.cfg spousti tapload.bas s f$ a adj=0 (ENTER) nebo adj=1 (SS+ENTER), GOTO 1. Overit nabidku na NextZXOS 2.08 pres SS+ENTER a moznost predani z NEX do NextBASIC. Zatim bez zmeny spousteni. V funguje.

## 15. 12. 2026: V funguje, RAMTEST hlasi Nonsense in BASIC 10:5

Uzivatel potvrdil V. Hlaseni odpovida RAMTEST.TAP, jehoz paty prikaz radku 10 je SAVE! SRTST128 CODE 50000,6912. Nelze z toho urcit presny rezim ROM ani pricinu u jinych her. Amaurote pouziva obdobny prikaz. Dalsi krok: spustit stejnou ulozenou RAMTEST.TAP ze systemoveho Browseru NextZXOS po resetu, porovnat s ENTER. Zachovat funkcni mapovani VRAMDISK pro V.

## 15. 12. 2026: AMAUR128.TAP, VRAMDISK.NEX

Uzivatel uvadi drivejsi uspech her. Lokalni AMAUR128.TAP 90861 B, 12 bloku XOR OK. BASIC pred detekci 128K pouziva SAVE! a LOAD! SCREEN$, pak USR 36924, banky 1/4/6 a USR 26600. Originalni Sara take pouzivala banky RAMdisku, pricina neprokazana. V build/VRAMDISK.NEX logicke 1/3/4 presunuty do 17/18/19, 6/7 zustavaji 20/21. Model vsech bank a Browser/TAP prosel. Dalsi krok po cistem startu Nextu ENTER AMAUR128 a V. Pokud selze, build/RAMTEST.TAP overi SAVE!/LOAD! na RAMdisku SRTST128, zaznamenat posledni vypis. Bez commitu.

## 15. 12. 2026: CODECHK na HW zeleny

Uzivatel potvrdil zelenou. Po TAPCHECK uspel i LOAD CODE pres #C000, USR 32768 a kontrola 20480 B. Pro dalsi rozbor potrebujeme konkretni selhavajici TAP nebo jeji cestu a vysledek spusteni stejne stazene kopie z Next Browseru. Pricina u hry nepotvrzena. V po obnove mapovani VHIGH dosud neovereno.

## 15. 12. 2026: TAPCHECK na HW spustil BASIC

Uzivatel vidi TAP START OK. Jednoduchy BASIC pres ENTER uspel. Hra s atributy/resetem zatim neurcena. build/CODECHK.TAP testuje CLEAR 32767, LOAD CODE od 32768 a RANDOMIZE USR 32768, kontrola 20 KiB vzoru. Delky a XOR vsech 4 bloku overeny. Dalsi krok: stejnym postupem pres FTP spustit CODECHK, zelena uspech, cervena chyba vzoru, pak reset. Zjistit nazev selhavajici hry a overit V.

## 15. 12. 2026: TAPSTEP zelena, atributy a reset. Obnoveno mapovani VHIGH

Uzivatel potvrdil azurovou i zelenou, po SPACE atributy a reset bez fialove, V take selhalo. Zkousi jinou hru nez pri drivejsim uspechu. M_TAPEIN uspel, misto selhani po nem nezname. build/SARA_BROWSER.NEX opet banky 20/21, MMU3 32 a SP BFC0 podle VHIGH, vcetne cerneho okraje a spolecneho UI. Shoda hlavicky s VHIGH, model proslo. Pripraven build/TAPCHECK.TAP (autostart 10, CLS, PRINT, PAUSE 0, overeny delky a XOR). Dalsi krok: nahodit TAPCHECK na FTP, ENTER v SARA_BROWSER.NEX pred V, overit TAP START OK a zvlast V. Zatim bez commitu.

## 15. 12. 2026: VBANK8 opet atributy, TAPSTEP.NEX

Stejna hlavicka a banky nestacily. Diagnosticky build/TAPSTEP.NEX (-Dnext_browser_direct -Dnext_tap_trace) ma po ENTER azurovy okraj pred M_TAPEIN a ceka SPACE, po uspesnem pripojeni zeleny a ceka SPACE pred M_AUTOLOAD. Cervena chyba pripojeni, fialova navrat z autoloadu, obe cekaji reset. Overen strojovy kod, mimo diagnostiku shoda s VBANK8. Dalsi krok: zjistit posloupnost barev na HW a kdy nastanou atributy.

## 15. 12. 2026: VBANK6 reset, VBANK8.NEX

Uzivatel hlasi reset misto atributu. VBANK8.NEX vraci banku 21 na 8. Proti VBANK6 overeny presne 4 bajty 001A/0027/008B/2A5F. Celych 512 B hlavicky shodnych s ORIGINAL, test skutecneho strankovani, model Browseru a TAP prosel. Drive selhaval Browser s bankou 8. Dalsi krok: HW VBANK8 nejprve ENTER bez V, po novem startu samostatne V. Pricina resetu zatim neprokazana.

## 15. 12. 2026: VBASE atributy, binarni porovnani a VBANK6.NEX

00441a0 znovu sestaven v build/compare00441, shodny hash s ORIGINAL. VBASE ma v 41 B next_load_tap jen 7 odlisnych bajtu relokaci, pred M_TAPEIN vsak mapuje fyzickou 20 misto 6. Hlavicka 2/6/8 -> 2/20/21, vstup 8 -> 21. VBANK6.NEX se lisi proti VBASE pouze na offsetech 0018,0026,2A5B (banka 20 zpet na 6). Model overil take realne OUT z PAGE128, volani Browseru a TAP. HW pricina neprokazana. Dalsi krok: VBANK6 ENTER pred V, pak V a SPACE. Pokud V selze, zaznamenat. Bez commitu.

## 15. 12. 2026: VBASE.NEX s puvodnim spoustenim TAP

Uzivatel chce preskocit ORIGINAL. VBASE.NEX je kopie build/SARA_BROWSER.NEX. Oba zdrojove soubory spousteni TAP totozne s 00441a0. Sarah opet od #6000 v RAM5 a SP #6000, jen V pouzije SP BFC0, zalohu #5E00-5FFF a obraz BASICu na MMU3 strance 32. Vyssi banky 20/21 zachovany. Model overil navrat z Browseru i po prepisu spodniho zasobniku a obe TAP sluzby. Dalsi krok: HW VBASE ENTER pred V, pak V a SPACE a ENTER. Uspech na HW zatim nepotvrzen.

## 15. 12. 2026: VROM stale atributy, kontrolni ORIGINAL.NEX

Uzivatel hlasi atributy i ve VROM. Z commitu 00441a0 vyjmut build/ORIGINAL.NEX bez V, git hash-object souhlasi 34e0675c23a1b5c1bc57ca439ead344d96a1f0c8. Soucasna standardni SARA_NEXT.NEX se lisi kvuli spolecnym upravam. Dalsi krok: na stejnem Nextu otevrit v systemovem Browseru TAP ulozenou VROM, pak zkusit stejnou FTP polozku pres ENTER v ORIGINAL.NEX, zjistit presny soubor a vysledky. Dosud chybi srovnani na stejnem souboru.

## 15. 12. 2026: VLOAD TAP selhal, VROM.NEX a jednotna davka 1/1

Jednotlivy download sdili batch_show a batch_finish, vcetne update, 100 % az po uspechu. Proti VLOAD banka 6 -5 B, pevna cast experimentu vcetne TAP -25 B. build/VROM.NEX je kopie SARA_BROWSER.NEX. Odstraneno kopirovani RAM5, pred M_TAPEIN fyzicka banka 6 a pred M_AUTOLOAD banka 0. Sestaveny 4 varianty, 671 kontrol statistik pro kazdou standardni platformu, model Browser/TAP a 1009 kontrol updatu pro kazdy DOS prosly. Dalsi krok: HW VROM, stejna TAP pres ENTER pred V i po V. Pri selhani porovnat se standardni SARA_NEXT.NEX a overit ulozenou TAP v Browseru. Bez commitu.

## 15. 12. 2026: VSTACK stale atributy, VLOAD.NEX a spolecne UI

VSTACK na HW nespustil TAP. Build/VLOAD.NEX je kopie SARA_BROWSER.NEX s V, cernym okrajem a pokusem obnovit pri ENTER rozlozeni puvodniho NEX. Kopie #6000 do RAM5, zaloha MMU 33 pro navrat po chybe, RAM0 a SP #6000 pred M_TAPEIN. Model overil wrapper a chybove navraty, samotny start TAP na HW neoveren. Ve vsech sestavach procenta jednotliveho downloadu z blen/rest_len (100 po save_close), bile hodnoty File/Start/Host/User/Pass, zelene popisky. 669 kontrol pro kazdou standardni variantu, sestaveni vsech ctyr variant proslo. SARA_NEXT.NEX je standard se spolecnym UI bez V. Dalsi krok: na Nextu VLOAD pres ENTER na stejne TAP pred V a po V, overit i barvy a procenta. Bez commitu.

## 15. 12. 2026: VTAP ukazuje atributy, VSTACK.NEX

VTAP na HW nespustil TAP, uzivatel vidi atributy. VSTACK.NEX pro obe sluzby TAP docasne nastavi SP #6000 jako v puvodni verzi, pri navratu obnovi SP a MMU3. Model overil SP #5FFE uvnitr RST a navrat z obou sluzeb, Browser a border. Dalsi krok: stejna TAP pres ENTER pred V a po V, zjistit pripadnou odlisnost. HW pricina nepotvrzena.

## 15. 12. 2026: VHIGH Browser na HW funguje, VTAP.NEX

Uzivatel potvrdil Browser ve VHIGH, po navratu bily okraj a ENTER nespusti TAP. V build/VTAP.NEX (kopie noveho SARA_BROWSER.NEX) vracime cerny okraj a TAP handoff je na A87A, pred M_TAPEIN a M_AUTOLOAD mapuje MMU3=11, pri chybe obnovi 32. Model Browseru, okraje a obou navratu TAP prosel. Dalsi krok: HW ENTER pred V i po V/SPACE, overit okraj a umisteni souboru. Zatim bez commitu.

## 15. 12. 2026: VBANK nepomohl, VHIGH.NEX

Uzivatel hlasi nic. VHIGH je kopie experimentalniho SARA_BROWSER.NEX, logicke 6/7 presunuty na fyzicke 20/21 pro test vlivu prepisu 6/8. Overena hlavicka bank 2,20,21, vstup 21, obsah banky 20, model wrapperu a shoda stabilniho NEX. Pricina neprokazana. Dalsi krok: na Nextu VHIGH, po startu V, pri uspechu SPACE a download. Rozlisit zda nabehne Sara a zda se otevre Browser.

## 15. 12. 2026: VPAIR zamrzl pred startem, VBANK.NEX

BRWPROBE ma vstupni banku 0, Sara 8. Experimentalni sestava nuluje #DFFD z pevne RAM pri startu i pred IDE_BROWSER. Model s hornimi bity nastavenymi na 1 prosel pro uspech i chybu, stabilni NEX totozny. Na HW zustava pricina nepotvrzena. Build/VBANK.NEX je kopie noveho SARA_BROWSER.NEX bez startovaciho Browseru. Dalsi krok: spustit VBANK, V, SPACE a overit download.

## 15. 12. 2026: VSYS selhal stejne, porovnani VPAIR.NEX

Experimentalni PAGE128 a tabulka presunuty z BFE0 na AC50 ve VPAIR, souvislost s chybou nepotvrzena. Build/VPAIR.NEX vola stejny vstup Browseru pred startem a pres V, po SPACE pokracuje do Sary. Pri prvnim vyberu zustat u SARA.CFG, pak otestovat V a druhou slozku. Sestaveni bez chyb, model bez startovaciho volani prosel, stabilni NEX totozny. Zbyva HW test obou vstupu.

## 15. 12. 2026: VTEST dosel az pred IDE_BROWSER

Na HW zluty okraj, kratce azurovy a pak bily, poskozeny File/Start, posledni radek V-locl. Navrat z API nepotvrzen. Novy build/VSYS.NEX uklada #5B00-#5FFF do MMU stranky 33 pri startu a pred API obnovuje obsah, SP BFC0 a porty jako BRWPROBE. Sestaveno bez chyb, kontrola bootstrapu prosla, stabilni NEX totozny. Dalsi krok: V, SPACE, pri otevreni Browseru SPACE, zjistit barvu a resetovat. Jen diagnostika.

## 15. 12. 2026: VTEST.NEX

Uzivatel nezaznamenal Opening local Browser. Build/VTEST.NEX sestaven bez chyb. Po V zluty okraj pred tiskem, ceka na SPACE a pusteni, pak azurovy pred IDE_BROWSER. Po navratu zelena/cervena a reset. Dalsi krok: overit na Nextu, zda V vyvola zluty okraj a po SPACE Browser.

## 15. 12. 2026: vysledek diagnostiky Browseru zatim nerozlisen

Uzivatel po nabidnuti SARA_BRTRACE.NEX hlasi „porad nic“. Neni potvrzeno, zda bezel diagnosticky NEX, zda V zobrazilo Opening local Browser, zda okraj zmenil barvu nebo se Browser otevrel. Dalsi krok: upresnit projev po V; teprve podle nej zvolit kontrolu obsluhy V nebo vstupu/navratu IDE_BROWSER.

## 15. 12. 2026: oddeleni MMU3 nepomohlo, diagnostika navratu Browseru

Uzivatel hlasi neuspech SARA_BROWSER.NEX s oddelenou pameti. Projev zatim neupresnil. Sestaven build/SARA_BRTRACE.NEX (-Dnext_browser_direct -Dnext_browser_trace), 0 chyb a varovani. V nastavi tesne pred volanim IDE_BROWSER azurovy okraj. Po navratu se sestava zamerne zastavi se zelenou plochou (Carry=1) nebo cervenou (Carry=0), jeste pred obnovou Sary. Publikovana SARA_NEXT.NEX je beze zmeny. Dalsi krok: spustit SARA_BRTRACE.NEX, V, pokud se Browser otevre, SPACE; zaznamenat jestli se otevrel a jak vypadal okraj nebo plocha po navratu. Pro ukonceni diagnostiky reset.

## 15. 12. 2026: BRWPROBE na Nextu uspel, oddelena pamet Sary

Uzivatel na realnem Nextu potvrdil navrat po SPACE a zelenou obrazovku BRWPROBE. Zelena znamena Carry=1 po IDE_BROWSER. V experimentalnim build/SARA_BROWSER.NEX je kod Sary na #6000 v MMU3 strance 32, pri volani Browseru se obnovi stranka 11 a po navratu opet 32. Historie adresaru je presunuta mimo BASIC workspace. Oba buildy a modelovy test uspesneho i chyboveho navratu prosly. Publikovana SARA_NEXT.NEX je bajtove stejna. Dalsi krok: na Nextu spustit novy build/SARA_BROWSER.NEX, stisknout V, vybrat slozku a potvrdit SPACE, overit navrat na stejnou FTP polozku a stahnout maly soubor do vybrane slozky. Presna pricina predchoziho selhani zatim nepotvrzena.

## 15. 12. 2026: oddeleny zasobnik nepomohl, minimalni BRWPROBE.NEX

Uzivatel hlasi stejne chovani SARA_BROWSER.NEX s SP BFC0 jako pri prvnim pokusu. Pripraven test build/BRWPROBE.NEX, samostatne prime IDE_BROWSER bez Sary, FTP, klavesove smycky a jejiho prekresleni. ROM2/RAM7/SP BFC0, A=0, stejna tabulka a napoveda. Po SPACE vyplni atributy zelene (API uspesne) nebo cervene (API vratilo chybu), potom ceka na reset. Sestaveno bez chyb. Dalsi krok: zkusit BRWPROBE z Browseru. Selhani izoluje chybu na NEX/ROM podminky; uspech povede k porovnani stavu a navratu se Sarou. Publikovana verze beze zmeny.

## 15. 12. 2026: Browser prime volani, oddeleny zasobnik a V-locl

Prvni SARA_BROWSER.NEX na HW po V poskodil jeden radek a zobrazil F, navrat nebyl mozny. Presna pricina nepotvrzena. V experimentalnim buildu presunut zasobnik Sary z #6000 na #BFC0 mimo BASIC workspace, vcetne startu a chybovych navratu. Vyhrazena min. rezerva #200. Popisek v menu zkracen podle uzivatele na V-locl. Build a modelovy test primeho wrapperu prosly. Publikovana SARA_NEXT.NEX je bajtove stejna. Dalsi krok: zkusit novy build/SARA_BROWSER.NEX z Browseru a V, potvrzeni SPACE a ulozeni do mistni slozky, nebo zaznamenat presny neuspech.

## 15. 12. 2026: oddeleny NEX test primeho IDE_BROWSER

Na zadost uzivatele overena dokumentace IDE_BROWSER a oficialni .browse (ten pouziva M_P3DOS). Samostatny build/SARA_BROWSER.NEX (-Dnext_browser_direct) V vola #01BA primo z ROM2 s fyzickou RAM7, IY=#5C3A a pevnym SP pod #BFE0. Tabulka 2,'*:',FF, A=0. Po navratu obnovi ROM3/mapovani, nacte aktualni jednotku, prekresli cached FTP, pripadne ukaze disk error. Test tests/next_browser_direct.cjs pres skutecny strojovy kod a model ROM pokryl uspech i chybu. Standardni SARA_NEXT.NEX je totozny s publikovanym commitem. Dalsi krok: na Nextu spustit SARA_BROWSER.NEX, V, vybrat slozku, SPACE, overit navrat a ulozeni maleho downloadu. Pri neuspechu presny projev. Zatim bez commitu a bez realneho overeni.

## 15. 12. 2026: Next milnik publikovan 00441a0

Commit 00441a0 v origin/fix-ftp-directory. Uzivatel potvrdil TAP pres ENTER, upload 360 kB a restart Q na realnem Nextu. Regrese 90 behu, 1238087 kontrol, 0 selhani. Lokalni vychozi profil, logy a testovaci Z80 nejsou v commitu. Kriticka dalsi priorita: vybrat cilovou SD slozku ze Sary pres systemovy Browser, vratit se na stejnou pozici FTP a overit ulozeni do vybrane slozky. Predchozi V pokusy na HW zamrzly; prime spousteni SNAP zustava odlozeno. Priorita zapsana take v publikovanem NEXT.md a commitu.

## 15. 12. 2026: Q na Nextu opet restartuje, maly upload potvrzen

Uzivatel potvrdil uspesny upload po zmene davek na 256 B; zkousi vetsi soubor. Na jeho zadost vraceno puvodni Q-quit do klavesove smycky a napovedy. V SARA_NEXT.NEX po standardnim uklidu vola stavajici next_exit a restartuje Next. Navrat do BASICu, V a prime spousteni SNA/Z80 zustavaji odlozene. Vsechny tri buildy prosly bez chyb/varovani. Dalsi krok: overit novy NEX, Q reset a upload pres 16KB. Bez commitu.

## 15. 12. 2026: Next upload s prazdnym souborem, limit davky a ACK timeout

Uzivatel na samostatnem NEX hlasi, ze STOR zalozi soubor delky 0 a prenos nepokracuje. Nalezena cesta bez limitu pri cekani na SEND OK. Next nyni odesila AT+CIPSEND vadavkach max256 B misto2048 a pri chybejicim ACK vrati chybu48, B dale funguje. Pricina, proc konkretni ESP nedokoncil puvodni upload, zatim neni potvrzena. BD/CPU takt a BIOS nemeneni, BSDOS/ESXDOS zachovavaji stary limit i chovani ACK. Vsechny sestavy prelozeny bez chyb/varovani. Test next_upload 4 kontroly: sestaveny splitter 769 B -> 256/256/256/1, shoda payloadu, ACK timeout a B. Dalsi krok: novy SARA_NEXT.NEX a upload maleho souboru; pri neuspechu presny kod a posledni text z ESP/Sary. Bez commitu.

## 15. 12. 2026: navrat k jedine Next sestave SARA_NEXT.NEX

Na vyslovnou zadost uzivatele odstraneny experimenty s IDE_BROWSER/V, navratem Q do BASICu a spoustenim SNA/Z80. Odstraneny BAS zavaděce, kontextovy kod, testovaci probes, diagnostika a jejich vystupy. Zbyva jediny Next program SARA_NEXT.NEX (49664B). Q a V v Nextu bez obsluhy, TAP se spousti primo, SNA/Z80 se ulozi a vypise se lokalni jmeno. Interni recovery pri selhani startu zachovava reset. BSDOS/ESXDOS zpusob ukonceni i spousteni beze zmen. Ostatni opravy portu zachovany. Preklad vsech 3 variant bez chyb/varovani, regrese 89behu / 1238083kontrol / 0selhani. Dalsi krok: uzivatel otestuje novou SARA_NEXT.NEX na Nextu, az potom commit. Nasledne pokus o zobrazeni Browseru; spousteni snapshotu odlozeno na dalsi verzi.

## 15. 12. 2026: navrat bez obrazovkoveho kodu, diagnostika v atributu

Uzivatel pri V/Q nevidel zmeny barvy okraje; vysledek puvodni diagnostiky neprokazny. Q i snapshot nyní obnovuji stav z pevne RAM nad #8000 misto zkopirovane rutiny #4200. V odstraneno cekani na uvolneni klavesy a M_P3DOS C=7 pouziva pevny docasny SP misto SP v prepinane pameti. Sestaven build/SARANEXT.BAS s -TraceNextReturn. Barevna znacka v pravem dolnim policku obrazovky (ne border): cervena pred obnovou/V swap, zluta po mapovani Q nebo pred IDE_BROWSER pro V, zelena tesne pred RET u Q nebo tyrkysova po navratu API u V. Dalsi krok: zkusit V a Q samostatne a pri neuspechu zaznamenat barevne policko. Znovu overit ENTER SNA/Z80 kvuli presunu sdilene cesty. Realne odstraneni zamrznuti nepotvrzeno.

## 15. 12. 2026: barevna diagnostika zamrznuti V a Q

Realny Next: V vypise Opening local Browser a nepokracuje; Q zustane viset s pruhy nahore, nejde o potvrzeny reset. Aktualni build/SARANEXT.BAS sestaven s -TraceNextReturn. V: cervena pred vymenou workspace, zluta pred IDE_BROWSER, tyrkysova po navratu ROM. Q: cervena vstup do kopirovane rutiny, zluta po obnove RAM0/workspace, zelena po obnove registru tesne pred RET. Preklad vsech variant uspesny. Dalsi krok: na Nextu spustit novy SARANEXT.BAS zvlast pro V a Q a zaznamenat konecnou barvu okraje. Bez -TraceNextReturn standardni build zadne diagnosticke zmeny okraje nedela.

## 15. 12. 2026: opakovany neuspech V a Q na realnem Nextu

Uzivatel hlasi, ze nejede ani V ani Q po instrukci k prekopirovani. Build/SARANEXT.BAS o velikosti49642B overen: obsahuje EXT BAS, V-local folder i Opening local Browser a vlozene banky jsou shodne se SARABAS2.NEX. Neni zatim potvrzeno, zda jsou tyto znaky videt na testovanem Nextu, ani zda Q skutecne prejde do boot menu nebo jen zamrzne. O tyto presne projevy pozadano. Zadny dalsi spekulativni build. Dalsi krok: podle viditelnych markeru lokalizovat V pred volanim IDE_BROWSER / uvnitr ROM a Q pred / po obnove kontextu.

## 15. 12. 2026: V nereaguje a Q resetuje, rozliseni sestav a diagnostika

Na realnem Nextu uzivatel hlasi V bez reakce a Q reset. Neni zatim jiste, zda bezel aktualni BAS build. Novy SARANEXT.BAS a dvojice zobrazi NEXT BAS v titulku, standalone NEXT bez BAS. Hlavni smycka v BAS variantach prijima v i V, pred Browserem ukaze Opening local Browser... a ceka jen na uvolneni klavesy. Build vsech variant, porovnani payloadu a swap test4 prosly. Zadna nova oprava Q: aktualni build obnovuje BASIC registry, realny vysledek zatim nejasny. Dalsi krok: prepsat na SD presne build/SARANEXT.BAS, potvrdit NEXT BAS/V-local folder, V a hlasku nebo Browser, pak Q a PRINT 1.

## 15. 12. 2026: V otevre nativni NextZXOS Browser pro mistni slozku

Implementovano v SARANEXT.BAS a dvojici SARA128.BAS + SARABAS2.NEX, s napovedou V-local folder. V vola IDE_BROWSER pres M_P3DOS pouze pro navigaci, SPACE vraci aktualni slozku. Pred volanim se vymeni workspace 5B00-7FFF se zalohou NextBASICu, obnovi se fyzicka RAM0 a BASIC SP/I. Po navratu se workspace vymeni zpet, obnovi Sara SP a stranka, obnovi DefaultDrive z OS, prekresli stav a cached FTP adresar. Standalone NEX klavesu nema. Sestaveni vsech variant a modelovy test swapu 4 kontroly prosly. Realny IDE_BROWSER z teto varianty zatim neoveren. Dalsi krok: V, prejit do existujici mistni slozky, SPACE, stahnout maly soubor, overit ulozeni a zachovani FTP pozice. Q z predchozi opravy stale k HW overeni.

## 15. 12. 2026: Q na HW resetuje, obnova registru BASICu

Uzivatel hlasi, ze Q skonci resetem. V BASIC variante vede Q do obnovy, nikoli do explicitniho resetu. Nalezena konkretni mezera: drive se obnovoval SP/RAM, ale ne registry volajiciho BASICu. Novy symetricky ramec uklada/obnovuje hlavni a alternativni registry, IX/IY a I. Jednosouborovy loader navic zachova registry pres diskove cteni pred vstupem BFC0. Preklad vsech variant a shoda payloadu overena; oprava resetu na HW dosud neoverena. Dalsi krok: prekopirovat nove build/SARANEXT.BAS, spustit z Browseru, Q a PRINT 1; take znovu overit ENTER na snapshotu. Standalone NEX dale resetuje.

## 15. 12. 2026: Q vraci rizeni do NextBASICu v BAS variantach

SARANEXT.BAS a dvojice SARA128.BAS + SARABAS2.NEX po standardnim uklidu Q sdileji obnovu BASIC SP, RAM0 a workspace se startem snapshotu. Q preskoci IDE_BASIC a vrati se do volajiciho BASICu s IM1/EI. Standalone SARA_NEXT.NEX bez ulozeneho kontextu stale resetuje. Sestaveny vsechny varianty, overen skok Q ve vystupnim NEX a shoda vlozeneho payloadu v jednom souboru. Hardware: otestovat Q a dalsi prikaz v BASICu, pak novy start a ENTER SNA/Z80. Jednosouborovy start dosud nepotvrzen.

## 15. 12. 2026: jednosouborova SARANEXT.BAS pripravena

build-all.ps1 vytvari build/SARANEXT.BAS. Autostart NextBASIC spusti REM zavaděc, ten z pevne RAM otevre stejne pojmenovany soubor jen ke cteni, preskoci BASIC telo a nacte banky2/6/8. Pri chybe cteni nesmi spustit castecny obraz. Spusti overeny BASIC kontextovy vstup #BFC0. Overeno prekladem, kontrola +3DOS hlavicky a obou BASIC radku, pripojene banky bajtove shodne s overenou SARABAS2.NEX. Skutecny Next zatim neoveren. Dalsi krok: z Browseru spustit SARANEXT.BAS pod timto jmenem, overit start, download a ENTER SNA/Z80/TAP. Dvojice SARA128.BAS + SARABAS2.NEX zustava overenou zalohou. CFG/HLP jsou samostatne.

## 15. 12. 2026: start z Browseru a snapshoty potvrzeny, dotaz na jeden soubor

Uzivatel potvrdil funkcnost SARA128.BAS + SARABAS2.NEX z Browseru a spousteni snapshotu. Pta se na jednosouborovou distribuci. Moznost: BASIC kontejner s pripojenymi daty a vlastnim loaderem bank, ktery zachova NextBASIC kontext stejne jako aktualni cesta. Zatim pouze navrh, bez zmen fungujicich artefaktu. Pri realizaci zachovat prenos i ENTER pro TAP/SNA/Z80 a otestovat na skutecnem Nextu.

## 15. 12. 2026: zavadec SARA128.BAS pro Next Browser

build-all.ps1 nyni vytvari build/SARA128.BAS a build/SARABAS2.NEX. BASIC autostart radek 10 provadi CLEAR 65367 a .nexload SARABAS2.NEX:RANDOMIZE USR 49088 v jednom radku. Overen build vsech variant, +3DOS delka/soucet/autostart/ukonceni a NEX PC/SP/vstup BFC0. Zavaděc zatim netestovan na HW; rucni stejna cesta a ENTER SNA/Z80 potvrzeny na NextZXOS2.08. Dalsi krok: oba soubory vedle sebe na SD, z Browseru spustit SARA128.BAS, overit start a jeden ENTER na SNA/Z80. Standardni SARA_NEXT.NEX zustava samostatny build, bez snapshot handoffu. Bez commitu/pushe.

## 15. 12. 2026: ENTER na SNA i Z80 overen na NextZXOS 2.08

Uzivatel potvrdil i Z80 v SARABAS2.NEX: jedno ENTER stahne a primo spusti snapshot. SNA potvrzena predtim na stejne sestave. Funkcni start Sary je CLEAR 65367 a jako jeden radek .nexload SARABAS2.NEX:RANDOMIZE USR 49088. Zbyva pohodlny zavaděc pro bezne spousteni z Browseru a jeho overeni na Nextu. Standardni standalone SARA_NEXT.NEX tento BASIC kontext nema.

## 15. 12. 2026: ENTER na SNA funguje na realnem Nextu

Uzivatel potvrdil, ze SARABAS2.NEX spustena z NextBASICu spojenym radkem po ENTER na wolf2004level2-KM.sna soubor stahla a hra nabehla. Overeno kompletni predani IDE_BASIC/SPECTRUM s obnovenym kontextem, bez rucniho Browseru. Z80 v teto sestave zatim nepotvrzen. Standardni SARA_NEXT.NEX ma nadale ulozeni pro rucni Browser, primo spousti pouze TAP. Dalsi krok: stejne overit Z80 a potom zabalit spolehlive spusteni Sary pro bezne pouziti.

## 15. 12. 2026: SARABAS2 uspesne startuje z NextBASICu

Uzivatel na realnem Nextu potvrdil start Sary po CLEAR 65367 a spojenem radku .nexload SARABAS2.NEX:RANDOMIZE USR 49088. Pri samostatnem .nexload se driv objevilo OK a dalsi vstup nereagoval. Dalsi krok: v jiz bezici Sare ENTER na wolf2004level2-KM.sna, sledovat dokonceni prenosu a automaticky start, potom overit Z80. Samotne predani ze Sary zatim nepotvrzeno.

## 15. 12. 2026: SARABAS2 se vrati s OK, pak nereaguje

Uzivatel hlasi OK po .nexload, potom zamrznuti pred USR. Zdroj .nexload ve vetvi PC=0 vraci po uklidu bez explicitniho EI; neni dolozeno, zda je to skutecna pricina na jeho verzi. Bez dalsi zmeny binarky: otestovat z cisteho NextBASICu CLEAR 65367 a pote jako jeden radek .nexload SARABAS2.NEX:RANDOMIZE USR 49088. Dot command podle API bere dvojtecku jako terminator. Pokud neprojde, nahradit .nexload vlastnim nactenim bank s ulozenim kontextu, ne dalsim posunem SP naslepo.

## 15. 12. 2026: navrat .nexload potrebuje pevny docasny SP

SARABASIC spadl pri druhem prikazu .nexload, pred USR. Zdroj nexload.asm nacita SP z hlavicky i pri PC=0 a vola uklid, ktery remapuje horni RAM pred navratem. Pri SP=0 se navratova adresa uklada na #FFFE do prepinane banky. SARABAS2.NEX proto nastavuje docasny SP #7FF0 v pevne RAM. Overen preklad a hlavicka. Dalsi test stejny postup s nazvem SARABAS2.NEX a cerstvym BASICem. Standardni SARA_NEXT.NEX se nemenil.

## 15. 12. 2026: SARABASIC test jednoho ENTER pro snapshot

Sestaven build/SARABASIC.NEX (assembler -Dnext_basic_entry). NEX s PC=0 nacist v cerstvem NextBASICu: CLEAR 65367, .nexload SARABASIC.NEX, RANDOMIZE USR 49088. Stub zalozuje 5B00-7FFF do fyzicke banky16, zachova BASIC SP a fyzickou banku0 (Sara logickou 0 mapuje na fyzickou17). Po ENTER SNA/Z80 a uspesnem downloadu vytvori SPECTRUM se skutecnym lokalnim jmenem, obnovi BASIC stav z obrazovkoveho trampolinu a vola IDE_BASIC C=0 jako overeny CTXHIGH. Jde o oddelenou experimentální sestavu. Overen preklad a PC=0, banky0/5 nenahravany a vstup BFC0. Skutecny Next jeste nutno otestovat. Standardni NEX a obe TAP znovu sestaveny bez experimentu. Dalsi krok: overit na cistemu Nextu nejprve start Sary, pak ENTER Wolfenstein SNA a Z80.

## 15. 12. 2026: CTXHIGH na skutecnem Nextu spustil Wolfenstein SNA

Uzivatel potvrdil uspech po CLEAR 65367, LOAD CTXHIGH.BIN CODE 65408 a RANDOMIZE USR 65408 v NextBASICu. Overena cesta ze strojoveho kodu: zachovany BASIC SP, prikaz SPECTRUM v #4000, M_P3DOS C=0 s IDE_BASIC. Uspech nepotvrzuje samostatne pricinu puvodniho Out of memory. Dalsi krok: start Sary z NextBASICu s ulozenim kontextu pred prevzetim RAM a obnova pred volanim IDE_BASIC se skutecnym jmenem stazeneho souboru; overit ENTER SNA i Z80. Produkcni NEX zatim bez integrace.

## 15. 12. 2026: BASICCTX out of memory, probe s RAMTOP Browseru

BASICCTX test hlasil Out of memory, presna faze neznama. CLEAR 32767 zbytecne omezoval RAM. CTXHIGH.BIN pouziva CLEAR 65367 jako Browser, CODE nad RAMTOP na 65408 a pred IDE_BASIC zkopiruje prikaz pod BFE0. Preklad uspesny. Dalsi krok: zadat CLEAR, LOAD a RANDOMIZE oddelene v NextBASICu a zjistit, ktery prikaz pripadne selze. Produkcni Sara beze zmeny.

## 15. 12. 2026: cil ENTER spustit SNA/Z80, test zachovaneho NextBASICu

Uzivatel pozaduje jedno ENTER jako u TAP. Rucni Browser pouze docasne reseni. Zdroj oficialniho nexload.asm potvrzuje destruktivni start pres RST20. Pripraven build/BASICCTX.BIN,  vstup pres CLEAR 32767: LOAD ... CODE 32768: RANDOMIZE USR 32768 z NextBASICu; IDE_BASIC C=0 s puvodnim SP a SPECTRUM pro overeny SNA. Overen preklad. Produkcni Next zachovava stabilni ulozeni. Pokud probe funguje, dalsi krok je NextBASIC loader a navratovy most zachovavajici BASIC stav pred prevzetim RAM Sarou.

## 15. 12. 2026: Browser z NEX na HW spadl, navrat ke stabilni variante

NextZXOS 2.08 po volani IDE_BROWSER zobrazi atributy ve spodnich trech radcich, obraz Sary zustane a program prestane reagovat. Presna pricina v ROM nezjistena. Volani IDE_BROWSER odstraneno z produkcni sestavy. SNA/Z80 se ulozi a vypise se lokalni jmeno, spustit lze po rucnim otevreni Browseru. TAP puvodni cestou. Tri buildy prosly bez chyb, cilene 141 kontrol. Dalsi krok pro prime spousteni: reprodukce s ROM NextZXOS v debuggeru nebo samostatny vstup spusteny z NextBASICu se zachovanym kontextem, merit pred zmenou produkcniho NEXu.

## 15. 12. 2026: Next Browser po stazeni snapshotu

SARA_NEXT.NEX po uspesnem ENTER downloadu SNA/Z80 otevre IDE_BROWSER pres M_P3DOS, C=7, s pravidly SPECTRUM pro SNA/Z80. Uživatel vybere soubor a potvrdi ENTER. SPACE/BREAK obnovi obrazovku a adresar Sary. Tri sestavy bez chyb, modelovy test 155 kontrol vcetne uspesneho predani, zruseni, chyby a TAP. Skutecna ROM neoverena. Dalsi krok: na NextZXOS 2.08 zkusit otevreni Browseru, BREAK a pak spusteni Wolfenstein SNA po druhem ENTER.

## 15. 12. 2026: SPECTRUM v NextBASICu potvrzen

Uzivatel potvrdil, ze rucni SPECTRUM s wolf2004level2-KM.sna v NextBASICu snapshot spusti. Prime IDE_SNAPLOAD a pomocne NEX/TAP cesty selhaly. Hledat platne predani ze Sary do NextBASICu; samotny prikaz i soubor jsou overene. Produkcni build zatim uklada snapshot pro Browser.

## 15. 12. 2026: SNAPBAS na Nextu neuspel

Uzivatel: SNAPBAS.NEX opet BAD FILE NUMBER, doprovodny TAP snapshot nespusti. Podezreni na klasicky 128 BASIC misto NextBASICu zatim nepotvrzene. Samotny MERGE/LET/GO TO existuje i v klasickem BASICu, ale SD cesta a systemovy snapload.bas vyzaduji NextZXOS/NextBASIC. Zadny dalsi build v tomto kroku. Dalsi izolace: v NextBASICu (polozka hlavniho menu, nikoli TAP/NEX) zkusit primo SPECTRUM s presnym nazvem snapshotu ve stejnem adresari. Produkcni Sara uklada kopii funkcni z Browseru.

## 15. 12. 2026: test systemoveho snapload.bas

BASPROBE.NEX hlasil BAD FILE NUMBER. BASPROBE.TAP se nahral, SNA nespustil. Novy build/SNAPBAS.NEX a build/SNAPBAS.TAP testuji MERGE c:/nextzxos/snapload.bas a predani f$, adj=0, GO TO 1. TAP checksums overeny, produkcni NEX zatim bez integrace. Spustit SNAPBAS.NEX z Browseru vedle TAP a puvodniho SNA. Pri chybe zaznamenat hlasku i cislo radku.

## 15. 12. 2026: test predani snapshotu pres NextBASIC TAP

Sestaveny build/BASPROBE.NEX a build/BASPROBE.TAP z tests/next_basic_snapshot_probe.asm, oba XOR soucty overeny. NEX pouziva M_TAPEIN/M_AUTOLOAD, TAP ma autostart radek SPECTRUM s wolf2004level2-KM.sna. Oba soubory dat vedle snapshotu, z Browseru spustit BASPROBE.NEX. Cerveny okraj znamena chybu pripojeni TAP, modry navrat z autoloadu. Pokud hra nabehne, dalsi krok je generovat TAP s ulozenym nazvem v Sare. Produkcni Sara zatim zustava u ulozeni a Browseru.

## 15. 12. 2026: stazeny snapshot funguje z Browseru

Uzivatel po testu aktualni Next sestavy potvrdil, ze snapshot funguje. Test byl veden jako stazeni v Sare a spusteni ulozene kopie z NextZXOS Browseru. Prima podpora ENTER pro start SNA/Z80 zustava otevrena. SNA_PROBE uz neni treba opakovat.

## 15. 12. 2026: SNA probe potvrzuje BAD FILE NUMBER, bezpecny navrat

Uzivatel spustil izolovany NEX probe a dostal BAD FILE NUMBER. FTP a bezici Sara tedy nejsou nutne k vyvolani chyby. Oficialni browser.cfg predava SNA/Z80 do snapload.bas v NextBASICu. Presna pricina selhani prime API cesty zatim nezjistena.

Aktualni Next sestava po ENTER stahne SNA/Z80, vypise skutecny lokalni nazev a odkaz na NextZXOS Browser a vrati se do Sary. Pri chybe stazeni zpravu nezobrazi. Prime spousteni SNA/Z80 neni dokonceno, TAP funguje puvodni cestou. Probe zustava v tests. Vsechny tri buildy prosly bez chyb. Next test 141 kontrol pokryva navrat a TAP handoff. Dalsi krok: zprovoznit a overit predani do systemoveho zavadece v platnem kontextu NextBASICu. Aktualni NEX k overeni zpravy na HW.
## 15. 12. 2026: izolovany test zavadece SNA

Sestaven build/SNA_PROBE.NEX z tests/next_snapshot_probe.asm. Spustit z Browseru vedle wolf2004level2-KM.sna. Pouziva stejne ROM2/RAM7, IY a SP jako Sara, bez FTP a zapisu na SD. Rozlisit uspech, BAD FILE NUMBER, nebo modry okraj (API se vratilo, A ulozeno v native_error). Build 0 chyb/varovani, ROM beh zatim neoveren. Lokalni CSpect a TBBlue.img nalezeny v D:\zx_original\1zx\emul\CSpect. Produkcni NEX beze zmeny v tomto kroku.

## 15. 12. 2026: navrat K/help hotov, SNA BAD FILE NUMBER stale nevyresen

Uzivatel potvrdil TAB8 a navrat z TXT vieweru. Pozadal o stejny navrat
horniho statusu z K/help. Zaroven SNA STALE konci BAD FILE NUMBER i po
prime IDE_SNAPLOAD. Neopakovat tvrzeni, ze posledni uprava snapshot opravila.

Hotovo: help_bank.restore_ui vola novou help_restore_status v bance6.
Obnovi Speed (skutecny index IX+7, ne pozadovany IX+2), Host, Login,
STATUS2..5 nebo '?' pokud neni znam. Jen lokalni ulozene hodnoty, zadny
novy AT prikaz: K ma zustat funkcni i offline/pri neodpovidajicim ESP.
Po navratu se dal obnovenym puvodnim kodem vykresli adresar a kurzor.
Platne pro BSDOS/ESXDOS/Next, +55B banka6, +0B pevna RAM.

Overeno: 3 sestavy bez chyb/varovani; uplna sada89behu/1238074kontrol,
0selhani: tests/help-status-regression-results.json. UI test266kontrol
(vc.host/login/status, znamy/nezn.init, skutecnyUART14 proti pozadovanemu16,
a zakaz sitovych dotazu); local_help test sleduje obnovu i po chybejicim
souboru. Vystupy NEX a obe TAP aktualni. BIOS nemenen. Bez commitu/pushe.

SNA reprodukcni soubor uzivatel poskytl:
D:\zx_original\sarah\w   (247 dirs)\Wolfenstein 2004 (KM)\wolf2004level2-KM.sna
Soubor jen precten, nemenit. Delka131103, 128K SNA, PC=#A1A1,
#7FFD=#13 (RAM3), TRDOSflag0, SP=#5FE0, IM2; zakladni struktura sedi.
SHA256 E3B879070B02791E0965858FA82B6A477C062E70FFED87618C1A5439EF222B22.
Uzivatel uvadi ze tentyz SNA/Z80 z Browseru funguje. NextZXOS2.08.
Nejde o dukaz chyby FW/souboru. M_P3DOS i primaROM2 cesta zeSary selhaly.
Nebyla delana dalsi spekulativni zmena launcheru. Primy loader stale
next_launch_io.asm z predchoziho kroku; SNA/Z80 HW vysledek NEUSPECH.

Dalsi krok: overit novy navrat K naHW; samostatne pokracovat v rozboru
SNA predani s timto konkretnim souborem. Potreba skutecny NextZXOS ROM
prubeh nebo minimalni reprodukce rozdilu Browser/NEX/Sara, zejmena stav
DOS workspace/otevrenych handlu a RAM mapovani. Dosavadni testy emuluji
OS endpoint, proto BAD FILE NUMBER nemohou vyloucit. Nelze vydavat
pricinu za nalezenou nebo opravu za overenou. Zadny background proces
ani agent tento rozbor neprovadi po ukonceni tahu.
## 15. 12. 2026: REGRESE Next start STATUS4 - opravene mazani RX

Uzivatel: novy Next build zustal pri startu naSTATUS4, Wifi setup funguje.
Nalezena a reprodukovana konkretni regrese z rozsirovani LFN TX bufferu:
clear_RX_buf pouzival buffers_len/2-1. Po zvetseni TX128->272 pocital
RX jako200 misto128 bajtu, tedy nuloval i prvnich72 bajtu TX. Pritom
connect_to_ftp_server ma uz v TX sestaveny CIPSTART parametr a teprve
pak vola clear_RX_buf. Server tedy nedostal pripraveny prikaz. Stejna
chyba zasahovala i PASV a dalsi cesty cistici RX. Neni to zmena BIOSu/FW.

Oprava: BC=TX_buf-RX_buf-1, symbolicka skutecna delka RX, bez pridani
jedineho bajtu kodu. BSD/ESX stejne binarni operandy jako drive.
Audit vyskyty buffers_len: dalsi vypocet pulky v aktivnim kodu nenalezen.

Overeno: 3 sestavy bez chyb/varovani; next_platform.test.js108kontrol.
Novy regresni test provadi skutecne connect_to_ftp_server az po volani
cipstart_connect; s puvodnim operandem mazani reprodukuje prazdny TX,
po oprave zachova presne 0,"TCP","sarah.speccy.cz",21 CRLF. RX kompletne
nulovy, konec TX nezmenen. Fullsuite89/1237972 je z predchoziho kroku;
po teto jedine zmene operandu spusten cileny Next test, ne cely fullsuite.
NEX znovu sestaven, stale49664B. Ostatni rozpracovane zmeny zachovany.

Dalsi krok: uzivatel nahradi SARA_NEXT.NEX a po resetu overi prihlaseni
zeSTATUS4 a LIST. Pak stale zbyva HW overit prima IDE_SNAPLOAD SNA/Z80,
LFN/kolize, TAB8 a navratTXT/Progress z predchoziho checkpointu.
Commit/push neproveden ani vyzadan.
## 15. 12. 2026: Next LFN/snapshot, TAB8, navrat TXT a barvy Progress

Nove potvrzeni uzivatele: NextZXOS2.08. TAP ze Sary funguje, font/cisla
jsou OK. Z80 i SNA naopak opusti Saru a skonci BASIC hlasenim BAD FILE
NUMBER; stejny soubor z Browseru funguje. Neobvinovat FW ani soubory.

Hotove lokalni zmeny (VSE znovu sestaveno, bez commitu/pushe):
1. next_load_snap uz NEPOUZIVA M_P3DOS. Prima CALL #00FD IDE_SNAPLOAD
   s ROM2/RAM7 (#7FFD/BANKM=7), IY=#5C3A, HL=#FF jmeno, BC=0;
   SP zustava pod#6000 misto OS TSTACK. Navrat chyby obnovi ROM3 (16)
   a puvodni banku/IX pres esx_launch_error. TAP handoff nezmenen.
   TOTO JE OPRAVA PREDANI K OVERENI, ne potvrzena pricina BAD FILE NUMBER.
   Realna ROM nebyla emulovana, hardware musi znovu otestovat uzivatel.
2. Next exp_name256 misto13, TX_buf272 misto128 pro plny FTP prikaz.
   Jmena downloadu do255 bajtu vcetne mezer/pripony, bez8.3 zkraceni.
   DIR128_COPY_NAME_TO_DE v Nextu odmita >255 pred zapisem. Rucni upload
   editor limit63. BSD/ESX puvodni limity beze zmeny.
   next_filename_bank.asm (banka6): copy a kolize 00001_jmeno, 00002_...
   U nejdelsich koliznich jmen zustane poslednich249 bajtu, aby bylo misto
   na6b prefix. F_STAT chyba jina nez5=neexistuje nevede k F_OPEN.
   Pocitadlo se nesmi pretocit. Prevod cisla pouziva existujici HL2ASCII.
3. TAB ve spolecnem ASCII/TXT/HLP vieweru posouva na dalsi nasobek8,
   NE pevnych8 mezer. Uzivatel to po 'ne moment' vyslovne upresnil.
   Vyuziva vymazanou obrazovku, jen posune souradnici po kontrole wrap.
   +13B banka6, zadna data/stav navic, spravne PageUp/PageDown.
4. Navrat z FTP TXT vieweru vola po print_whole_screen take get_status_ftp,
   stejne jako SCR: obnoveny zivy Host/Login/STATUS. +3B pevna RAM.
   Lokalni K/help timto novym AT dotazem nezmenen, nesmi zaviset na siti.
5. Progress cisla byla cervena kvuli atributum z Marked na stejne pozici.
   display_progress vzdy vola bank6 batch_progress, ta prebili pravou
   polovinu radku22 a jen pri batch_active vytiskne souhrn davky.
   Upload/jediny soubor tedy nema falesny batch udaj. CYAN5AFF zachovan.
   +15B banka6, -4B pevna RAM. Po prenosu puvodni cleanup vraci Found/Marked.

Overeno: 3buildy0chyb/0varovani; uplna sada89behu/1237972kontrol/0selhani,
 tests/next-lfn-tabs-regression-results.json. next_filename.test4582kontrol
(vc.max255, mezery, vice tecek, opakovane kolize, ochrana bufferu, RETR255).
next_launch.test132 overuje skutecne predani native API a obnovu ROM/banky
pri chybe, nikoli beh snapshotu. Text viewer test337930 v kazde klasicke
variante, TAB na vsech sloupcich a strankovani. Progress barvy test pro
BSD/ESX/NEXT vcetne samostatneho prenosu a zachovani CYAN.
BIOS SHA256 stale CB2B2937AF2B6BA573615E8246F5A941B9D7274FC7305D5149F05D51FDFDEA43.

Velikosti proti predchozimu checkpointu: Next pevna RAM A7E4->A8BD +217B,
banka6 221A->22A8 +142B. Z toho spolecne UI zmeny -1B pevna/+28B bank6;
BSD biosA74B, bank6len2711; ESX biosA7B5, bank6len2255. NEX49664B.
Sestaveny SARA_NEXT.NEX a obe SARA_*_LOADER.tap jsou aktualni.

Dalsi presny krok: uzivatel otestuje novy NEX po resetu: SNA/Z80 (stejne
jako z Browseru), dlouhy nazev na SD a druhy download tehoz souboru,
TAB ve vieweru a navrat Host/Login/STATUS, bila cisla Progress i po Marked.
Pokud BAD FILE NUMBER trva, nutny skutecny ROM/loader trace nebo dalsi
konkretni zkoumani; neprezentovat modelove testy jako uspech realneho loaderu.
Spoustime jen TAP/Z80/SNA; NEX/TRD/SCL nejsou na Nextu spousteny. TXT/POK
jsou text a6144/6912B obrazovky jsou prohlizeny. Zadny commit/push vyzadan.
## 15. 12. 2026: Next cisla/indikator a predani Z80/TAP - novy build k testu

POTVRZENO UZIVATELEM NA NEXTU: po minule oprave RX davky adresar funguje,
 soubor se take uspesne stahne na SD. Neplatil tedy stary checkpoint,
 ze realny vysledek opravy jeste nezname. Nove hlasene chyby: cisla pri
 downloadu rozsypana, CYAN indikator nesviti; Z80 po ENTER nebezi (stejny
 snapshot z Browseru funguje), TAP po ENTER bila obrazovka.

Hotovo v tomto kroku:
- asc32_n znovu ld a,'0' misto cpu_speed_register (Next=7, nikoli ASCII48).
  Test skutecneho Next kodu pred opravou padal, po oprave transfer_stats650.
- input_colour_rows druhy radek31 atributu: #5AFF zustava indikatoru.
  passive_receive_on/off zapina/vypina wifi bod, upload jej take zapina.
- Next launcher samostatny next_launch_io.asm pod #C000, priprava jmena
  v bank6. Z80/SNA: IDE_SNAPLOAD00FD pres M_P3DOS94, HL'=#FF terminated
  jmeno v INPBUFF, C=7; nepouziva legacy .snapload.
- TAP: M_TAPEIN beze zmeny jmena, pred M_AUTOLOAD obnovi #7FFD=16,
  BANKM=16, IM1/EI. Chyba obnovi DI, ulozenou banku a IX. Jde o opravu
  predpokladu predani; uspech samotne ROM/hry NENI HW overen.
- Next TRD/SCL zatim vraci disk error15 (bez volani legacy vdisk a #3D00).
  BSDOS/ESXDOS launcher nezmenen. BIOS v zadne variante nemenit.
- Opravena nalezena kolize: CIPRECVMODE explicit ERROR nyni53, busy pri
  detekci rychlosti zustava50. Predchozi port omylem pouzival50 pro oba.

Overeno: 3 sestavy bez chyb/varovani. Cela sada88behu/1230879kontrol,
0selhani: tests/next-launch-regression-results.json. Next launch test128
kontrol overuje skutecne sestaveny kod az po OS hooky, nikoli ROM.
UI test226 kontrol vcetne zachovani indikacniho atributu.
Z80 model zpristupnuje kopii alt registru pro overeni M_P3DOS HL'.

Velikost oproti predchozi RX sestave: Next bios_start A7F5->A7E4 (-17B
pevna RAM), program_page_len223C->221A (-34B bank6). BSD/ESX +9B pevna
RAM za volani indikatoru, bank6 beze zmeny delky. NEX stale49664B.
Aktualni vystupy: SARA_NEXT.NEX, SARA_ESX_LOADER.tap, SARA_BSDOS_LOADER.tap.
Posledni zmena komentare k chybovym kodum prisla po buildu, nema vliv na bin.

Dalsi presny krok: uzivatel nahradi SARA_NEXT.NEX a po resetu otestuje
CYAN pri LIST/downloadu, citelna cisla, ENTER na stejnem Z80 a TAP.
Pokud TAP zustane bily, zjistit NextZXOS verzi a dohledat skutecny
M_AUTOLOAD/ROM prubeh; model pouze overuje predani, pricina bile obrazovky
neni primo zachycena. Zadne tvrzeni, ze hra uz byla na HW opravena.
NEXT.md popisuje omezeni a API referenci. Vse lokalni, commit/push NEPROVEDEN
ani nebyl v tomto kroku vyzadan. Zachovat vsechny predchozi rozpracovane zmeny.
## 15. 12. 2026: Next timeout48 po150 - oprava limitu UART davky

Realny test uzivatele: po150 Here comes the directory listing cca40s
cekani, pak error48. Stejne na sarah serveru i domacim FTP; chybejici
CFG/HLP pri prvnim pokusu nevysvetluje tento prijem. Pricina na jeho HW
zatim NENI primo zachycena terminalem.
Nalezena konkretni slabina portu: Next ma dle manualu512B RX FIFO,
ale SARA zadala az2048B a prubezne parsovala data, ignorovala overflow.
To umoznuje ztratu bajtu a nasledny timeout. Test s omezenym FIFO
reprodukuje nedokonceny stary2048B prenos pri doruceni cele odpovedi pred
ctenim; novy256B prenos v tomtez modelu zachova vsechny bajty.

Oprava pouze zx_next: download_length=#100 (adresar i soubory);
ftp_read_byte kontroluje CY BIOSu, pri overflow chyba52. error_handler
preda52 do ftp_recovery_failed: zneplatneni spojeni/adresare, hlaska,
navrat na klavesnici, bez cekani na chybejici data. BIOS ani timeouty
nezmeneny. Pevna RAM Next +13B (bios_start A7E8->A7F5), bank6 +0B,
zadny dalsi datovy buffer. BSDOS/ESXDOS zachovavaji2048B davky.

Overeno: 3buildy bez chyb/varovani; cela sada86behu,1230047kontrol,
0selhani. Novy tests/next_receive.test.js:7031kontrol, limit0..65535,
binarni data s AT-like textem, konecneOK, hraniceFIFO a overflow i kdyz
neni platnybajt. Modelove z80 volani BIOSu bez vlozeneho binarniho BIOSu
opraveno tak, aby slo na verejny vstup, ne adresu0; pridano cteni253B.
SARA_NEXT.NEX prebuild49664B. NEXT.md aktualizovan. Vse lokalni,
commit/push nezadan. Nemenit to na tvrzeni, ze realny pad je jiz overene
vyresen: to musi potvrdit uzivatel.
Dalsi krok: nahradit NEX naNextu, spustit po resetu, zopakovat LIST
naobouserverech. Zaznamenat uspech/error48/error52 a poslednihlasku.
Pokud48pretrva, proverit konkretni FW/GMR a AT tok: dokumentace zna
odlisne CIPRECVDATA oddelovace, parser Sary zatim podporuje puvodni
+CIPRECVDATA,<len>:<data>. Dialekt nebyl v tomto kroku menen.
## 15. 12. 2026: prvni Next NEX pripraven k hardwarovemu testu

Hotovo: assembly_next.asm sestavuje stejny zdroj jako BSDOS/ESXDOS.
SARA_NEXT.NEX ma 49664 B, NEX1.2, banky2/6/8. Bootstrap z bank8 kopiruje
#6000..#7FFF a nesmaze NextZXOS systemove promenne v dolni bank5.
next_platform.asm mapuje logickou bank7 do fyzicke8, fyzicka7 zustava
NextZXOS diskovym sluzbam. Aplikace ma dale 8 logickych bank (128K).
Grafika puvodni, nadpis NEXT. Diskova vrstva sdilena ESXDOS RST08 API.
CPU porty pres platform_cpu.asm: NextReg07, timeout pro28MHz; cteni
aktualni rychlosti pro timeout z bitu5..4. Upload Next zachovava overeny
baud (BIOS nema get_baud a nepodporuje2304000). BIOS698B presna kopie,
SHA256 CB2B2937AF2B6BA573615E8246F5A941B9D7274FC7305D5149F05D51FDFDEA43.
Next update vybira treti jmeno a vyzaduje .NEX, napr SARA21NX.NEX.
Explicitni ERROR na CIPRECVMODE ve VSECH verzich dostane chybu50 a text
CIPRECVMODE failed. Upgrade WiFi FW. + cekani na klavesu. Busy/timeout
zustavaji odlisene. Hlaseni v bank6, BIOS nezmenen.
DULEZITE: Q v prvnim NEX po normalnim uklidu RESTARTUJE Next. Stary
BASIC navrat je pro NEX neplatny; uzivateli vysvetleno. Podrobnosti NEXT.md.

Dokonceny i drive rozpracovane UI opravy: FIND drzi magenta pri hledani,
FILTER je vlevo na predposlednim radku (max32 znaku, dlouha maska oznacena~,
ulozena zustava cela), Found/Marked vpravo. Dialog/prenos ma prednost.
I/B/J maji BREAK napovedu. BSD TAP volby jsou na poslednim radku.
O maze spravne bitmapu #4000 misto chybne textove souradnice pred titulkem.

Overeno: vsechny3 buildy bez chyb/varovani; cela sada85behu,
1223016kontrol, 0selhani. Po posledni pouze textove zmene titulku NESX->NEXT
opakovany build vsech3 a Next102kontrol prosly. Next testy kontroluji
NEX obsah, provedeni bootstrapu, MMU/pary8K bank, registry, CIPRECVMODE,
nezmeneny baud uploadu a manifest. UI testy overuji presne16pixelradku
mazani titulku, zachovani ROM, filter vlevo a barvy vpravo.
Realny Next/SD/ESP ani Next emulator NEBYL spusten: tyto testy nejsou
potvrzeni fungujiciho realneho disku/site. Spousteni stazenych her ma
zatim sdilene ESXDOS mosty, rovnez vyzaduje overeni na NextZXOS.

Build: powershell -NoProfile -ExecutionPolicy Bypass -File .\build-all.ps1
V rootu jen2TAPy+1NEX. Docasne build/ ignorovano .gitignore.
Bank6 delky: BSD #26F5, ESX #2239, Next #223C. Vse lokalni; commit/push
NEZADAN a NEPROVEDEN. Uzivatelovy sara2.hlp/zobrazeni klaves.txt zachovany.
Dalsi krok: uzivatel spusti SARA_NEXT.NEX pres NextZXOS Browser/.nexload,
overi CFG, detekci Wi-Fi a maly adresar, pak maly download a obsah naSD;
pote velky adresar pres vsechny banky, hromadny download/upload a Q.
## 14. 12. 2026: Next - zahajena implementace, pouze sestavovaci zaklad

Uzivatel schvalil Next, soucasnou grafiku, logicke 128K banky, vystup NEX
 a hlaseni pri odmitnuti CIPRECVMODE (nikoli parsovani GMR).
Pridano assembly_next.asm: spolecny zdroj, symbol zx_next, bank6.
WifiBios21_NX.bin z dodane cesty zkopirovan beze zmen; podmineny INCBIN
v sarah_ftp_client.asm. Kontrolni preklad Next: 0 chyb, 0 varovani.
Toto NENI hotovy port ani spustitelny NEX. Build zatim NEX negeneruje.
Zbyva oddelit CPU porty #783B/#793B (start, speed_management, quit,
s20, ftp_read_byte), Next casovani 28MHz, WiFi identifikace N,
NEX inicializace/ukonceni a overeni diskoveho API, update treti soubor,
CIPRECVMODE hlaseni a testy vsech variant. Dosavadni UI zmeny zachovany,
jejich overeni stale rozpracovane. Nic necommitnuto ani pushnuto.
Dalsi krok: platformni CPU pristupy a NEX lifecycle; nepovazovat pouhy
uspesny preklad za potvrzeni funkce na Nextu.
## 14. 12. 2026: priprava portu Next - dodan Wi-Fi BIOS

Domluveno: prednost ma Next pred kopirovanim adresaru. Zachovat soucasnou
klasickou grafiku a spolecny zdroj BSDOS/ESXDOS/Next, samostatny build Next
s vystupem NEX. Platformni rozdily oddelit, spolecne opravy sdilet.
Dodan D:\zx\projekty\wifi\Wifi Bios\ver21\zx-next\runable\WifiBios21_NX.bin.
Overeno: 698 B, vedle jsou zdroj a REVIEW_2.1.md. ABI +00..+22;
max index 14 (2 Mbaud), get_baud_rate nepodporovan, wifi_off no-op.
BIOS nemenit. Je treba audit instalace/relokace, detekce rychlosti,
eLeMeNt CPU portu #783B, strankovani, ESXDOS diskove vrstvy a NEX startu.
Port dosud neni implementovan ani overen na Nextu.
Predchozi UI opravy I/B/J, FILTER a titulku po O jsou rozpracovane;
pred jejich oznacenim za hotove zkontrolovat diff a dokoncit testy.
Dalsi krok: dokoncit kontrolu rozpracovaneho UI a pripravit Next build
nad spolecnym zdrojem. Zadny novy commit/push nebyl zadan.
## 14. 12. 2026: zkraceni timeoutu odlozeno na pokyn uzivatele

Uzivatel rozhodl pripojovani zatim ponechat. Timeouty, obsluha
preruseni i BIOS zustavaji beze zmen; nerealizovat 3s limit ani EI/HALT.
Bily stav LIST/NLST + abbr/full a predchozi hotove upravy zustavaji.
Dalsi krok: vyckat na dalsi zadani; commit/push dosud nezadan.

## 14. 12. 2026: bezpecnost pripojovani a navrh EI/HALT

Uzivatel uprednostnuje bezpecnost pred okamzitym navratem po 3 s;
pta se na timeout bez smysluplne AT odpovedi a 150x EI/HALT.
Overeno start_ldir DI a prijem pomoci polling rece_byte; neni dolozena
vlastni bezpecna ISR pro toto cekani. 150 period je cca3 s jen pri50Hz;
proste zapnuti preruseni nesmi zavest ROM handler do tohoto behu a HALT
nesmi zastavit prubezne odbavovani UART. Nastaveni timeoutu zatim nezmeneno.
Stavajici parser rozlisuje presne OK/ERROR/busy a ostatni udalosti;
localni cekani je omezene, timeout48 ale spousti obnovu, takze celkova
reakce muze byt delsi. Dale neni bezpecne zamichat pozdni terminalni
odpoved CIPSTART s odpovedmi na prikazy obnovy.
Dalsi krok: pripadny kratky limit vyresit oddelene od synchronizace ESP,
s nezavislym casovanim a bez zmeny BIOSu/prenosovych timeoutu. Prozatim
zadna zmena pripojovani; predchozi bily LIST/NLST a vse ostatni zachovano.

## 14. 12. 2026: bily stav LIST/NLST, timeout k doreseni

Hotovo: poslednich 8 znaku na tretim radku napovedy (LIST/NLST +
abbr/full) ma bily INK. Ostatni klavesy zelene. Oba TAPy sestaveny
bez chyb/varovani; menu test BSD1038/ESX1062 prosel vcetne N/SS+N.
Prirustek +10 B RAM6 na oba DOSy, pevna RAM beze zmen.

Pozadavek na 3s timeout pripojeni zatim NEIMPLEMENTOVAN. Zjisteno:
cipstart_connect -> check_module_answer -> at_wait_event -> ftp_read_byte.
ftp_read_byte pouziva CPU-scaled polling 8/16/32/46 (nikoli hodiny),
error48 navic vede do ftp_recovery_begin s dalsimi AT a reconnectem.
Starsi ESP8266 CIPSTART nema parametr connection timeout (keepalive
neni timeout); prosty kratsi polling muze nechat ESP uprostred prikazu.
Nelze bez mereni tvrdit, ze cely dosavadni pozorovany cas je jen v ESP.
Uzivateli polozena otazka: po 3s rychle hlaseni/navrat mistnich klaves,
ale blokovat dalsi sitove akce do dokonceni odpovedi ESP na pozadi,
nebo zatim ponechat cekani. Odpoved dosud neprisla. Nemenit globalni
prenosove timeouty ani BIOS; pro pripadnou implementaci potreba mereneho
limitu a bezpecneho docteni pozdniho CONNECT/OK/ERROR bez zameny odpovedi.
Dalsi krok: dokoncit domluvu o timeoutu a az pote implementovat zvolene
chovani. Predchozi zmeny zachovany, vse lokalni bez commitu/push.

## 14. 12. 2026: varianta 2 klavesove napovedy zapojena

Na zadost uzivatele implementovana varianta 2 ze zobrazeni klaves.txt.
Tri zelene radky: spojeni/profily; soubory/prenosy; prace s adresarem.
K-help zkraceno na K-hlp, aby za mezerou zustal vpravo osmiznakovy
LISTabbr/LISTfull/NLSTabbr/NLSTfull (sloupce 56..63, nula-based).
Dosavadni tisk na sloupci 55 by prepisoval konec K-help; pozice opravena.
T-strt a CS/SS/T-TAP jsou pouze v BSDOS, v ESXDOS skryte. Bezne
masky dostupnosti prelozeny na nove pozice, bez zmen skutecnych klaves.
NLST nabizi B-filtr podle nazvu, prefix CS/SS pro typ se skryva.

Napoveda pod adresarem posunuta z +22 na +20, ma 44 znaku:
R-Rr 6-Rn 7-MD BR-UD SS/I-find DEL SPC J-jmp
Posunuta i oblast filtru a jeji atributy; pocty maji 20 znaku.
Pred Files odstranena jedna nadbytecna mezera; pocty se nezkracuji.
Testy overuji soubehy ctyrmistnych poctu v mezich bufferu adresare.
Found/Marked a jejich ochrana zustavaji zachovane.
Uzivatelovy sara2.hlp a zobrazeni klaves.txt nezmeneny; sara.hlp doplnen.

Velikost proti predchozimu kroku: RAM6 +0 B oba DOSy, pevna RAM -1 B.
BSD bios_start #A719, ESX #A783; program_page_len #265D/#21A1.
Oba TAPy sestaveny bez chyb/varovani. Test menu BSD1005/ESX1029;
kompletni regrese 82 behu, 1221442 kontrol, 0 chyb.
Log tests/menu-layout2-regression-results.json pouze lokalni.
Dalsi krok: vizualne overit novou napovedu, LIST/NLST pri prepinani,
kontextove skryvani a rozdil BSDOS/ESXDOS. Commit/push stale nezadan.

## 14. 12. 2026: navrh noveho helpu a tri radky klaves

Precteny uzivatelovy sara2.hlp (4675 B) a zobrazeni klaves.txt.
Uzivatel potvrzuje: zelene nabizet pouze pouzitelne klavesy.
Zatim pouze posouzeni, soubory ani program se nemenily. Doporuceni:
varianta 2 sdruzuje spojeni/profily, soubory/prenosy a praci s vypisem;
radky maji 64/59/56 znaku vcetne mezer. Kratky radek pod adresarem
ma nyni limit 42 znaku, pozor na navrzenych 44. V helpu doplnit presny
format [Settings] a klic=hodnota, rozlisit pouhe FTP od platneho vypisu,
vratit vysvetleni Found/Marked a uvodni CS/SS. Zatim nenasazeno jako sara.hlp.
Dalsi krok: domluvit konecnou variantu rozlozeni a pripadne implementovat.
Predchozi lokalni zmeny zachovany; stale bez commitu/push.

## 14. 12. 2026: potvrzeni obecneho pravidla Found/Marked

Uzivatel znovu zduraznil: zavreni dialogu nesmi odstranit Found/Marked.
Overeno, ze spolecna oprava clear_edit_zone je v aktualnim kodu i obou
TAPech z 11.12.; znovu prosly transfer_stats testy 650 kontrol na kazdy DOS.
Bez dalsi zmeny kodu nebo velikosti. Dalsi krok: vizualni overeni na stroji;
pokud mizeni pretrva, zjistit konkretni dialog a zpusob jeho ukonceni.
Vsechny predchozi lokalni zmeny zachovany; stale bez commitu/push.

## 11. 12. 2026: obecne zachovani Found/Marked pri zavreni dialogu

Uzivatel pozaduje zachovani pocitadel obecne, nejen pro I/J/B.
Oprava primo v clear_edit_zone: po vymazani obou vstupnich radku pri
platnem adresari zavola stavajici prn_mark_items. Obnovi Found/Marked
vcetne magenta/cervene; batch_active stale brani prepisu prubehu prenosu.
Navrat A=0/Z zustava zachovan a bankovy most obnovuje puvodni banku.
Tato oprava se tyka klasicke BSDOS/ESXDOS verze, HGFX zatim beze zmen.

Prirustek +11 B pevne RAM, +0 B RAM6. BSD bios_start #A71A,
ESX #A784; program_page_len #265D/#21A1 beze zmen.
Oba finalni TAPy sestaveny bez chyb/varovani. Test transfer_stats650
na kazdy DOS obsahuje realne clear_edit_zone z bank 0/3/6, platny/neplatny
adresar, aktivni/neaktivni prenos a overeni textu i barev pocitadel.
Cela regrese: 82 behu, 1221136 kontrol, 0 chyb.
Log tests/dialog-status-regression-results.json pouze lokalni.
Dalsi krok: vizualne overit I/J/B s ENTER/BREAK a dalsi dialogy pri
aktivnich Found/Marked. Vse stale lokalni, commit/push nezadan.

## 11. 12. 2026: J-go v napovede opet zelene

Na zadost uzivatele odstraneno zvlastni zlute barveni napovedy J-go.
Vstupni dialog J zustava zluty, napoveda je zelena jako ostatni klavesy.
Oba TAPy sestaveny bez chyb/varovani, menu test BSD852/ESX876 prosel.
Uspora 8 B RAM6 na oba DOSy, pevna RAM beze zmen.
Dalsi krok: vizualni overeni. Zmeny stale lokalni, bez commitu/push.

## 11. 12. 2026: oprava prebarvovani Found/Marked editorem

Hotovo lokalne: input_colour_rows barvi pouze levou pulku vyzvy
(#5AC0..#5ACF) a druhy vstupni radek (#5AE0..#5AFF).
Prava polovina s Found/Marked (#5AD0..#5ADF) se nemeni ani pri
otevreni, ani pri zavreni editoru. Plati pro filtr, FIND i J.
Vyzva filtru zkracena na "Filter (*, ?), empty=off:", aby ani text
nezasahoval do pocitadel; BREAK funguje jako predtim.

Oba TAPy sestaveny bez chyb/varovani. Testy filter153 a find_input2010
na kazdy DOS bez chyb; zahrnuji magenta/cervene atributy Found/Marked
behem zadavani a po potvrzeni, zruseni i prazdnem vstupu.
Oproti predchozimu kroku RAM6 -7 B diky kratsi vyzve, pevna RAM +0 B.
BSD program_page_len #2665, ESX #21A9; bios_start #A70F/#A779 beze zmen.
Dalsi krok: vizualne overit filtr pri existujicim Found/Marked.
Predchozi zmeny zachovany; stale bez commitu/push.

## 11. 12. 2026: barevne zadavani FIND a filtru (lokalne)

Hotovo: vyzva i vstupni radek FIND magenta, filtr a J zlute, cerny PAPER.
Sdileny wrapper input_colour_bank v RAM6 vola puvodni editor; po ENTER,
BREAK i prazdnem vstupu vraci oba radky na beznou bilou. Zachovava
AF/BC/DE/HL vysledku editoru, limit 63 pro FIND, 31 pro filtr a 5 pro J. Take napoveda J-go je zluta.
Found/Marked se dal obnovuji puvodnimi rutinami po akci. Ostatni vstupy
se nemeni. Help aktualizovan, predchozi lokalni zmeny zachovany.

Prirustek proti predchozimu kroku: +44 B RAM6 na oba DOSy, +0 B pevne.
BSD program_page_len #2640 -> #266C, ESX #2184 -> #21B0;
bios_start stale #A70F / #A779. Oba TAP buildy bez chyb/varovani.
Testy find_input 2010, filter 145, item_position 54175 na kazdy DOS;
menu BSD873/ESX897. Filter vcetne barev pri
editaci a obnoveni po potvrzeni/zruseni/prazdnem vstupu prosly oba DOSy.
Plna regrese nebyla pro tuto drobnou upravu opakovana.
Dalsi krok: vizualne overit I, B a J, take BREAK a navazujici bezny dialog.
Commit/push zatim nezadan; vsechny dosavadni zmeny stale lokalni.

## 11. 12. 2026: globalni A/W v CFG, Save App vyrazeno (lokalne)

Uzivatel schvalil presun pouze A/W do CFG. Save App nema jit pouzit,
ale zdroje maji zustat pro obnoveni; ostatni rucni volby zustavaji.
Hotovo: zacatek sara.cfg ma [Settings], Autoconnect=1, KeepWifi=1.
Hodnoty 0/1; sekce pred profily, plati globalne. Presne nazvy klicu,
bez komentaru na stejnem radku. Stare CFG bez sekce ponecha stavajici
volby. Chybne/chybejici hodnoty se ignoruji. Profilove radky se za
settings nepovazuji. G/S/A/D zachovaji uvodni sekci beze zmen.
Volby se nactou jednou pri startu i pri zive relaci, jeji profil se
neprepise; jen bez relace se aplikuje Default=1. Settings se edituji
v CFG, ne pres A/W na hlavni obrazovce. Obnova po chybe take predava
rezim bez relace a zachovava jednorazovy startup_cfg_pending.

V-Save App a oba INCLUDE jsou zakomentovane; save_app_io.asm,
save_app_bank.asm i puvodni testy zustavaji pro pripadne obnoveni.
Ostatni klavesove funkce vcetne LIST/NLST a TAP prepinacu zustaly.
A/W/V odstraneny z napovedy a jeji pozice upraveny. Help aktualizovan.
BIOS nezmenen. Zachovany vsechny predchozi lokalni barevne upravy.

Uspora proti uzivatelem overene verzi ze zacatku tohoto kroku:
BSD: pevna RAM -181 B (bios_start #A7C4 -> #A70F), RAM6 -155 B
(program_page_len #26DB -> #2640), celkem -336 B.
ESX: pevna RAM -196 B (#A83D -> #A779), RAM6 -210 B
(#2256 -> #2184), celkem -406 B. Uz zahrnuje novy parser CFG.
TAP hlavni blok ma pevnou velikost, proto TAP soubory zmenseny pouze
o RAM6: BSD 34722 -> 34567 B, ESX 33565 -> 33355 B.

Overeni: oba buildy bez chyb/varovani; kompletni regrese 82 behu,
1219802 kontrol, 0 chyb. Nove testy settings: presne booleany, CR/LF,
stare CFG, ochrana ostatnich bitu/profilu, start offline i online;
editace S/A/D zachova settings. Lokalni log tests/cfg-settings-regression-results.json.
Dalsi krok: uzivatel zkusi Autoconnect=0/1 a KeepWifi=0/1 (vypnuti
jen na prepinatelnem MB modulu), vcetne zive relace, a overi ze V jiz
nic neuklada. Pouzit oba aktualni LOADER TAPy a upraveny CFG.
Commit/push zatim nebyl zadan. Diagnosticke logy necommitovat.

## 11. 12. 2026: zlute statistiky a oprava mizeni Found/Marked

Hotovo lokalne, zatim bez commitu/push: Dirs/Files (take Items v NLST)
a poradi polozky vpravo na radku File/Start jsou zlute. Predchozi paleta
zachovana. BSDOS tap_options_show po FIND mazal oba editacni radky;
po vykresleni TAP napovedy nyni pri platnem adresari obnovi Found/Marked.
Guard batch_active zustava zachovan; opakovany idle nic neprekresluje.
Pricina je dolozena kodem i novym testem navratu do BSD klavesove smycky.

Prirustek tohoto kroku: BSD +25 B RAM6, ESX +18 B RAM6, pevna RAM +0 B.
Celkem proti fcc7ff6: BSD +78 B (#268D -> #26DB), ESX +71 B
(#220F -> #2256). bios_start beze zmen (#A7C4 / #A83D).
Oba TAPy sestaveny bez chyb/varovani. Testy: tap_options BSD331,
menu BSD921/ESX945, item_position 54175 na kazdy DOS bez chyb.
Test menu overuje zlute statistiky i poradi; test TAP obnoveni obou
pocitadel a jejich zachovani pri dalsim idle. BIOS nezmenen.
Dalsi krok: vizualne overit oba zlute udaje a Found/Marked po I/SS+I
zejmena na BSDOS. Commit/push az na pokyn uzivatele.

## 11. 12. 2026: sjednoceni barev hlavni obrazovky (lokalne, necommitnuto)

Hotovo: I/SS+I maji magenta bod, Wi-Fi cyan bod; radky 3-7 cyan,
ovladani na radcich 18-22 zelene, prava cast radku 17 zelena/zluta.
FILTER je zluty jen pri ucinnem filtru; vypnuty, LIST full nebo NLST
s pouhym typovym filtrem nezustava zluty. Found magenta / Marked cervene
beze zmen. Texty DEFB nemaji barevne ridici bajty: atributy se vyplnuji
existujici rutinou find_status_bank.colour, nova obsluha pouze v RAM6.
Pro budouci HGFX se zvoli vlastni vykresleni/paleta; tuto verzi nemenime.

Velikost proti fcc7ff6: +0 B pod #C000, +53 B RAM6 na oba DOSy.
BSD program_page_len #268D -> #26C2, bios_start stale #A7C4;
ESX program_page_len #220F -> #2244, bios_start stale #A83D.
Oba finalni TAPy sestaveny bez chyb/varovani. Overeny testy menu (vcetne
prechodu aktivni/vypnuty/pozastaveny filtr), filter, transfer_stats,
find_input na obou DOSech; git diff --check bez chyb. BIOS nezmenen.
Help aktualizovan. Plna regrese nebyla pro tuto barevnou upravu opakovana.
Dalsi krok: uzivatel vizualne overi SARA_BSDOS_LOADER.tap nebo
SARA_ESX_LOADER.tap v emulu/na realnem stroji. Commit/push az na pokyn.

## 10. 12. 2026: schvaleny commit a push Found/Marked

Uzivatel potvrdil vzhled magenty a pozadal commit s popisem a push.
Tento checkpoint patri publikovanemu kroku ve vetvi fix-ftp-directory;
po push overit shodu remote HEAD. Obsah: oddelena pocitadla Found/Marked
vpravo na predposlednim radku, magenta pro I a cervena pro SPACE,
spolecny vyber pro D/DELETE, barvy pouze aktivnich udaju, zluty bod I/SS+I,
help, testy a oba hotove TAPy. Diagnosticke logy zustavaji lokalni.
Overeni: plna regrese80 behu/1220708 kontrol bez chyb pred zmenou barvy;
po zmene magenty filter137,bulk_download974,transfer_stats623 kontrol
na kazdy DOS bez chyb. Oba finalni buildy bez chyb/varovani.
Proti predchozimu commitu7feb84e +29B pevne RAM/+116B RAM6.
Dalsi plan: reorganizace klavesove napovedy do3 radku; mozne presuny
zridka menenych voleb do CFG zatim pouze navrh, neimplementovano.

## 10. 12. 2026: Found magenta misto zlute kvuli bilemu kurzoru

Uzivatel schvalil magentu pro polozky oznacene I a text Found.
mark_origin_colour nyni OR1: normalni ink3, kurzor59 (bily PAPER/ink3).
Found status ink3; neaktivni pole stale bezne7, Marked cervene2 jen pri
nenulovem poctu. Zluty bod hledani/filtru55 beze zmeny. Help aktualizovan.
Cena0B: obe adresy BIOSu i delky RAM6 stejne jako v predchozim checkpointu.
Oba TAPy sestaveny bez chyby/varovani. Testy filter137,bulk_download974,
transfer_stats623 kontrol na KAZDY DOS prosly. Overuji smiseny vyber,
barvy kurzoru pri prubeznem odznacovani a aktivni/neaktivni barvy udaju.
Dalsi krok: uzivatel otestuje citelnost magenty pri prejezdu kurzorem.
Bez noveho commitu/pushe, posledni publikovany commit zustava7feb84e.

## 10. 12. 2026: Found/Marked a barvy puvodu oznaceni

DOHODA: bit0 zustava spolecny vyber pro D i DELETE. I oznaci vsechny shody
zlute (bit2=puvod FIND), SPACE odznaci nebo oznaci cervene (bit2 smaze).
SS+I nadale hleda podle textu, ne podle znacek; nezasahuje do vyberu.
CS+M oznaci rucne/cervene; SS+M odznaci vse. D/uspesne mazani i skryti
filtrem odstrani bit0 i bit2. Obnova kurzoru a atributu respektuje zlute
polozky take behem davkoveho downloadu. Bit1 stale skryti filtrem.

Uzivatel odmitl vyhradit treti radek napovedy a urcil PREDPOSLEDNI radek,
zarovnani vpravo. Found ma pole sloupce32..49, Marked50..63 na radku22
(index od0, #1600). Marked je celkovy pocet bit0, tedy zlute+cervene.
Found po provedeni hledani zluty, jinak skryty/bez zvyrazneni. Marked
cerveny pouze pri nenulovem poctu; Marked0 beznou barvou. Batch transfer
ma prednost: find_status_bank pri batch_active nic nekresli, zustava
puvodni progress. Klavesova napoveda na tretim radku zustava zachovana.

HOTOVO v ASM, HLP a testech. Navic proti stavu se zlutym bodem:
+29B pevne RAM a +100B RAM6 (vcetne uspory1B v batch kurzoru).
Proti HEAD7feb84e vcetne bodu: +29B pevne/+116B RAM6.
BSD bios_start#A7C4 RAM6#268D, ESX#A83D RAM6#220F.
Buildy bez chyb/varovani. Testy: I a SPACE puvod/znacky/barvy, SS+I
nezmeneny pocet shod, mark/unmark all, smiseny download pres4banky,
zarovnani maximalnich hodnot65535, aktivni/neaktivni barvy a priorita batch.
Plna regrese HOTOVA:80 behu/1220708 kontrol/0 chyb; log tests/found-marked-regression-results.json lokalni.
Dalsi krok: vyzkouset I, SPACE odznacit/znovu oznacit, oznacit soubor mimo
shody, SS+I, D se smisenym vyberem. Overit Found/Marked na predposlednim
radku. Zadny commit ani push neproveden.

## 10. 12. 2026: zluty bod take pri I / SS+I

Uzivatel potvrdil SPACE meni barvu i posouva kurzor. Vysvetleno: SS+I
hleda podle textu, nikoli oznaceni; 1/11 je poradi shody/pocet shod,
rucni oznaceni ho nemeni. Pocet oznacenych neni pri platnem FIND videt;
chovani hledani ani pocitadel zatim nemenit bez dalsi domluvy.
Na zadost pridan zluty atribut55 na23295 i pro I a SS+I, shodny s filtrem.
I rozsviti az po prijeti dotazu, find_completed_bank zhasne i bez shod.
SS+I sviti po dobu find_next_run vcetne recount a zhasne pri navratu.
BREAK/prazdny dotaz indikator nerozsveci. +16B pouze RAM6, pevna RAM0B.
Oba TAPy sestaveny bez chyby/varovani; find_input1386 kontrol na kazdy DOS OK.
BSD RAM6#2629, ESX#21AB; bios_start nezmenen #A7A7/#A820.
Dalsi krok: vyzkouset I s/bez shod a SS+I (u rychle shody jen problikne).
Bez commit/push. Predchozi publikovany commit7feb84e je na origin/fix-ftp-directory.

## 9. 12. 2026: zaverecny checkpoint pred zavrenim notebooku

Uzivatel potvrdil fungovani helpu v RAM4 a vyslovne pozadal commit+push
vsech hotovych zmen s popisem. Cil: origin/fix-ftp-directory v repozitari
https://github.com/milan-stava/Sarah_128 (main zatim zustava starsi).
Tento checkpoint je soucast zaverecneho commitu; po push overit remote HEAD.

Obsah kroku: davkovy download primo z oznacenych zaznamu bez seznamu ve
VRAM, statistiky souboru/bajtu/procent (NLST bez extra SIZE), prubezne
odznacovani na aktualni obrazovce, dva prazdne radky pred profilem v CFG,
kontextova klavesova napoveda, help v RAM4 s limitem16384B, oba DOS TAPy,
aktualni sara.hlp a odpovidajici testy. BIOS nezmenen. Diagnosticke logy
zustavaji lokalni a nejsou soucasti commitu.
Overeni: oba buildy bez chyb/varovani; posledni plna regrese80 behu,
1208268 kontrol,0 chyb. Uzivatel potvrdil K/help funguje; automaticke
kontroly nejsou nahradou vsech testu prenosu na realnem stroji.

ZITRA: uzivatel navrhne rozdeleni klavesove napovedy do3 radku po64 znacich.
Domluva: uzivatelsky staci zakladni skupina a adresarova skupina; technicky
ponechat rozliseni prihlaseni a nacteni adresare (R musi jit i po chybe LIST).
Soucasny kod stale rozlisuje dostupnost FTP a adresare; preorganizovani
radku ani presun voleb do CFG zatim nebyly implementovany.
Kandidati do CFG: A/AutoConnect, W/WiFiOnExit, DeleteTap/RunTap; vychozi
LIST/NLST a abbr/full lze zvazit, runtime prepinani ma smysl ponechat.
Pred dalsi praci precist tento checkpoint a aktualni diff.

## 9. 12. 2026: help presunut do RAM4, CFG ponechano v RAM6

Uzivatel hlasi6384B help, limit byl BSD5085/ESX6256B kvuli sdilenemu
workspace CFG. Schvalil presun pouze helpu do RAM4, nikoli CFG.
HOTOVO: help_bank overi 1..16384B, help_read v pevne RAM mapuje4 a pouzije
stavajici load_file (BSD) / F_READ na otevrenem handle (ESX). Navrat do6
pres existujici text_receive.return. ESX kontroluje kratke cteni a zavre
handle i pri chybach nebo neplatne velikosti. Zadny terminator za16KB,
prohlizec ma presnou text_length. text_local_base=0 vyuzije existujici
text_fill cache/RAM4. CFG parser/editor ani adresarove banky se nemenily.
Help a audit aktualizovany; dalsi kontrola velikosti distribuovaneho helpu
je soucast testu local_help. Testuje se i presnych16KB a odmitnuti16385B.
Cena tohoto kroku: BSD +14B pevne RAM/+22B RAM6; ESX +20B/+43B.
BSD bios_start#A7A7, RAM6#2619; ESX bios_start#A820, RAM6#219B.
Oba buildy bez chyb/varovani. local_help45+37+45+37 kontrol OK;
esxdos_local_io344759 kontrol OK (vcetne hranic, missing/read/short/close).
Plna regrese80 behu/1208268 kontrol/0 chyb; log tests/help-bank4-regression-results.json lokalni.
Dalsi krok: uzivatel nacte novou TAP, ponecha sara.hlp na stejnem disku,
K -> prolistovat -> BREAK, overit navrat k puvodnimu adresari; G musi dal
normalne cist CFG. Zadny commit/push neproveden.

## 9. 12. 2026: kontextova klavesova napoveda (rozlozeni zatim puvodni)

Uzivatel pozadal overit sara.hlp a zobrazovat jen platne klavesy; nasledne
chce preorganizovat napovedu do tri plnych radku. Doplnene podminky v help.
HLP obsahuje hlavni klavesy i CFG/zalozky/filtry/FIND/text/TAP/input/upload.
V menu_bank.asm nove masky: FTP dle ftp_ready, adresar jen FTP+platna
cache, filtr dle filter_supported, T-start pouze BSD, W pouze MB modul
s podporou vypnuti, C dle ftp_control_ready. Lokalni G/K/CS+U a nastaveni
zustavaji. Menime nabidku na obrazovce, ne mapovani klaves; lokalni prace
s cache zustava technicky mozna i offline, pouze se nenabizi.
Idle c19 porovna dostupnost a prekresli menu jen pri zmene. Zadny FTP
prikaz navic, mapovani bank se obnovuje. Prvnich3 radku texty/pozice se
zatim nemenily; puvodni sdileni tretiho radku s LIST/FIND zustava pro
nasledujici reorganizaci. Pri obnoveni menu se znovu tisknou stavove udaje.
Oblast adresarove napovedy se nejprve vycisti (vcetne stareho filtru).
Oba TAP buildy bez chyb/varovani. Test menu717BSD/741ESX kontrol OK,
vcetne odpojeni, stale cache, navratu menu, full/NLST a obnovy banky.
Sitove testy idle/action_guards mockuji jen novy UI dispatch19; samotne
vykreslovani a jeho idle cache pokryva menu.test.js. Plna regrese hotova:
80 behu / 1207802 kontrol / 0 chyb (context-menu-regression-results.json).
Cena tohoto kroku: +10B pod#C000, RAM6 +193B BSD / +191B ESX.
BSD bios_start#A799, RAM6#2603; ESX bios_start#A80C, RAM6#2170.

NAVRH (uzivatel zatim neschvalil implementaci): presunout do CFG
AutoConnect(A), WiFiOnExit(W), DeleteTap/RunTap(SS/CS+T); pripadne vychozi
LIST/NLST a abbr/full, ale jejich runtime prepinani ponechat. H/E/P
zvazit az bude pohodlna editace vsech prihlasovacich udaju pres G.
Nove CFG klice ani odstraneni klaves v tomto kroku neimplementovany.
Dalsi krok: uzivatel otestuje napovedu offline/online,
pak se domluvit na presunu voleb do CFG a usporadani spodnich3 radku.
Bez commit/push; vsechny predchozi lokalni zmeny zachovany.

## 9. 12. 2026: dva prazdne radky pred ulozenym profilem; GitHub overen

Uzivatel hlasi profil nalepeny za predchozi. A uz melo oddelovac3xCRLF,
S pouzivalo jen kratke zahlavi. S i A ted sdili cfg_add_header a orezani
predchazejicich EOL pres cfg_trim_eol (s kontrolou zacatku bufferu).
Opakovane S nepridava dalsi prazdne radky pred profil. D nemeni existujici
oddelovac. +11B RAM6, zadna zmena pevne RAM. Oba loadery sestaveny bez
chyb/varovani. cfg_edit158 kontrol na kazdy DOS: A ruzne EOL, S ruzne EOL,
opakovane S a nasledne D, zachovani ostatnich profilu a chybove vetve OK.
Dalsi krok: uzivatel ulozi posledni profil pres G/S a overi dva prazdne
radky pred Default. Existujici CFG na disku se bez ulozeni automaticky nemeni.

Na dotaz uzivatele overeno git ls-remote --heads origin:
https://github.com/milan-stava/Sarah_128.git
fix-ftp-directory =859ba852d2747d9be12b4312f7bcfe2e6bd894f3 (7.12.2026),
main =1ccdeb6cdc2126fbf9713a3ad4f81622b4908803 (starsi stav).
Zmeny downloadu/statistik/odznacovani i tato CFG oprava stale lokalni,
necommitnute/nepushnute. Zadost o overeni GitHubu neni zadosti o push/merge.

## 7. 12. 2026: prubezne odznacovani na aktualni obrazovce

Na zadost uzivatele se po kazdem uspesnem souboru obnovi atributy aktualni
stranky adresare. Jmena/bitmapa se netisknou znovu, zadny FTP LIST.
batch_completed vola novy6B pevny most batch_refresh_attrs, ktery pouzije
print_page_attrs (zachova iterator i kurzor) a vrati mapovani do RAM6.
RAM6 pak obnovi kurzor podle barvy jeho skutecneho viditelneho radku,
nikoli podle prave stahovane polozky. Zbytek obsluhy je puvodni.
Zmena +6B pod#C000 a +18B RAM6; souhrnne proti HEAD +73B/+705B.
BSD bios_start#A78F, RAM6#2537; ESX bios_start#A802, RAM6#20A6.
Obe TAP znovu sestaveny bez chyby/varovani. Test bulk_download rozsireny
na kontrolu vsech viditelnych atributu a kurzoru pred dalsim souborem,
obnovy iteratoru a refresh jen po uspechu:961 kontrol na kazdy DOS OK.
transfer_stats607 kontrol na kazdy DOS take OK. Bitmapa zustava nedotcena.
Pro32bitovy prevod z textu se pouziva puvodni ConvRStr32; novy prevodnik
nevznikl, jen kontrola rozsahu a soucet (potvrzeno uzivateli).
Dalsi krok: vyzkouset oznaceni vice viditelnych souboru, D, sledovat
prubezne mizeni oznaceni; take polozky mimo obrazovku a B pri dalsim souboru.
Na realnem stroji zatim neovereno. Bez commit/push.

## 7. 12. 2026: davkovy download bez VRAM + souhrn, pripraveno k testu

DOHODA: neukladat seznam jmen ani indexu; brat oznacene polozky primo
z adresarovych bank. Zachovat odecitani bajtu aktualniho souboru.
Uzivatel nakonec schvalil take poradi souboru a celkove bajty/procenta,
ale pouze z udaju dostupnych bez dalsich FTP prikazu. Maximum do RAM6.

HOTOVO (lokalni, zatim BEZ commit/push):
- Odstraneny ldir_names/take_names a seznam ve VRAM #4800. Pruchod primo
  bankami0/1/3/7, downloader nadale pouziva banku4. Bez dodatecneho LIST.
- Uspech odznaci soubor, chyba/B zastavi davku a zbytek zustava oznacen.
  Adresare a skryte polozky se nestahuji. Jmeno nad255B zastavi davku.
- Po navratu se obnovi pozice a jen atributy oznaceni/kurzor. Normalne
  se bitmapa adresare nemaze. Diagnosticky TX vypis ji sam prepisuje,
  proto jen v tomto rezimu zustava prekresleni z cache.
- transfer_stats_bank.asm: prechod oznacenych polozek, plny32bitovy
  soucet velikosti z LIST-abbr (puvodni gfn_file_length je jen16bit).
  NLST ukazuje jen Batch:1/11. Neplatna velikost/preteceni souctu skryje
  bajty/procenta. Zadny novy SIZE: jednotlive downloady maji svuj puvodni.
- Druhy editacni radek: Batch: 1/11 10234/256000 3%. Puvodni zbyvajici
  bajty souboru zustavaji na prvnim radku. Aktualizace po ulozeni bufferu.
  Souhrn pri dokonceni ceka se stavajicim Transfer OK/Error na klavesu.
  100% az po uspesnem uzavreni vsech souboru, predtim nejvyse99%.
  Pri abortu konecny souhrn zahrnuje jen uspesne dokoncene soubory.
- transfer_percent je obecna rutina pro dva32bitove vstupy, bez
  pretekajiciho nasobeni; lze pouzit i pro upload. UI uploadu se nemenilo.
- Stav davky se pri navratu do klavesnicove smycky resetuje i po recovery.
- BIOS beze zmeny; sara.hlp doplnena.

VELIKOST proti HEAD859ba85, shodne pro oba DOSy:
+67B pevne RAM pod #C000, +687B RAM6 (vcetne dat a dispatch), celkem754B.
BSD bios_start #A789 (drive #A746), banka6 #2525 (drive #2276).
ESX bios_start #A7FC (drive #A7B9), banka6 #2094 (drive #1DE5).
CFG kapacita BSD5307B, ESX6476B; ASSERT pro4097B update stale splnen.

OVERENI: oba finalni buildy bez chyb/varovani. Plna regrese pred poslednim
presunem instrukci do RAM6:80 behu/1204739 kontrol/0 chyb. Po presunu:
bulk_download52 a transfer_stats607 kontrol NA KAZDY DOS proslo.
Pokryto:4bankovy adresar, seznam jmen nad puvodni2KB limit, bitmapa VRAM
nedotcena, obnova kurzoru, abort, NLST, skryte oznaceni, velikosti nad64KB,
32bitove preteceni,600 dvojic pro procenta,finalni100%,nulove soubory.
Testovaci CPU doplnen o ADC A,r/(HL), pouzite procentni rutinou.
Log tests/bulk-stats-regression-results.json je lokalni, necommitovat.

DALSI KROK: uzivatel otestuje nove SARA_ESX_LOADER.tap/SARA_BSDOS_LOADER.tap:
LIST oznacit vice souboru (i nad64KB), D, zkontrolovat souhrn, pak B
uprostred dalsi davky a zachovane oznaceni/pozici. Opakovat NLST: jen
poradi, bez celkovych bajtu/procent. Overit skutecne soubory na disku.
Na realnem stroji zatim neovereno. Commit/push az na zadost uzivatele.

## 7. 12. 2026: WHATS NEW overeno uzivatelem, schvalen commit a push

Uzivatel potvrdil "funguje" a vyslovne pozadal commit+push s popisem.
Publikovany krok obsahuje WHATS NEW parser/prohlizec, napovedu, serverovy
vzor, testy a oba hotove TAP loadery. Predchozi automaticke overeni:
76 behu/1203427 kontrol bez chyb + update1009 kontrol na kazdy DOS.
Cena53B RAM6 +24B pevne RAM. Diagnosticke logy nezahrnovat do commitu.
VERSION.TXT je zachovany testovaci priklad2.1 pro TAP20; neni dokladem
vydani binarky2.1 (program zustava2.0). Server se touto operaci nemeni.
Dalsi plan: reorganizace spodnich3x64 znaku a sjednoceni ovladani;
Next zatim neni implementovan. Podrobnosti provedeneho rozsireni nize.

## 7. 12. 2026: WHATS NEW pres stavajici textovy prohlizec

Predchozi opravy commit/push HOTOVE: e433491dbbd7e5de4a40dc7dfe05493c2f994b51,
fix-ftp-directory; shoda s remote overena. Nove WHATS NEW neni commitnute.
HOTOVO: parser podporuje stary format verze+3TAP i novy:
verze, prazdny radek, WHATS NEW a neprázdné radky textu, prazdny radek,
ESX TAP, BSD TAP, NEXT TAP. Prvni prazdny radek ukonci poznamky.
Radky do63 tisknutelnych ASCII znaku; CRLF/LF/CR; zadny BOM.
Prefix zvetsen512->4096B: cely nejnovejsi blok se musi vejit, historie za
nim muze byt delsi. Pouziva RAM4 a existujici CFG scratchRAM6, zadny novy
buffer. ASSERT chrani cfg_capacity >=4097.
Parser pracuje s kopii vRAM6, originalni text vRAM4 si zachova CR/LF.
Pri novejsi verzi se zobrazi verze a poznamky pres text_browse (bez TAP
radku a historie). Left/Right stranky, BREAK navrat; obnova obrazovky,
potom Download Y/N. Stejna/starsi verze bez prohlizece jako dosud.
Kratky pevny most update_show_notes obnovi obrazovku/adresar a mapovani6.
Cena proti e433491: +53B RAM6 a+24B pevna RAM (77B celkem), obe varianty.
Aktualni dva root TAP loadery sestaveny bez chyby/varovani.
OVERENI: plna regrese76 behu/1203427 kontrol/0 chyb; pote jeste test
serveroveho vzoru: update1009 kontrol na DOS proslo. Testy pokryvaji
stary/novy format, vsechny EOL, >512B poznamky, chybejici oddelovac,
prilis dlouhy blok, navrat mapovani, spravnou TAP i odmitnuti downloadu.
Log tests/update-notes-regression-results.json zustava lokalni.
Vzorek VERSION.TXT zachovava uzivatelovu testovaci2.1 s nazvy20, pridan
odstavec WHATS NEW. Na server se nic nenahravalo. README a help upraveny.
Dalsi krok: uzivatel nahraje vzor TXT a novou TAP Sary; CS+U musi zobrazit
poznamky, po BREAK nabidnout download. Nove rozsireni zatim bez commit/push.

## 7. 12. 2026: oddeleny commit oprav pred WHATS NEW

Uzivatel vyslovne schvalil nejprve commit a push oprav od f68d7fc:
+3B cisteni parametru updatu, -5B kontrola relace zalozek/sdileni loginu,
+2B osetreni presne plneho download bufferu. Overeni76 behu/1202023 kontrol
bez chyb viz predchozi checkpoint. Realny retest zatim nepotvrzen.
Uzivatelovu testovaci VERSION.TXT2.1 s nazvy20 ponechat lokalne, nepublikovat
jako skutecne vydani2.1. Diagnosticke logy take mimo commit.
Potom implementovat WHATS NEW po verzi a prazdnem radku, oddelene prazdnym
radkem od tri nazvu TAP, vyuzit text_browse a hlavne RAM6. Zachovat stary
format pro kompatibilitu. Nove zmeny WHATS NEW zatim neprovedeny.

## 5. 12. 2026: LMN terminal odhalil nulovy pozadavek pri plnem bufferu

Uzivatel zada cteni terminalu a pricinu nulovych downloadu v emulatoru.
Read-only UIAutomation FromHandle pro elementemu2.83, PID23340,
MainWindow7734994; terminaly jsou potomci hlavniho Qt okna. Nutna eskalace
mimo sandbox pro pristup k desktopu. TextPattern.GetText, PASS redigovano.
Lokalni necommitovane zaznamy tests/lmn-download-current.json a
lmn-current-windows.json (druhy vznikl prazdnym sandboxovym pokusem).

DOKAZ v zachycene historii TX/RX: RETR bad_demo.tap, osm datovych cteni
po2048B (=16384), pak AT+CIPRECVDATA=1,0, RX ERROR, CIPCLOSE=5 a recovery.
Kod fdf5 rozlisoval jen portion_len < chunk. Pri rovnosti naplnil buffer,
ale neulozil ho; dalsi iterace pozadala o0B. Pred prvnim zapisem na disk
pak muze zustat zalozeny soubor0B. Neni to chyba specificka jen pro LMN.
OPRAVA: jr z,fdf4 vedle jr c,fdf4 -> rovnost prijme posledni blok a rovnou
save_into_file. +2B pevne RAM, banka6 beze zmeny, BIOS/timeouts nezmeneny.
Novy test download_buffer na starem buildu reprodukoval0B request;
po oprave768 kontrol na DOS pro ruzne delky/chunky a zapis vsech dat.
Oba buildy bez chyb/varovani. Plna regrese76 behu,1202023 kontrol,0 chyb.
Lokalni log tests/download-buffer-regression-results.json.
Tato stopa vysvetluje konkretni vetsi TAP, neprokazuje pricinu vsech
uzivatelem hlasenych nulovych souboru (napr. mensich nez buffer).
Dalsi krok: uzivatel nacte novy ESX loader a zopakuje bad_demo.tap,
overit nenulovy soubor i obsah a ze po2048 blocich uz neni zadost0B.
Uzivatel dostal async vyzvu otevrit terminaly/zopakovat download; odpoved
zatim nedorazila, analyzovana byla jiz dostupna historie. Bez commit/push.

## 4. 12. 2026: relace pred aktivaci zalozky

Uzivatel hlasi Bookmark path unavailable pri primem skoku do zalozky
jineho profilu; nejprve je nutne overit prihlaseni do spravne relace.
Nalezena slabina: bm_same_settings porovnavalo jen profil se snapshotem
nastaveni pri otevreni G. Po CS+U zustava nastaveni, ale server je jiny.
OPRAVA v RAM6: porovnat take current_host s Host (povoleno :port v Host),
pri shode overit zive prihlaseni pres get_status_ftp pred CWD. Jinak
nejprve normalni pripojeni a USER/PASS, stav overit, potom CWD.
Stejna kontrola hosta brani pridani PWD nespravneho serveru do profilu.
Sdileno ftp_auth_values misto duplicitniho USER/PASS: tato oprava RAM6
celkem usetrila5B na DOS, pevna RAM nezmenena. Vcetne predchozi +3B opravy
updatu je proti f68d7fc RAM6 -2B na DOS.
Oba buildy bez chyb/varovani; bookmarks115 kontrol na DOS proslo:
jiny zivy host, zanikle prihlaseni, port v Host, selhani loginu, PWD.
Plna regrese:74 behu,1200487 kontrol,0 chyb.
Lokalni log tests/bookmark-session-regression-results.json.
Dalsi krok: realne CS+U, potom G -> puvodni profil -> B -> zalozka;
ocekavat pripojeni/login pred CWD a seznamem. Otestovat i samotny update.
Uzivatelova VERSION.TXT2.1 zustava zachovana. Bez commitu/pushe.

## 4. 12. 2026: oprava pripravy parametru downloadu CS+U

Uzivatel na realnem stroji: po Download Y zmizi prompt, asi20s cekani,
nic se nestahne. Zada standardni downloader; ten uz je volan pres aft3.
Nalezena a testem reprodukovana chyba v update_prepare_name: po text_fill
obsahuje INPBUFF stara data. Update zapsal cestu a nulu, ale nevycistil
zbytek. input_l_count standardniho FTP builderu pocita od konce256B,
takze CRLF pripojil az za stara data, za vlozenou nulou. Odesilany prikaz
pak mohl postradat ukonceni CRLF. To vysvetluje cekani, ale realny retest
musi potvrdit, zda je to cela pricina. Nulovy soubor z emulu neni timto
samostatne diagnostikovan.
OPRAVA: call clear_inp_buf pred slozenim cesty, stejne jako fdfd2.
Pouze +3B RAM6, zadna nova rutina ani zmena downloaderu/timeoutu/BIOS.
Test se spinavym bufferem pred opravou selhal; po oprave update306 kontrol
na DOS proslo, vcetne skutecneho send_ftp_command a presneho SIZE+CRLF.
Oba loadery sestaveny bez chyby/varovani. Plna regrese neopakovana.
Uzivatelova zmena update-server/VERSION.TXT na2.1 zachovana.
Dalsi krok: zkusit nove TAP a CS+U -> Y na realnem stroji, overit ulozeni.
Bez noveho commitu/pushe (posledni publikovany f68d7fc).

## 4. 12. 2026: uzavreni rucniho updatu v2.0 pro commit a push

Uzivatel schvalil commit a push na fix-ftp-directory s popisem zmen.
Finalni obsah: CS+U, VERSION.TXT, sdilene prihlaseni/prenos, ciselne verze,
vlastni nazev pro BSDOS/ESXDOS, cekani na klavesu a automaticky reread.
Zaverecna regrese:74 behu,1200453 kontrol,0 chyb.
Log tests/update-final-regression-results.json zustava lokalni, stejne
jako ostatni diagnosticke JSON/LMN logy. Oba platne TAP loadery zahrnuty.
Predchozi poznamky "bez commitu/pushe" popisuji historicke kroky.
Dalsi krok po publikovani: realny test stazeni, velikosti a obsahu TAP.
Nulova delka souboru v LMN je stale nevyresena, odlozena dle uzivatele;
netvrdit, ze uspesne ulozeni na realnem stroji uz bylo overeno.
Next zustava budouci port, treti radek manifestu jen rezervovan.

## 4. 12. 2026: mistni nazev updatu z VERSION.TXT

Dohoda: SARA20ES.TAP / SARA20BS.TAP / SARA20NX.TAP. Next zatim neni
podporovan, treti radek je jen rezerva. Serverove TXT/TAP prejmenuje uzivatel.
HOTOVO: prvni radek souboru po verzi vybira ESXDOS, druhy BSDOS jako drive.
ESXDOS mistni exp_name prevezme cele jmeno s nulou; BSDOS zaklad bez
posledni .TAP, doplneny mezerami na10B. Vzdalena cesta zustane cela.
Jmeno overene nejvyse12 znaku kvuli 13B ESXDOS bufferu; koncova .TAP
povinna. Odstranene pevne SARAUPD nazvy. Next sestaveni nevytvoreno.
Aktualizovan mistni vzor manifestu, README a help; server nemenim.
Oba loadery sestaveny bez chyby/varovani; update301 kontrol na DOS proslo,
vcetne spravneho radku, nazvu, vnitrni tecky, limitu bufferu a remote cesty.
RAM6 proti predchozimu kroku BSD +13B / ESX -2B. Pevna RAM beze zmeny.
Celkovy update proti HEAD1951357: RAM6 +802/788B BSD/ESX, pevna RAM +62B.
Uzivatel zaznamenal v emulu nulovy SARAUPD.TAP; vyslovne odlozeno na
realny test, pricina neni potvrzena a tento krok ji neresi.
Dalsi krok: realne stazeni prejmenovane TAP a overeni jmena/velikosti.
Bez commitu/pushe.

## 4. 12. 2026: vysledek updatu ceka na klavesu

Uzivatel overil automaticky reread. Po vlozeni VERSION.TXT se ale
NO NEWER VERSION jen mihlo, protoze ho reread prepsal.
Opraveno: vysledkove hlasky updatu (vcetne chyby a ulozeni) po vypisu
pouziji existujici pts1 -> akey -> clear_edit_zone. akey nejprve ceka
na pusteni predchozi klavesy, pak na novy stisk. Az potom navrat a reread.
Potvrzeni downloadu Y/N zustava beze zmeny; N/B zrusi bez dalsiho cekani.
Prirustek +5B pouze RAM6, zadna nova promenna, pevna RAM nezmenena.
Celkovy update proti HEAD1951357: RAM6 +789/790B BSD/ESX, pevna RAM +62B.
Oba TAP loadery sestaveny bez chyby/varovani. Test update298 kontrol
na kazdy DOS prosel, vcetne cekani po stejne/starsi verzi a ulozeni.
Dalsi krok: realne CS+U s manifestem2.0; hlaska musi zustat do noveho
stisku, teprve pak se muze nacist chybejici adresar. Bez commitu/pushe.

## 3. 12. 2026: automaticky reread po update

Uzivatel overil chybejici update na serveru: UPDATE FAILED, rucni R funguje.
Pozaduje automaticky reread. HOTOVO: pevny update_check po navratu z RAM6
obnovi puvodni banku, a pokud neni platny adresar (flag_dir bit0), zavola
puvodni directory_retrieve jako klavesa R. Ta sama kontroluje ftp_ready,
takze po selhani pripojeni se LIST neposila. Platny vypis se nenacita znovu.
Plati pro vsechny normalni navraty updatu, vcetne UPDATE FAILED po loginu.
Bez nove promenne; +7B pevne RAM, banka6 beze zmeny.
Celkovy update proti HEAD1951357: RAM6 +784/785B BSD/ESX, pevna RAM +62B.
Oba loadery znovu sestavene bez chyb/varovani. Test update291 kontrol
na kazdy DOS prosel: invalidni/platny adresar, offline a mapovani pred R.
Cela regrese pro tuto drobnou zmenu neopakovana; predchozi74 behu proslo.
Dalsi krok: znovu realne CS+U bez manifestu; po hlasce se ma nacist adresar
bez stisku R. Bez commitu/pushe, server nezmenen.

## 3. 12. 2026: CS+U znovu umi prepojeni, sdilene prihlasovaci rutiny

AKTUALNI DOHODA nahrazuje omezeni na existujici spojeni nize:
CS+U musi fungovat i s jinym serverem v CFG. Pevny verejny ucet pro
sarah.speccy.cz:21; zadna druha implementace pripojovani ani downloadu.
Po kontrole zustane update spojeni, puvodni server lze vybrat pres G.
Host/User/Pass/Port profilu se nemeni ani docasne, CFG se neuklada.

HOTOVO:
- connect_to_ftp_host: parametricky vstup puvodniho pripojeni (+2B).
- ftp_auth_values: sdileny USER/PASS s HL=jmeno, DE=heslo; pouziva jej
  puvodni auto_login i update (+6B). Puvodni reakce na chyby zachovana.
- RAM6 update_connect jen uzavre stare sockety, pouzije oba spolecne
  vstupy a overi stav. ERROR pri zavreni toleruje jen po CIPSTATUS bez
  otevrenych datovych/ridicich socketu. Selhani necte manifest.
- Stejny prihlaseny server vyuzije bez prepojovani. Bez Wi-Fi jen hlaska.
- Nápoveda a serverovy README upraveny. BIOS nezmenen.

VELIKOST proti publikovanemu1951357:
RAM6 BSD +784B / ESX +785B; pevna RAM +55B.
Proti predchozi variante s vlastnim prihlasovanim854/855B je RAM6 mensi
 o70B, pevna RAM vetsi o6B; cista uspora64B. Proti prvni variante
1101/1102B je RAM6 mensi o317B. Cil500B NENI dosazen.
Celkem RAM6 BSD8753B / ESX7599B; CFG kapacita6063B /7217B.
Oba loadery sestaveny bez chyby/varovani. Testy updatu overuji i skutecne
sdilene sestaveni CIPSTART, USER/PASS, chyby a zachovani ciziho profilu.
Zaverecna plna regrese:74 behu,1200417 kontrol,0 chyb.
Log tests/update-shared-login-regression-results.json (lokalni, necommitovat).

Dalsi krok: realny test CS+U ze spojeni k jinemu serveru a z odpojeneho
stavu, se zpristupnenym /~update/VERSION.TXT. Server nebyl upraven.
BSDOS stale uklada TAP pro TAPmaster. Jen dva root loadery ESXDOS/BSDOS.
Bez commitu/pushe.

## 3. 12. 2026: update vyuziva jen existujici spojeni, dalsi zestihleni

AKTUALNI DOHODA nahrazuje starsi popis automatickeho prepojovani nize:
- Uzivatel chce prirustek kolem500B. Odstraneno vlastni pripojovani,
  prihlasovani a duplicitni prihlasovaci udaje updatu.
- Vychozi sarah.speccy.cz a puvodni verejne User/Pass uz jsou v tele
  Sary, zustavaji zachovane. CFG je muze nahradit vlastnim profilem.
- Uzivatel potvrdil, ze skutecny radek Host ukazuje sarah.speccy.cz,
  nikoli IP. CS+U proto kontroluje current_host a platne spojeni.
  Pri odpojeni/jinem serveru jen vypise Connect sarah.speccy.cz first.
  Prihlaseni beznym L/SS+L, update nic sam neprepojuje ani nemeni CFG.
- Zachovano potvrzeni downloadu Y/N, ciselne verze0..65535.0..65535,
  prefix512B, kontroly jmena TAP a dokonceni prenosu. BIOS nezmenen.
- Zobecneni connect_to_ftp_host vraceno na puvodni connect_to_ftp_server.
- Nápoveda sara.hlp a update-server/README.txt odpovidaji tomuto chovani.

BAJTY proti publikovanemu1951357:
Banka6 BSD +693B / ESX +694B; pevna RAM +47B.
Proti predchozi variante usetreno161B banky a2B pevne RAM.
Proti prvni variante1101/1102 usetreno408B banky6.
Cil500B zatim NENI dosazen; neodstranovat kontroly jen kvuli tomuto cislu.
Banka6 celkem BSD8662B / ESX7508B, CFG kapacita6154B /7308B.
Oba buildy bez chyb/varovani; update test243 kontrol na DOS prosel,
vcetne zakazu prenosu pri offline/closed/cizim hostu.
Cela regrese:74 behu,1200340 kontrol,0 chyb (update-manual-regression-results.json).

Dalsi krok: realny test CS+U s prihlasenim
k sarah.speccy.cz a zpristupnenym /~update/VERSION.TXT.
Server zatim nebyl upraven, BSDOS uklada TAP pro TAPmaster jako drive.
Bez commitu/pushe. V koreni pouze dva platne loadery BSDOS a ESXDOS.

## 3. 12. 2026: zestihleni updatu sdilenim existujicich rutin

Uzivatel povazuje 1KB za moc a vyslovne chce vyuzivat existujici rutiny.
Provedeno bez odebrani potvrzeni, zmeny formatu nebo kontrol prenosu:
- Samostatna prijimaci smycka update odstranena. text_load je spolecny
  RAM downloader pro prohlizec (limit65535) a update (limit512). Prefix
  lezi v RAM4, existujici text_fill ho prenese pres INPBUFF do RAM6.
  Spravne dokonceni/ABOR zustava ve spolecnem kodu. C hlasi chybu/cancel.
- connect_to_ftp_host prijima HL=host[:port]. Je to spolecny vstup pro
  bezne connect_to_ftp_server i update: sdilene CIPMUX, sestaveni AT
  prikazu a serverovy pozdrav. Profilove promenne se nemeni.
- cfg_decimal_prefix sdili kontrolovany prevod0..65535 mezi CFG a
  verzi updatu. cfg_decimal stale odmita netisknutelne/neciselne zbytky
  mimo puvodni ukonceni0/CR/LF; update_number overuje povinnou cislici.
- Kratsi texty, sdilene SIZE/parametr prikazu a prefix /~update/.
- Downloader samotne TAP zustava puvodni, bez dalsi smycky updatu.

BAJTY proti publikovanemu HEAD1951357:
Banka6 BSD +854B / ESX +855B (drive1101/1102): uspora247B, cca22%.
Pevna RAM +49B (drive47; +2B zobecneni FTP connect). Celkova uspora245B.
Banka6 celkem BSD8823B / ESX7669B. CFG kapacita BSD5993B / ESX7147B.
Aktualni dva loadery znovu sestavene, BIOS nezmenen.

OVERENI:
Oba buildy bez chyb/varovani. Update251 kontrol na DOS, CFG658,
text_viewer336684, transfer_pause76 na DOS prosly. Testy updatu nyni
modeluji skutecne mapovani RAM4/6 pri sdilenem prenosu i kopirovani.
Cela zaverecna regrese:74 behu,1200353 kontrol,0 chyb; lokalni log
 tests/update-slim-regression-results.json. Dva predchozi neuspechy
byly stare navesti text_viewer_control.read v testu preruseni; nyni
text_load.read a test overuje i vraceni C pri cancel.

Dalsi krok: realny test CS+U po zpristupneni
/~update/ na serveru. Posledni pokus stale vratil CWD denied, neni novy
zaznam o serverovem nahrani. BSDOS stale uklada TAP pro TAPmaster,
automaticke spusteni neni pridano. Bez commitu/pushe.

## 3. 12. 2026: Sarah 128 v2.0, rucni kontrola aktualizaci implementovana

Uzivatel schvalil implementaci, radu 2.0 a cislo v nadpisu. Serverovy
adresar /~update/, stejny verejny login jako puvodni Sara. Vyslovne
schvalil mistni cil: aktualni adresar se SARA.CFG, nikoli neznama cesta
k TAPce (loader ji nepredava). Bez CRC/delky v manifestu, bez prepisu
beziciho programu. Zadne nove commit/push zatim nebyly pozadovany.
HEAD zustava 1951357, nove zdroje, testy a serverove podklady jsou
rozpracovane/necommitnute (vcetne dosud untracked souboru).

HOTOVO:
- Nadpis SARAH 128 v2.0. CS+U rucne spusti update; pri startu se nekontroluje.
- /~update/VERSION.TXT: prvni radek MAJOR.MINOR + volitelny popis (napr.
  2.0 (release on 3.12.2026)); dalsi tri radky ESX/BSDOS/NEXT jmena TAP.
  Obe ciselne casti 0..65535, porovnani ciselne, pouze novejsi stahovat.
  Povolena take tecka za verzi pred mezerou. Stejne/starsi = zadny update.
- Nejvyse 63 tisknutelnych ASCII znaku na radek, 4 uplne neprazdne radky;
  CR/LF/CRLF, bez BOM. Historie starsich bloku zustava pod prvnim blokem.
  Stahuje max512B; zbytek dlouheho manifestu ukonci spolecny ABOR/NOOP.
- Pri shodnem current_host a platnem spojeni vyuzije relaci bez CWD;
  jinak nabidne Y/N pred prepojenim. Login pouziva pevny verejny ucet
  pro sarah.speccy.cz a nikdy nemeni Host/User/Pass/Port ani CFG profilu.
  Po prepojeni zustane spojeni s update serverem (neobnovuje puvodni).
  Pokud ESP v CIPSTATUS vraci IP misto domeny, muze znovu nabidnout
  prepojeni i na stejnem serveru; neni prokazano na realnem modulu.
- Pred downloadem ukaze release popis a potvrzeni Y/N. Basename TAP
  kontrolovan proti cestam, wildcardum a jinym priponam. Download pouziva
  stavajici prenos/diskove rutiny pres pevny most, navrat do banky6.
- Mistni ESXDOS SARAUPD.TAP; existujici jmeno normalni downloader ocisluje.
  BSDOS novy soubor SARAUPD, obsah je SUROVY TAP KONTEJNER. Automaticke
  rozbaleni/spusteni neni implementovano; pro BSDOS treba TAPmaster.
  Toto nezamenovat s hotovymi BASIC/CODE bloky pro LOAD na BSDOS.
- Vzory a navod: update-server/VERSION.TXT a update-server/README.txt.
  Nejprve rucne nahrat 2 TAPky jako SARA_ESX_20.TAP/SARA_BSDOS_20.TAP,
  az potom manifest. NEXT radek pouze rezervovan; Next build jeste neni.
- Vsechny rozhodovaci rutiny v RAM6, pevne jen mosty/klavesova zkratka.
  Proti HEAD: pevna RAM +47B, banka6 BSD +1101B / ESX +1102B.
  Banka6 celkem BSD9070B / ESX7916B; CFG kapacita BSD5746B / ESX6900B.
  BIOS beze zmeny. Dva aktualni loadery v koreni, zadne dalsi TAP kopie.
- Nova banka6 presahla #E000: testovaci Z80 model proto uklada BIOS do
  skutecne pevne adresy bios_start, ne do kolidujici adresy #E000.
- Regrese odhalila prilis velkou napovedu. sara.hlp zkracena pri zachovani
  klaves, help pred ctenim nyni sdili kontrolu velikosti s CFG. Prilis
  velky soubor zobrazi chybu misto prepsani RAM. V K nutna aktualni HLP.

OVERENI:
- Oba buildy bez chyb/varovani. Test update:243 kontrol na kazdy DOS,
  parser, rostouci historie, vadne vstupy, login/fail bez zmeny profilu,
  prenosovy most mezi bankami, potvrzeni a selhani prenosu.
- Cela sada:74 behu,1200337 kontrol,0 chyb. Lokalni log
  tests/update-regression-results.json (nepublikovat automaticky).
- Read-only pokus curl o ftp://sarah.speccy.cz/~update/VERSION.TXT
  skoncil chybou 9: Server denied you to change to the given directory.
  Nelze tvrdit, ze cesta existuje/prava jsou spravna. Na server se nic
  nenahralo. Realny end-to-end update na ZX DOSUD NEOVEREN.
- Posledni pouze textova zmena HLP upresnuje, ze CS+U uklada TAP,
  zatimco ENTER ho rozbaluje; po ni nemenit hodnoceni binarnich testu.

PRESNY DALSI KROK:
Uzivatel vytvori/zpristupni /~update/ a nahraje soubory dle README.
S manifestem2.0 ma nova Sara2.0 oznamit zadnou novejsi verzi. Pro test
nabidky lze docasne zmenit jen prvni radek na2.1; po testu vratit2.0,
protoze testovana binarka stale hlasi2.0. Overit N/Y, chybny soubor,
B pri downloadu, nedotceny puvodni program/CFG a bezny LIST po update.
Zvlast overit cil/nazev ulozene TAP v obou DOSech; BSDOS vyzaduje
samostatne rozbaleni TAPmasterem. Pak podle uzivatele commit/push.
Reorganizace spodnich8radku a port pro Next zustavaji dalsimi kroky.

## 3. 12. 2026: domluva na jednoduchem rucnim update checku

Uzivatel rozsiruje predchozi rozsah o aktualizace; zatim navrh, kod nemenit.
- Check update pouze rucne, ne pri kazdem startu (nezdrzovat start).
- Server sarah.speccy.cz, pevny adresar bude teprve urcen.
- Info soubor (pracovni nazev VERSION.TXT): prvni radek verze, potom
  presne tri nazvy TAP v pevnem poradi ESX, BSDOS, NEXT. Priklad:
  1.5
  SARA_ESX_15.TAP
  SARA_BSDOS_15.TAP
  SARA_NEXT_15.TAP
- Verzi zjistit pouze z info souboru, porovnat ciselne s verzi v programu.
  Stahovat jen novejsi, nikoli libovolnou odlisnou; starsi neni update.
  Nazev stahovane TAP vzit z radku odpovidajiciho sestaveni Sary.
- Bez CRC32 a bez delky v info souboru na vyslovne prani uzivatele.
  Uspesne dokonceni prenosu se stale musi kontrolovat.
- Uzivatel rucne nahraje TAPy a az potom rucne aktualizuje info soubor.
- Cil: misto, odkud byla Sara spustena. Zjisteni/uchovani teto cesty
  a podporu uvedenych nazvu v jednotlivych DOSech dosud NEOVERENO.
- Bez zmeny beziciho kodu v pameti; pripadne spusteni nove verze oddelene.
  Dosavadni navrh nabizi stazeni po potvrzeni; automaticky start neschvalen.
Dalsi krok pro update: pred implementaci overit DOS cesty/nazvy a dohodnout
presny serverovy adresar. Navrh reorganizace spodnich radku zustava v planu.
Tato domluva je ulozena lokalne, bez noveho commitu/pushe.

## 2. 12. 2026: commit a push dokoncen

Commit 19513577f34f13d7df587f2a4798d1d8332d04e7 je na origin/fix-ftp-directory.
Push uspesny, vzdaleny hash overen shodny s HEAD. Obsah a testy viz nize.
Dalsi krok: navrh reorganizace spodnich osmi radku. Tento nasledny
checkpoint zustava lokalni; diagnosticke logy nebyly publikovany.

## 2. 12. 2026: publikace opravy NOOP a odpojeneho stavu

Uzivatel schvalil commit a push do fix-ftp-directory. Publikovany obsah:
minutovy NOOP pres RTC72421, oprava zastaraleho STATUS/prihlaseni,
zneplatneni a smazani adresare pri odpojeni, uvodni napis SARAH 128,
sdilena obsluha v bance6, testy a oba aktualni loader TAPy.
Overeni a rozsah do vydani viz checkpointy nize. Diagnosticke logy/JSON
nejsou soucasti commitu. Dalsi krok: reorganizace spodnich osmi radku,
pote verze pro Next; dalsi funkce nepridavat.

## 2. 12. 2026: rozsah do vydani a zpetna vazba uzivatele

Uzivatel hlasi, ze oprava NOOP/odpojeni se zda v poradku. Take uz
nezaznamenal zadne chyby pri prenosu. Jde o pozitivni uzivatelske overeni,
ne o dukaz vsech okrajovych stavu nebo zmereni presneho intervalu NOOP.

DOHODNUTY ROZSAH DO VYDANI:
- Nepridavat dalsi funkce; pouze opravy chyb, na ktere narazime.
- Dokoncit reorganizaci spodnich 8 radku podle drivejsi domluvy;
  hornich 16 radku zachovat. HGFX nyni neresit.
- Potom pripravit verzi pro ZX Spectrum Next a nasledne vydani.
- Dalsi napady/rozsireni zustavaji odlozene.

PRESNY DALSI KROK: navazat na navrh ze dne 1. 12. nize a predlozit
konkretni rozlozeni tri 64znakovych radku klavesove napovedy a praveho
stavoveho bloku predposledniho radku. Zachovat editacni zonu i progress.
Podrobnosti portu pro Next jeste nejsou dohodnute, nepredpokladat je.
Kod se v tomto kroku nemeni. Oprava NOOP/odpojeni stale neni commitnuta
ani pushnuta; tato zprava neni pokynem k publikaci.

## 2. 12. 2026: minutovy NOOP a viditelne odpojeni, pripravene TAPy

Aktualni priorita misto uklidu obrazovky: uzivatel potvrdil i na realnem
 eLeMeNtu odpojeni pri necinnosti a zastaraly STATUS 3. NOOP ma chodit
cca kazdou minutu. Posledni upresneni: pri odpojeni zrusit prihlaseni
I platnost adresare, smazat vypis a misto DIR obnovit uvodni SARAH 128.
Tyto zmeny zatim NEJSOU commitnute/pushnute; HEAD stale a981098.

HOTOVO:
- Puvodni #703B/select1 + #773B je rozhrani DS3234 MB03. eLeMeNt ma
  RTC72421. NOOP nyni cte jednotky minut na #0203 (podporuje i emulace
  RTC72421 na MB03); horni nibble maskuje, hodnoty 10..15 odmita.
- RTC se kontroluje kazdych 256, nikoliv 65536 pruchodu hlavni smyckou.
  Pri zmene minuty se posle NOOP; prvni kontrola posle jeden ihned.
  Jde o hranice kalendarni minuty, ne presnych 60 s od pripojeni.
  RTC musi byt zapnute a bezet. Stale neni keepalive uvnitr blokujicich
  editoru/menu; nic neposilame doprostred probihajiciho FTP prikazu.
- Chybny NOOP nebo vymazany login po 0,CLOSED / WIFI DISCONNECT vede
  v bezpecnem idle bode na sdilenou rutinu v bance6: STATUS 4, login X,
  host X, zneplatneni adresare, cls_9 a print_title bez sitoveho PWD.
  1,CLOSED jen datoveho kanalu to nedela. Obrazovka se maze jen jednou.
- Recovery pouziva stejnou rutinu. Titulek prejmenovan ze SARAH 1.2 D1
  na SARAH 128. BIOS se nemeni. Jen dva loader TAPy aktualizovany.
- Velikost proti HEAD: pevna RAM o 29 B MENE, banka6 o 66 B VICE.
  Banka6 BSD 7969 B, ESX 6814 B; CFG kapacita BSD 6847 B, ESX 8002 B.

OVERENI:
- Oba buildy bez chyb/varovani, git diff --check cisty.
- Cela sada pred poslednim upresnenim mazani: 72 behu, 1199795 kontrol,
  0 chyb (tests/noop-regression-results.json, lokalni diagnostika).
- Po poslednim upresneni a sestaveni obou TAP: idle.test.js 2754 kontrol
  na kazdy DOS; ftp_recovery.test.js 149 na kazdy DOS, vse proslo.
  Testy overuji realny parser CLOSED/WIFI, minutovy prechod 9->0,
  ruzne rychlosti smycky, neplatny RTC, failed NOOP, jednorazove mazani,
  titulek, banku volajiciho a zachovani rizeni po zavreni datoveho kanalu.
- Na skutecnem stroji nova oprava DOSUD NEOVERENA. Neslibovat, ze jsme
  zmerili realne intervaly nebo potvrzene chovani konkretniho RTC/core.

DALSI KROK:
Uzivatel nahraje SARA_ESX_LOADER.tap nebo SARA_BSDOS_LOADER.tap, v Setupu
necha RTC zapnute. Na hlavni obrazovce nechat bez klaves 3-5 minut,
idealne v terminalu/server logu overit NOOP/200 priblizne kazdou minutu.
Pak odpojit ridici FTP relaci ze serveru: ocekavat STATUS4, Logged in X,
pryc adresar i DIR, misto nej uvodni napis SARAH128. Overit nove prihlaseni.
Pokud NOOP stale nechodi, zjistit, zda se meni RTC na #0203; nevinit
emulator ani server bez zaznamu. Commit/push az na dalsi pokyn.

Podklady k HW (oficialni dokumentace, precteno vcetne TXT exportu):
https://docs.google.com/document/d/13TADX_NDnTwVzgUwc03NiR2T0OVlg4SGwOctBSOVOWw/edit
https://docs.google.com/document/d/1NJB_z3zVorTfmEj2JAS3QtAx_zbpkdCAAptHSnOOzkU/edit
https://element.zxfiles.net/DOCS/ELZXMB/EZXRTC.TXT

## 1. 12. 2026 vecer: domluva na uklidu spodnich 8 radku, pokracovat zitra

Uzivatel odchazi spat; zatim promyslet rozlozeni, implementaci nezahajovat.
Posledni publikovany kod zustava a981098 na origin/fix-ftp-directory.
Zdroje/TAPy beze zmeny; pouze tento lokalni checkpoint a diagnosticke logy.
Test na skutecnem elementu zatim neprobehl. HGFX nyni neresit.

DOHODNUTO:
- Hornich 16 radku zachovat. Resime spodnich 8 radku (64 znaku na radek).
- Tri radky klavesove napovedy, pocinaje radkem F, maji mit plnych 3x64
  znaku. Pod nimi zustava editacni zona, vcetne prubehu download/upload.
- Klavesy tykajici se prace s adresarem NABIZET jen pokud je adresar
  nacteny A soucasne je platne FTP spojeni. Jde o viditelnost napovedy;
  zmenu dosavadni dostupnosti lokalnich operaci bez spojeni jsme neschvalili.
- LIST/NLST, abbr/full a pocet oznacenych / poradi a pocet shod FIND
  presunout do prave casti predposledniho radku, zarovnat doprava.
- Pri prenosu bude tuto oblast pouzivat prubeh download/upload, pri
  zadavani ji mohou pouzit vyzvy. Po navratu do klidu obnovit stavovy blok.
- Stavove udaje uz nesmeji prepisovat treti radek klavesove napovedy.

DOLOZENO Z KODU (radky nize jsou indexovane od 0):
16 (#1000) dir_info: pocty + kontextove zkratky / aktivni FILTER.
17 (#1100) File/Start a cislo aktualni polozky vpravo.
18 (#1200) Host/User/Pass nastaveni.
19 (#1300) menu1 (F-file...), 20 (#1400) menu2, 21 (#1500) menu3.
find_status_bank tiskne od #1500+50 pole siroke14 znaku;
prn_lst_nlst_abbr_ful od #1500+55: vzajemne se prekryvaji i s menu3.
22 (#1600) edit_zone1, progress zacina ve sloupci40; BSD idle sem tiskne
TAP SS+T Delete=Y CS+T Run=Y. 23 (#1700) edit_zone2, indikace wifi/filtr.

NAVRH K DOPRACOVANI (dosud neni konkretni zneni schvaleno):
- Tri sady kratke napovedy: offline / pripojeno bez adresare / plny adresar.
  Zachovat misto pro vsechny potrebne klavesy a viditelny odkaz K-help.
- Prava cast radku22: kratky blok napr. 'FIND 3/11 LIST abbr', maximalni
  cisla az65535; spoctit skutecnou sirku a zajistit odstup od BSD TAP voleb.
- Vymazat celou predchozi oblast pred kratsim novym udajem. Pri zmene
  stavu aktualizovat tri menu radky bez zbytku stare napovedy, bez blikani
  pri kazdem idle pollu. Zachovat pozice dynamickych A/W textu nebo zmenit
  souvisejici tiskove rutiny soucasne; dosavadni offsety +17 a +7 nejsou volne.
- Sjednotit obnovu radku22 po akci; tap_options_keyboard_bank jej dnes
  maze/obnovuje v BSDOS, ESXDOS ma jiny idle vstup. Nepremazat aktivni
  editor, prenos ani chybovou zpravu. Texty/rutiny pokud mozno do banky6.

Dalsi presny krok: pripravit konkretni navrh TRI radku po nejvyse64 znacich
pro jednotlive stavy a rozmery praveho stavoveho bloku; predlozit uzivateli.
Teprve pote upravit renderovani a obnovu, otestovat oba DOS a zmerit bajty.
Aktualni sara.hlp je uplna pro nove klavesy (filtr, CFG, zalozky, SS+I, J),
externi soubor vedle CFG otevira K. Chybi v ni popis zluteho indikatoru.
Samotne nahrani nove TAPky externi help neaktualizuje.

## 1. 12. 2026: filtr a idle oprava publikovany, pokracovat doma

Commit a981098867400e5f784941df090f71a7ee9c369d pushnut na
origin/fix-ftp-directory; vzdaleny hash overen shodny s HEAD.
Obsahuje filtr, zluty indikator, opravu navratu po FTP421, testy,
napovedu a oba loader TAPy. Pokyny k testu doma a nejistoty LMN jsou nize.
Tento nasledny checkpoint a diagnosticke logy zustavaji pouze lokalni.

## 1. 12. 2026: filtr overen uzivatelem, publikace a pokracovani doma

Uzivatel potvrdil funkcnost filtru i zluteho indikatoru a schvalil commit
s popisem a push. Publikujeme filtr, indikator, opravu dna zasobniku po
asynchronnim FTP 421, napovedu, testy a oba aktualni loader TAPy.
Ovladani B=maska (*, ?), SS+B=adresare, CS+B=soubory, opakovani vypina typ;
prazdny ENTER vypina masku. Pocitani/FIND/J/oznacovani jen viditelne polozky.
+727 B bank6 a +140 B pod #C000 proti a240b3d; BIOS nezmenen.
Overeno oba buildy bez chyb/varovani; kompletni regrese 72 behu / 1198329
kontrol / 0 chyb pred indikátorem; finalni filter 126 kontrol na kazdy DOS.

Posledni LMN diagnostika: po necinnosti ENTER ani R nereaguji, G funguje.
Terminal RX konci odpovedi 257 na PWD a 0,CLOSED. TX posledniho useku ma
CIPCLOSE=1 (datovy kanal), ne CIPCLOSE=0/5 pro ridici spojeni. Cilovy host
sarah.speccy.cz. NOOP i 200 NOOP ok. jsou ve starsim terminalu, po poslednim
PWD pred CLOSED dalsi NOOP nevidime. at_notice pri CLOSED maze logged-in
bit; ftp_ready pak zamerne odmitne Enter/R. Tento stav neni prokazany pad
zasobniku. Puvod screenshotu rozpadu ani puvodce uzavreni nejsou potvrzeny.
Uzivatel pozadal dalsi diagnostiku emulatoru odlozit a otestovat doma na HW.

Dalsi krok doma: aktualni SARA_BSDOS_LOADER.tap / SARA_ESX_LOADER.tap,
proverit filtr a delsi necinnost na skutecnem elementu. Zatim neměnit
keepalive ani emulator podle neoverene priciny. Kopirovani adresaru odlozeno.
Pomocne JSON/logy zustavaji lokalni, nejsou soucasti commitu.

## 1. 12. 2026: zluty indikator filtru, uzivatel potvrzuje idle pad v LMN

Filtr pri skutecnem pruchodu rozsviti atribut 23295 (#5AFF) na 55
(zluty PAPER); po dokonceni vola wifi_unwait. Bez animace/prubeznych
zapisu uvnitr smycky. +8 B jen bank6, nic navic pod #C000. Oba loader
TAPy prestaveny bez chyb/varovani. Cilene filter testy 126 kontrol na DOS,
vcetne zlute pri pruchodu a zhasnuti po nem. Bez commit/push.
Celkem proti a240b3d +727 B bank6 a +140 B pevne RAM vcetne idle opravy.
Uzivatel upresnil, ze rozpad pri necinnosti nastal v LMN emulatoru.
Souvislost screenshotu s opravou 421 zatim nepotvrzena realnym odchycenim.
Aktualni dotaz: zda lze nechat emulator bezet a precist stav pri padu;
proverujeme dostupnost terminalu/debuggeru, pri padu neresetovat.

## 1. 12. 2026: nalezena a opravena chyba zasobniku po idle FTP 421

Uzivatel pri testovani filtru poslal obraz rozpadu screenu po dlouhe
necinnosti a pozadal proverit zasobnik. Dosud neodpovedel, zda jde o LMN
nebo HW, jak dlouho cekal a zda program reaguje. Pricina konkretniho
screenshotu proto NENI potvrzena, ale v kodu nalezena reprodukovatelna chyba.

Asynchronni kl8 parsuje 421, push HL/call print/pop HL nechava v RAM
zasobniku hodnotu #01A5. Pri puvodnim SP=#6000 je to adresa #5FFE.
JP error_handler_loop nastavoval SP=#5FFE bez zalozeni navratu. Nasledujici
JP auto_login/al_user_pass/directory_retrieve mohl RET pouzit tento stary
obsah, napr. #01A5 misto key_loop. Oprava: LD SP,#6000; LD HL,key_loop;
PUSH HL. +4 B pevne RAM, banka6 beze zmeny, BIOS beze zmeny.
Samotne NOOP nema zisteny unik zasobniku. Novy tests/idle.test.js:
- skutecny AT/IPD/FTP parser pro nevyzadane 421 a obnova s A=YES/NO;
- explicitni spodni navrat kontrolovan (pred opravou test selhal);
- 2000 cyklu idle/NOOP s modelovanym odeslanim, stale stejna hloubka;
- 50 skutecnych send_noop/send_ftp_command/parser pruchodu pres BIOS,
  externi odpovedi modulu a tisk modelovany, zasobnik vyvazeny.
Cilene testy 2063 kontrol na kazdy DOS. Model doplnen o RTC port #773B
pro IN A,(C) a externi OUT (C),A. Finalni kompletni regrese: 72 behu / 1198329 kontrol / 0 chyb.

Oba loader TAPy prestaveny bez chyb/varovani a obsahuji filtr i tuto opravu.
Celkem proti a240b3d ted +719 B bank6 a +140 B pevne RAM. Zadny commit/push.
Dalsi krok: potvrdit test uzivatelem (idealne timeout421
ze serveru pri ponechane Sare), pripadne ziskat terminal/PC/SP pri padu.

## 1. 12. 2026: filtr adresare hotovy k uzivatelskemu testu

Schvaleno uzivatelem: maska jmena/pripony, jen adresare/soubory, viditelne
pocty a indikator, co nejvice bank6. Implementace filter_bank.asm a
filter_io.asm; bit0 atributu zustava oznaceni, bit1 je skryto filtrem.
B = editor masky max31 znaku, * libovolne znaky, ? jeden znak, cele jmeno,
ASCII case-insensitive. Prazdny ENTER masku vypne, BREAK ji zachova.
SS+B (*) prepina jen adresare, CS+B (B) jen soubory; opakovani vypina typ.
Maska a typ se kombinuji. '..' vzdy viditelne a nezapocitane. Pri zmene
filtru se zrusi oznaceni skrytych polozek, prepocitaji pocty a invaliduje
FIND/pozicni cache a historie poradi. Kurzor po zmene zacina na '..'.

Spolecne item_add/item_sub preskakuji skryte zaznamy pred potvrzenim
ukazatele (hranice zachovava puvodni ukazatel). FIND, SS+I, J, strankovani
a hromadne oznacovani tak pracuji s viditelnymi polozkami. un_mark_all ma
navic osetrenou prvni fyzickou polozku, ktera muze byt skryta. Nove jmeno
se neporovnava pri pohybu, jen pri aplikaci filtru. Glob ma iterativni
backtracking a sdilenou 64B cache dir_print_buf; bez kopie adresare.
R/nove CWD/CDUP znovu aplikuji filtr pred vypisem. Vypnuty filtr bez
predchozi aplikace nedela dalsi uplny pruchod. V pevne RAM je jen vstup,
preskakovani a premosteni adresarovych bank. Pri aplikaci je skip vypnuty.

FILTER *:/D:/F: maska se tiskne vedle aktualnich poctu pod adresarem,
misto docasne klavesove napovedy. B-flt je trvale v hlavnim menu; zachovany
puvodni zkratky. NLST ma neznamy typ: povolena maska, prepinac typu hlasi
nedostupnost; zachovany typ z LIST se u NLST neuplatni. Full LIST nema
parser nazvu: filtr pozastaven, indikator FILTER OFF, editor odmitnut.
S naslednym LIST abbr se ulozena volba znovu uplatni. sara.hlp doplnena.

Proti a240b3d: +719 B bank6 (BSD 7895 B, ESX 6740 B), +136 B pod #C000.
BIOS beze zmeny. CFG kapacita BSD 6921 B, ESX 8076 B. Oba loader TAPy
prestaveny bez chyb/varovani: SARA_BSDOS_LOADER.tap, SARA_ESX_LOADER.tap.
Overeni: kompletni regrese 70 behu / 1194195 kontrol / 0 chyb; pote jeste
cilene filter 73 kontrol na DOS (navic trvaly indikator). Realny Z80 kod
s modelovanym pagingem/UI, ctyri banky, hlavicka/atribut pres hranici,
glob oracle, hidden tail, oznaceni, FIND/SS+I/J a pocty. diff check OK.
Uzivatelsky/hardwarovy test dosud neproveden. Commit ani push nezadany.
Dalsi krok: vyzkouset B *.tap, SS+B/CS+B/opakovani, B prazdne ENTER,
FIND/J/oznacovani, R a prechod do jineho adresare; potvrdit vzhled a vykon.
Poznamka: historicke zaznamy nize popisuji predchozi uzavrene kroky.

## 1. 12. 2026: zalozky publikovany

Commit a240b3dc7910c4604d3124254fe75e7aafae3420 (Zalozky FTP adresaru
v CFG a kompletni TAPy pro oba DOSy) pushnut na origin/fix-ftp-directory.
Vzdaleny hash overen shodny s HEAD. Obsahuje zdroje, napovedu, testy a
SARA_BSDOS_LOADER.tap / SARA_ESX_LOADER.tap. Uzivatel potvrdil funkci.
Tento nasledny checkpoint a pomocne diagnosticke logy zustavaji lokalni.
Zadny dalsi implementacni krok neni prave rozpracovany; cekame dalsi zadani.

## 1. 12. 2026: uzivatel overil zalozky, schvalen commit a push

Uzivatel potvrzuje funkci na prvni pokus a zada publikovani celeho kroku.
Zahrnout zalozky v CFG, G/B ovladani, standardni kurzor, vkladani primo za
Start/posledni Bookmark, nápovedu, testy a dva kompletni loader TAPy.
Finalni prirustek +1204 B banky6, +9 B pod #C000; BIOS beze zmeny.
Overeni: oba buildy bez chyb/varovani; kompletni regrese 68 behu / 1194022
kontrol pred poslednimi dvema malymi upravami; finalni bookmarks 103 na DOS,
cfg_edit 122 na DOS, cfg_profiles 10218 po uprave kurzoru, diff check OK.
Pomocne JSON/logy a externi CFG/zaloha se do commitu nezahrnuji.
Dalsi krok: commit na fix-ftp-directory, push origin a kontrola shody hashu.

## 1. 12. 2026: zalozky vkladat primo pod Start, pred komentare dalsiho profilu

Uzivatel dolozil CFG v D:\zx_original\1zx\emul\LMNho emul\esxdos\SARA.CFG.
Dve zalozky prvniho profilu byly az za komentarem ;profile 2, ackoli pred
jeho Default/Name (parser je spravne povazoval za soucast prvniho profilu).
Oprava bm_add: vlozeni na konec radku Start, pripadne posledni Bookmark;
ne az na dalsi Default/Name. Bez dodatecnych prazdnych radku mezi zalozkami.
Ostatni komentare a oddelovace se posunou beze zmeny. Poradi pridavani zustava.
V uvedenem externim CFG dve existujici zalozky presunuty pod prvni Start,
ostatni bajty zachovany; byte-preserving zaloha vedle souboru:
SARA.CFG.before-bookmarks-92b2984e963046389c63d8a9acb89f6d.bak.
Starsi chybne umistene radky v jinych CFG se automaticky nepreorganizovavaji.

Oprava usetrila 6 B banky6. Nyni BSD 7176 B, ESX 6021 B; proti c3a4186
+1204 B banky6, +9 B pevne RAM. CFG kapacita BSD 7640 B, ESX 8795 B.
Oba loader TAPy prestaveny bez chyb/varovani. Testy bookmarks 103 na DOS,
cfg_edit 122 na DOS, diff check OK. Novy test dva po sobe pridane radky,
komentar dalsiho profilu, LF/CRLF a presne zachovani nasledujiciho textu.
Dalsi krok: uzivatelsky test A a obsahu CFG s novou TAPkou. Bez commit/push.

## 1. 12. 2026: zalozky maji standardni celoradkovy kurzor

Na zadost uzivatele nahrazena sipka > stejnym atributovym kurzorem jako
v G. Sdilena cfg_cursor_position, bez zmeny pevne RAM a BIOSu. Prazdny
seznam nema kurzor; poloha se pocita selected-top i po scrollu nahoru/dolu.
Proti predchozi variante pouze +1 B banky6 v obou DOS (BSD 7182, ESX 6027).
Celkem proti c3a4186 banka6 +1210 B, pevna RAM +9 B; CFG kapacita nyní
BSD 7634 B, ESX 8789 B. Oba finalni TAPy prestaveny bez chyb/varovani.
Overeno bookmarks 93 kontrol na DOS (vcetne radku/barvy kurzoru, scrollu
obema smery a prazdneho seznamu), cfg_profiles 10218 kontrol; diff check OK.
Dalsi krok: vizualni overeni kurzoru na elementu v G -> B. Bez commit/push.

## 1. 12. 2026: zalozky v CFG hotove, dva uplne TAPy k overeni

Schvaleno: jeden sara.cfg; opakovane Bookmark=/absolutni/cesta/ za Start=
patri primo zaznamu profilu. Zadny externi soubor ani parovani jmen.
G -> vyber profilu -> B: Up/Down, ENTER prejit, A pridat, DELETE smazat,
BREAK zpet do G. A u odpovidajicich vstupnich nastaveni a zive session
ulozi PWD; u jineho profilu zada uzivatel absolutni cestu (editor max63).
Cesty ze souboru max127 znaku, relativni/prazdne/ridici znaky odmitnuty.
Shodna nastaveni spojeni se porovnavaji se snapshotem pri vstupu do G;
jina nastaveni vyvolaji odhlaseni/prihlaseni a CWD. Pri neuspesnem CWD
zprava a nacteni skutecneho adresare cilove session. Nacteni adresare az
z pevne RAM po navratu z banky6, bez dvojiteho vypisu.
SAVE/DEFAULT zachovavaji zalozky; zmena jmena profilu je neodpoji.
Zapis ihned pres existujici TMP/BAK transakci; plny CFG odmitne zapis.

Prirustek proti publikovanemu c3a4186: pod #C000 +9 B; banka6 +1209 B
v obou DOS. Banka6 celkem BSD 7181 B, ESX 6026 B; sdileny scratch beze
zvetseni (544 B). Kapacita CFG BSD 7635 B, ESX 8790 B. BIOS nezmenen.
Nove bookmarks_bank.asm a tests/bookmarks.test.js (87 kontrol na DOS).
Testy pokryvaji hranice profilu, LF/CRLF, stejna jmena, pridani/smazani,
duplicity, plny buffer, SAVE/DEFAULT, mezery/uvozovky, zmenu session,
chybu CWD/disku, posun seznamu a navrat z banky6 pred ctenim adresare.
Sit a disk jsou v novych UI testech simulovane, skutecny element cekame.

Dle uzivatele generovat pouze SARA_BSDOS_LOADER.tap a SARA_ESX_LOADER.tap.
SARA_LOADER.tap prejmenovan; neuplne SARAH12BSD.tap/SARAH12ESX.tap
odstraneny vcetne generovani. Testy ESX cteji hlavni blok uplne TAPky
pres tests/tap-main.cjs. Surovy BSD obraz zustava pomocnym testovacim
artefaktem (neni TAP). sara.hlp doplnena o spravu CFG a zalozky.
Oba finalni buildy bez chyb/varovani. Finalni regrese po prejmenovani:
68 behu / 1194022 kontrol / 0 chyb.
Dalsi krok: uzivatelsky test G/B na elementu:
pridat PWD, odejit jinam, vratit se zalozkou, vyzkouset druhy profil,
smazani a nove spusteni z CFG. Commit/push tohoto kroku zatim nepozadovan.
Pomocne JSON logy ponechat lokalni. Starsi checkpointy nize jsou historie.

## 1. 12. 2026: CFG publikovano, dalsi krok zalozky adresaru

Hotovo: c3a4186 (Sprava CFG profilu v Sare: SAVE, ADD a DEFAULT) pushnut
na origin/fix-ftp-directory. Vzdaleny hash overen shodny s lokalnim HEAD.
Zdroj, testy a oba loader TAPy publikovany. Zmeny pouze v bance6.
Dalsi krok dle uzivatele: zalozky FTP adresaru. Dosavadni navrh: cesty
ulozene v externim souboru, vazba na FTP profil, nacitani do docasneho
bufferu az pri otevreni menu, pridat aktualni cestu / smazat / prejit.
Pred implementaci overit konkretni format, uloziste a vhodne volani CWD;
velikost a vazba zalozek pri premenovani/zmenach profilu dosud neurceny.
Tento zaznam po pushi a pomocne diagnosticke logy zustavaji lokalni.

## 1. 12. 2026: schvaleno publikovani CFG, dalsi budou zalozky

Uzivatel zadal commit a push aktualniho rozsireni CFG. Zahrnout zdroje,
testy, Z80 model s INC IX a oba aktualni DOS buildy. Diagnosticke logy LMN
a pomocny souhrn starsiho regresniho behu ponechat lokalni.
Finalni prirustek proti cf6483c: pod #C000 0 B, banka6 BSD +1227 B,
ESX +1070 B; navic 544 B docasneho workspace banky6 mimo TAP.
S/A/D v G, transakcni zapis s BAK, dva prazdne radky pred pridanym profilem.
Existujici platne FTP spojeni zustava prioritni pred DEFAULT. BIOS nezmenen.
Overeni popsano nize: buildy bez chyb, posledni cfg_edit 122 kontrol na DOS;
kompletni regrese prosla pred poslednimi lokalnimi upravami.
Dalsi krok: dokoncit commit/push a overit vzdaleny HEAD; potom navazat na
zalozky FTP adresaru. Zalozky v tomto kroku neimplementovany.

## 1. 12. 2026: ADD oddelen dvema prazdnymi radky, spojeni zachovat

Uzivatel souhlasi se zachovanim platneho stavajiciho FTP spojeni pri startu;
DEFAULT ho nema rusit. Startup logika beze zmeny (vcetne USR/TAP cest).
DEFAULT se nadale uplatni v dosavadni ceste bez autentizovane session.
ADD nyni normalizuje koncove CR/LF souboru a pred novy profil vlozi presne
dva prazdne radky, bez cislovani. SAVE/DEFAULT formatovani nemeneno.
Oba loader TAPy prestaveny bez chyb/varovani, cfg_edit 122 kontrol na DOS
vcetne LF/CRLF, bez EOL a s vice koncovymi prazdnymi radky. diff check OK.
Dalsi krok: uzivatelsky test novych TAPu a ulozeneho CFG; bez commitu/pushe.

## 1. 12. 2026: CFG SAVE / ADD / DEFAULT hotove k uzivatelskemu testu

Uzivatel schvalil ovladani v G: S ulozi hodnoty aktualni pri vstupu do G
(do zvyrazneneho profilu); A prida z techto hodnot profil s novym jmenem;
D zvoli zvyrazneny profil jako vychozi. ENTER stale pouzije profil a pripoji,
BREAK obnovi nastaveni pred G, uz ulozene diskove zmeny se tim nerusi.
V-save nadale uklada celou aplikaci jako TAP, nebylo zmeneno na CFG.

Implementace pouze ve strance 6: 2nd_program_bank.asm, cfg_edit_bank.asm,
cfg_write_bank.asm. Pod #C000 +0 B, BIOS beze zmeny. Nove kody/data banky6
proti cf6483c: BSD +1193 B (4745 -> 5938), ESX +1036 B (3747 -> 4783).
Navic docasna pracovni RAM v bance6: 256 B snapshot +288 B serializace,
celkem 544 B mimo TAP. Konec CFG omezen na #FC00 kvuli zaokrouhlenemu 1KB
sektorovemu zapisu BS-DOS (az 1023 B rezervy za daty). Kapacita CFG:
BSD 8878 B, ESX 10033 B. Existujici cfg musi byt citelny, jinak G hlasi
missing/invalid; ADD pridava profil do existujiciho CFG, nevytvari jej od nuly.

SAVE: zachova jmeno profilu a jeho Default, aktualizuje Host/Port/User/Pass/
File/Start. ADD: nove jmeno max31 znaku, Default=0, nejvyse 32 profilu.
DEFAULT: meni pouze Default priznak, ostatni data vcetne prazdneho File/Start
zachovana; chybejici Default radek vlozi. Ostatni profily/komentare pri S/A
zachovany po bajtech. Pred zmenou kontrola hodnot a kapacity stavajicim
parserem. CFG snapshot presunut z INPBUFF do pracovni RAM banky6, aby ho
editor nazvu profilu neprepsal. Zadna sitova operace pri S/A/D.

Zapis: kompletne zapsat/zavrit sara.tmp, predchozi CFG prejmenovat na
sara.bak, tmp -> sara.cfg. Pri selhani posledniho kroku pokus o rollback;
puvodni CFG zustava v CFG nebo BAK. ESX kontroluje kratky zapis/close;
BSD pouziva nativni savex a hlavicky. Po operaci reload CFG; pri selhani
reloadu se menu zrusi, aby dalsi editace nepracovala nad prazdnou nahradou.
ESX F_RENAME rozhrani overeno v nextzxos_api.pdf (esxDOS kompatibilni API,
strana 46, IX zdroj, DE cil); BIOS/DOS stavajici spolecne rutiny nemenene.

Overeni: oba buildy 0 chyb/varovani. Kompletni regrese 66 behu /1193845
kontrol /0 selhani (pred posledni ochranou po selhani reloadu).
Finalni cilene testy po teto ochrane: cfg_edit 116 na DOS; cfg_profiles
10218 na DOS; cfg_write BSD66/ESX39 (injekce chyby v kazdem diskovem volani,
kratky zapis, velikosti na hranicich sektoru a maximalni CFG). Pridan
INC IX do testovaciho Z80 modelu. diff --check cisty. Modelove testy nejsou
realny disk/hardware. Predchozi limit schvalovaci kontroly vyresen opakovanim.

Oba SARA_*LOADER.tap prestaveny. Bez noveho commitu/pushe. Posledni push
zustava cf6483c (LISTfull). Diagnosticke terminalove JSONy stale lokalni.
Presny dalsi krok: uzivatel spusti novy loader, upravi Host/User/Pass/File/
Start, otevre G; S do vybraneho profilu, A s novym nazvem, D vychozi;
overit znovuotevrenim G a studenym startem bez existujici FTP session.
Zkontrolovat obsah sara.cfg/sara.bak a funkcnost na BSD/ESX hardwaru.
Odlozeno nadale: I v LISTfull, download na emulovanou SD, kopirovani adresaru.

## 1. 12. 2026: TODO - rozsireni prace s CFG primo v Sare

Na zadost uzivatele pridano do planovanych funkci, bez implementace.
Predbezne pred zalozkami FTP adresaru:
- Umoznit ulozit aktualni nastaveni Sary (Host, port, uzivatel, PASSWORD,
  file a dalsi podporovane hodnoty) do zvoleneho CFG profilu: SAVE CFG.
- MAKE MAIN PROFILE: zvoleny profil nastavit jako vychozi pro pristi start.
  Zda tato akce zaroven ulozi zmenene hodnoty, jeste konkretne domluvit.
- Pred implementaci proverit existujici V-save, G/vyber profilu, format CFG
  a nacitani pri startu; maximalne vyuzit existujici kod.
- Ukladat spravny profil a osetrit chybu zapisu, aby zustala pouzitelna CFG.
- Obsluhu pokud mozno do stranky 6, setrit pevnou RAM pod #C000.
Hotovo: pozadavek ulozen do TODO. Kod/buildy beze zmeny.
Dalsi krok: vyckat na zadani realizace; pri zahajeni nejdrive audit CFG
rutin a konkretni navrh ovladani/ulozeni. Zatim bez commitu/pushe dokumentu.

## 1. 12. 2026: opravy publikovany, navrhy dalsich funkci

Commit cf6483c: Oprava LISTfull pri zaplneni bufferu a dvojiteho prvniho
vypisu. Push na origin/fix-ftp-directory uspesny; ls-remote potvrdil shodu
s lokalnim HEAD. Oba loader TAPy publikovany. Hledani I v LISTfull odlozeno.
Uzivateli znovu predlozeny ulozene namety: filtr, zalozky cest, navrat
kurzoru podle jmena, soucet oznacenych velikosti, souhrn prenosu.
Dalsi krok: vyckat na vyber, nic noveho zatim neimplementovat. Kopirovani
adresaru a stahovani na emulovanou SD zustavaji odlozene.
Tento zaznam po pushi a diagnosticke terminalove zaznamy jsou lokalni.

## 1. 12. 2026: schvalen commit a push oprav adresare

Uzivatel zadal commit+push s poznamkou o opravene chybe LISTfull.
Zahrnuty obe overene opravy: jediny prvni vypis a korektni ukonceni plneho
bufferu; zdroje, testy a oba DOS buildy. BIOS beze zmeny.
Overeni popsano nize: testy prosly, uzivatel potvrdil provoz bez chyby
v LMN i nasledny pohyb/R. Hledani I v LISTfull zustava zname odlozene
omezeni. Diagnosticke terminalove zaznamy zustavaji pouze lokalni.
Dalsi krok: dokoncit commit/push a overit vzdaleny HEAD; pak predlozit
ulozene namety dalsich funkci, zatim zadne nove funkce neimplementovat.

## 1. 12. 2026: nasledny test OK, hledani v LISTfull odlozeno

Na vyzvu overit pohyb a R po plnem LISTfull uzivatel odpovida, ze je to OK.
Soucasne hlasi, ze I nic nenaslo. Vyslovne chce LISTfull zatim ponechat
stranou; parsovani/hledani tohoto malo pouzivaneho rezimu ted neupravovat
kvuli velikosti kodu. Pricinu neuspesneho I jsme v tomto kroku nezkoumali;
nelze ji oznacit za prokazanou chybu parsovani.
Oprava korektniho ukonceni plneho bufferu zustava zachovana. Zadna dalsi
zmena kodu ani buildu. Dalsi krok: vyckat na dalsi pozadavek; pripadny
commit/push obou oprav (prvni vypis a plny buffer) zatim neni vyzadan.
Stahovani na emulovanou SD take zustava odlozene.

## 1. 12. 2026: uzivatel potvrzuje LISTfull bez chyby

Po oprave plneho adresaroveho bufferu uzivatel hlasi: zadnou chybu uz
nehlasi. Opravu ponechat beze zmeny; predchozi buildy a testy plati.
V tomto potvrzeni nebyl explicitne popsany text Transfer incomplete ani
nasledne R/navigace, proto je neoznacujeme jako zvlast overene.
Dalsi krok: podle dalsi domluvy pripadne overit navigaci a opetovne R po
plnem LISTfull; commit/push oprav zatim nebyl vyzadan ani proveden.
Odlozene stahovani na emulovanou SD zatim neresit, na realnem stroji funguje.

## 1. 12. 2026: LISTfull pri plne RAM opraven, pripraveno k overeni

Pozadavek: polozku, ktera se nevejde, zahodit; zachovat kompletni predchozi
polozky a zobrazit Transfer incomplete. Ukoncit pouze prenos, ne Saru.
Hotovo: dr5_all odecita precteny bajt z DE pred testem konce banky.
Stavajici marker 00 00 zrusi nepotvrzenou polozku. dr_dir_full pak pres
menu_bank_call (C=9) vola dir_full_finish_bank ve strance 6: presne docte
zbytek aktualniho CIPRECVDATA a jeho OK, zrusi dr_reply_pending a pouzije
existujici ftp_abort_transfer (ABOR/NOOP barrier, close, pasivni rezim off).
Vraci se pres pevnou RAM do puvodni banky a zobrazi seznam/status3 bez
opakovaneho zavirani datoveho socketu. Bez zmeny BIOSu.
Velikost: +5 B pevny kod, +23 B banka6 (BSD i ESX); padding hlavniho TAP
beze zmeny. Oprava prvniho dvojiteho vypisu zachovana a uzivatelem overena.
Overeni: oba buildy 0 chyb/varovani; directory_full 1032 kontrol na DOS
(bankovani, full pri hlavicce/datech/paticce, zbytek 0/15/2047 B vcetne
binarniho OK/ERROR, ABOR odpovedi 426+226 i 226+225 po 3B fragmentech,
predchozi polozky beze zmeny, status3 a vycisteny protokol pred zobrazenim).
Dalsi testy BSD: directory_cleanup 349, download_protocol 96,
directory_roundtrip 140, startup_resume 17. diff --check cisty.
Zbyva: realny test LMN a nasledne elementu, opakovane A v terminalu nebyly
samostatne reprodukovany; test potvrzuje opravu chybneho ukonceni bloku.
Presny dalsi krok: spustit novy SARA_ESX_LOADER.tap, LISTfull adresare S
pres 64KB, overit Transfer incomplete, navigaci v nactene casti a dalsi
R/prechod do adresare bez zbytkovych FTP odpovedi. Terminal pred testem
uchovat/vyznacit novy pokus. Oba loader TAPy pripravene. Bez commitu/pushe.
Odlozeno: stahovani na emulovanou SD vytvori 0B soubor; na realnem stroji
podle uzivatele funguje. Ted na nem nepracovat. Tento checkpoint pro navazani.

## 30. 11. 2026: LISTfull pri zaplneni RAM, diagnostika terminalu

Uzivatel potvrdil opravu dvojiteho prvniho vypisu jako funkcni.
Nove hlasi LISTfull pres kapacitu bufferu, konci errorem 1.
Precten terminal LMN, sanitizovany capture tests/lmn-listfull-20261130.json
(lokalni, necommitovat). TX po poslednim AT+CIPRECVDATA=1,2048 obsahuje
65244 koncovych znaku A/bilych znaku, zadny normalni CIPCLOSE.
RX konci blokem s polozkami Star Trek az Starion, OK a dalsimi +IPD.
Kodova chyba nalezena: dr_dir_full jde pres dr_end primo do ftp_close_data,
bez docteni zbytku prave beziciho CIPRECVDATA payloadu a jeho OK.
Navic dr5_all pri zaplneni skoci pred DEC DE, cili DE jeste zahrnuje
prave precteny/ulozeny bajt. Pri oprave drainu nutno tento rozdil odstranit.
Samotny mechanismus opakovanych A zatim nebyl reprodukovan v modelu;
nelze z oddelenych terminalu dokazat vsechny pricinne vazby ani vinu LMN.
V tomto kroku pouze diagnostika, zadna dalsi zmena kodu/buildu.
Dalsi krok: opravit ukonceni plneho LIST: presne docist aktualni binarni
blok a OK, pak korektne ukoncit FTP prenos (existujici ABOR/NOOP barrier
zvazit kvuli zbyvajicim FTP odpovedim), zachovat platne polozky/status3.
Pridat test plne RAM uprostred bloku i na jeho konci, vcetne binarniho OK.
BIOS nemenit. Oprava dvojiteho vykresleni dosud bez commitu/pushe.

## 30. 11. 2026: oprava dvojiteho prvniho vypisu adresare

Uzivatel hlasi dvojite vykresleni po prvnim LIST, pri R nikoli.
Pricina: start_ldir ukladal jako spodni navrat error_handler_loop.
Uvodni JP do auto_login/al_user_pass/directory_retrieve po vykresleni
provedl RET do obnovy spojeni a ta pres resume_directory_screen vykreslila
adresar znovu. Spodni navrat zmenen na key_loop, bez rustu kodu (0 B).
R a vykreslovaci rutiny beze zmeny. Aktivni error_handler pouziva explicitni
prechody do recovery/initsp_keyloop; historicka RET obsluha je zakomentovana.
Oba loader TAPy prestaveny, BSD/ESX build bez chyb/varovani.
Test startup_resume 17 kontrol pro kazdy DOS: navrat ze tri uvodnich cest
jde po jednom vykresleni do klavesnice, ne recovery. Startup CFG 817/803.
Dalsi krok: uzivatel spusti novy SARA_ESX_LOADER.tap s prvnim nactenim
adresare a overi jediny vypis, potom R a navrat Q/USR s cache.
Tato oprava zatim bez commitu/pushe. Predchozi speed management je na
GitHubu v commitu 2ccb789. Lokalni terminalove zaznamy zachovany.

## 30. 11. 2026: speed management commitnut a pushnut

Hotovo: commit 2ccb789 (Vylepseni speed managementu: rychlejsi a odolnejsi
 detekce) je na origin/fix-ftp-directory. Push uspesny; git ls-remote
potvrdil shodu vzdalené vetve s lokalnim HEAD.
Zdroj, testy a oba loader TAPy publikovany, BIOS beze zmeny.
Overeni: oba buildy bez chyb, inicializace 271 kontrol na DOS, uzivatel
potvrdil rychlou detekci v LMN. Dalsi krok: overit na realnem elementu/ESP.
Tento zaznam po pushi a pomocne terminalove zaznamy zustavaji lokalni.

## 30. 11. 2026: pripraven commit vylepseni speed managementu

Uzivatel schvalil commit a push na fix-ftp-directory. Zahrnuty zdroje,
inicializacni testy a oba aktualni DOS buildy vcetne loader TAPu/symbolu.
Zmeny: CR/LF synchronizace pred jedinou AT sondou, preferovane poradi
115200 -> 3456000 sestupne -> vyssi rychlosti, timeout 8192 -> 512 pollu.
BIOS beze zmeny. Buildy bez chyb, 271 kontrol na DOS, zrychleni potvrzeno
uzivatelem v LMN. Realny element/ESP jeste ceka na overeni.
Pomocne tests/lmn-restart-20261130* zustavaji lokalni mimo commit.
Dalsi krok: dokoncit commit/push a overit shodu HEAD se vzdalenou vetvi.

## 30. 11. 2026: uzivatel potvrzuje rychlou detekci, ponechat tuto verzi

Uzivatel v LMN potvrdil vyrazne zkraceni doby detekce a chce aktualni
reseni ponechat. Jde o rychlost detekce, nikoli zmenu prenosove rychlosti.
Limit 512 pollu zustava, BIOS se nemeni. Kod ani TAPy v tomto kroku
nemenene; predchozi buildy a 271 kontrol pro kazdy DOS plati.
Po navrhu testu pres volbu UART MB03+ via USB2 to PC uzivatel potvrdil
rychlost, ale explicitne nepopsal pruchod vsemi indexy ani konecnou chybu;
kompletni neuspesny scan proto nezapisujeme jako prokazany.
Zbyva overeni s realnym ESP/elementem. Dalsi krok: pri testu na hardwaru
proverit nalezeni rychlosti a opakovany start. Commit/push zatim neproveden
ani nove vyzadan; aktualni zmeny zustavaji rozpracovane.

## 30. 11. 2026: zkraceni timeoutu AT, BIOS beze zmeny

Uzivatel hlasi pomalou detekci a vyslovne zakazuje menit BIOS.
Nalezena prodleva v Sare: at_probe_byte cekal pri tichu 8192 BIOS pollu,
stejne pri synchronizacnim CR/LF i pri vlastnim AT. Limit snizen na 512
(16x kratsi tiche cekani), bez zmeny velikosti kodu. Jde o limit mezi
bajty, nikoli pevne cekani po uspesne odpovedi ani celkovy cas scanu.
Ponechana rezerva pro nizke baudy: samotne AT CR LF pri 2400 Bd trva
asi 16,7 ms. Presny cas v LMN/na hardwaru zatim nezmeren.
BIOS21 binarka nema diff. Poradi rychlosti a jedna AT sonda zachovany.
Build BSD i ESX bez chyb/varovani; inicializacni testy 271 kontrol pro
kazdy DOS, vcetne presneho limitu 512 pollu, zachovani BC a zpozdene
odpovedi po 400 pollech. Opraven test runner: argument esx nyni opravdu
pouziva ESX symboly a hlavni blok ESX TAPu (drive vzdy BSD).
Oba SARA_*LOADER.tap prestaveny. Bez commitu/pushe.
Dalsi krok: uzivatel otestuje SARA_ESX_LOADER.tap pretazenim pres bezici
Saru bez Q, posoudi prodlevu a uspech. Kratsi timeout je nutne proverit
s realnym ESP; model potvrzuje logiku, nikoli odezvu firmwaru.

## 30. 11. 2026: nove poradi rychlosti, jedna AT sonda po synchronizaci

Na zadost uzivatele ponechany i vysoke rychlosti pro budouci moduly.
Poradi switch_speed: 7 (115200), 16..8, 6..0, 23..17. Kazdy index jen
jednou, indexy nad maximem BIOSu preskoceny; odmitnute set_baud bez sondy.
Smycka pouziva kratkou tabulku bez dalsiho stavoveho bufferu.
Dalsi pozadavek uzivatele: odstranit druhy AT pokus. sws2 nyni nastavi
jednu sondu na KAZDE rychlosti (i nizke, drive deset). Pred ni zustava
CR/LF, zpracovani odpovedi a vyprazdneni RX. Vysvetleno, ze synchronizace
pouze jednou pred celym scanem neni spolehliva pri neznamem baudu.
Rychly prvotni test aktualniho UART a finalni potvrzeni zustavaji zachovane;
"jedna sonda" se tyka jednotlivych kroku scanu, ne vsech AT za cely start.

Celkovy prirustek proti commitnutemu HEAD +56 B pevne RAM (vcetne
predchozich +24 B resync), banka6 beze zmen. Buildy BSD/ESX bez chyb
 a varovani. Test wifi_initialization 268 kontrol pro kazdy DOS,
vcetne poradi pro maxima 0/3/7/12/16/23, vyssich indexu 17/23,
stareho ERROR/OK/ticha, jedine nove sondy, busy a omezeneho neuspechu.
Startup CFG BSD 817/ESX 803 kontrol; diff --check cisty.
Oba aktualni SARA_*LOADER.tap pripraveny, bez commitu/pushe.
Dalsi krok: uzivatel pretahne novy SARA_ESX_LOADER.tap pres funkcni Saru
bez Q, overi rychlost/uspech a asistent precte terminal. Tim se teprve
proveri, zda CR/LF samo staci bez druheho AT. Presna pricina puvodniho
selhani zustava hypotezou, ne dokazanym zbytkem prikazu v modulu.

## 30. 11. 2026: resynchronizace uspela, scan je pomalejsi

Uzivatel hlasi uspesne zachyceni rychlosti po pretazeni bez Q s novou
verzi, ale delsi cekani. Terminal zachycen do
 tests/lmn-restart-20261130-resync-success.json.
Posledni DOKONCENY start: mezi PWD a ATE0 je 17 prikazu AT a 8 prazdnych
CR/LF radku. Odpovida rychlemu testu, scanu 8 rychlosti a finalnimu AT;
podle sestupneho scanu 23..16 jde o nalezeni 3456000 po vyssich indexech
(inference z kodu, terminal neobsahuje rychlost u jednotlivych prikazu).
V teto sekvenci neni AT+UART_CUR, po detekci ATE0/CWMODE/CIPSTATUS,
NOOP/LIST/PWD uspesne. RX na prechodu obsahuje ERROR a nasledna OK.
Novy kod tedy v tomto pokusu obnovil komunikaci. Nelze z oddelenych
TX/RX bez casovych znacek dokazat, ke kteremu presnemu prikazu patril ERROR.
Prodleva odpovida cekani synchronizace + dvojim sondam na spatnych
rychlostech. Potencial zrychleni: po selhani rychleho testu nejdrive
resynchronizovat na aktualni/preferovane 3456000, teprve pak plny scan.
Zatim tato dalsi optimalizace NEIMPLEMENTOVANA.
Pozor: konec capture jiz obsahuje ZACATEK dalsiho scanu (3 AT/2 CRLF),
a UI ukazovalo 9216000; neplest tento prubezny stav s rychlosti uspesneho
predchoziho startu. Bez commitu/pushe; dalsi krok dle reakce uzivatele.

## 30. 11. 2026: odolnejsi detekce rychlosti pripravena k testu v LMN

Uzivatel potvrdil i Q -> pretazeni TAP jako funkcni. Selhani tedy bylo
pri pretazeni pres bezici Saru bez Q, nikoli samotnym pretazenim vzdy.
Na jeho zadost upravena speed_management/switch_speed, s durazem na bajty.
Novy send_at_resync pouze ve scanu: omezene vycisteni RX, odeslani CR/LF
z existujiciho retezce at+2, omezene cekani na odpoved stareho radku,
pak bezna AT sonda. OK ze synchronizace neni prijato jako dukaz rychlosti.
Busy zachovava chybu 50, chyba TX chybu 28. Na indexech >=3 dva pokusy
AT misto jednoho; nizke rychlosti nadale deset. Bezny rychly test pri
startu a ostatni volani send_at_check_ok se nemeni.
Prirustek +24 B pevne RAM, banka6 beze zmen, zadny novy buffer/stav.
Pricina v emulatoru nebo Sare zatim NEPROKAZANA; toto je test odolnosti
vuci rozpracovanemu AT radku nebo odmitnute prvni sonde, ne potvrzena oprava.

Oba DOS buildy 0 chyb/varovani, git diff --check cisty.
Testy wifi_initialization: 165 kontrol pro kazdy DOS; scenare stale line,
prvni ERROR/ticho, druhy AT OK pri stejne rychlosti, stare OK neni uspech,
busy, nepodporovane indexy a omezene ukonceni scanu.
Startup CFG BSD 817/ESX 803 kontrol; startup_resume 12 pro kazdy DOS.
Aktualni oba SARA_*LOADER.tap sestaveny. Bez commitu/pushe.
Dalsi krok: z funkcni Sary pri 3456000 bez Q pretahnout novy
SARA_ESX_LOADER.tap do LMN a ohlasit vysledek; precist TX/RX.
Pokud je modul uz v chybovem stavu, nejdrive obnovit funkcni vychozi stav.
Dosavadni diagnosticke logy i ulozene budouci namety zachovany.

## 30. 11. 2026: Q + novy LOAD TAP funguje; Q meni baud na 115200

Uzivatel potvrdil uspesny start, Q a nove nahrani TAP z BASICu, vse OK.
Read-only terminal ulozen v tests/lmn-restart-20261130-basic-success.json.
Aktualni UART 3456000 Bd; TX ukazuje AT+UART_CUR=115200 pri ukonceni,
pak pri novem startu AT, AT+UART_CUR=3456000, AT, ATE0, CIPSTATUS,
NOOP/LIST/PWD. RX konci STATUS:3, 200 NOOP a 257 PWD.
DULEZITE: Q neni jen navrat do BASICu. quit -> set_def_wifi_speed
explicitne sjednoti UART i ESP na 115200 Bd (overeno zdrojem i TX).
Proto rozdil proti pretazeni behem behu NELZE pripsat jen drag-and-drop.
Meni se i vychozi stav/baud modulu. Presna pricina zustava neprokazana.
Predchozi retry po resetu: dalsich 52 AT, RX sum/echo AT/ERROR a sum,
nikoli uplne bez odezvy. Tyto zaznamy jsou v retry.json.
Dalsi izolacni test: funkcni Sara -> Q -> pretazeni stejneho TAPu.
Tim otestovat drag-and-drop se stejnym vychozim 115200 jako uspesny LOAD.
Prakticky funkcni postup zatim Q + LOAD. Kod ani nastaveni nemenit.

## 30. 11. 2026: zachycen restart emulovaneho modulu

Uzivatel provedl restart modulu v LMN 2.80. Read-only capture ulozen do
 tests/lmn-restart-20261130-module-reset.json. Proti predchozimu after:
TX beze zmen (77398 znaku, 61579 bajtu dle UI), zadne nove AT.
RX citac vzrostl 1452171 -> 1452203 (+32 bajtu); textovy prirustek
je necitelny: aQ.C / HX.aQ.C / HX. (tecky zastupuji znaky v UI).
UART v obou terminalech zustava 2400 Bd po predchozim neuspesnem scanu.
Z toho nelze prokazat chybu resetu: muze jit o vystup modulu prijimany
pri nesladene rychlosti. Neni zatim zaznamenana nova detekce po resetu.
Dalsi krok: znovu spustit Saru a zachytit, zda detekce po tomto restartu
projde. Manualni LOAD test zatim uzivatel nepotvrdil jako provedeny.
Kod/TAPy ani nastaveni emulatoru asistent nemenil.

## 30. 11. 2026: LMN 2.80 - selhani baud detekce po pretazeni TAP

Uzivatel provedl nove nahrani pretazenim TAP do emulatoru; detekce
rychlosti selhala. Potvrdil emulovany ESP (ne skutecny COM modul).
Q + RANDOMIZE USR 24576 podle uzivatele funguje. Jde o dulezity rozdil,
ne jeste o dukaz chyby emulatoru: USR zachovava stav RAM, LOAD ho meni.
Zachyceny after.json a sanitizovany report tests/lmn-restart-20261130.txt.
Delta TX: NOOP a 52 AT. Delta RX: uspesny NOOP, pak jedine ERROR, zadne
OK k detekci. RX zkratil historii, delta overena prekryvem 2000 znaku.
Oba terminaly Pause Off; po selhani UART 2400 Bd, CPU 3.5 MHz.
Zdrojaky ani TAPy nemenene. Presny pretazeny TAP zatim nepotvrzen.
Dalsi krok: zjistit nazev TAP a porovnat manualni LOAD z BASICu stejneho
TAPu s drag-and-drop; pripadne sledovat reset/baud/AT parser emulatoru.
Pricina v emulatoru versus aplikaci zatim neni definitivne urcena.

## 30. 11. 2026: pripraveno sledovani opakovaneho spusteni v LMN 2.80

Uzivatel hlasi funkcni Saru a zaseknuti Wi-Fi pri opetovnem nahrani/
spusteni; chce zachytit terminal a urcit pricinu. Bez zmen kodu/TAPu.
Read-only UI Automation: elementemu PID 18456, okno eLeMeNtEmu 2.80.
Oba terminaly dostupne (QPlainTextEdit). Vychozi TX/RX zachyceny do
 tests/lmn-restart-20261130-before.json, hesla PASS/CWJAP maskovana.
Delky sanitizovanych textu TX 76952, RX 956810 znaku. Posledni udalosti
STATUS:3, uspesne NOOP 200 a PWD 257. V historii jsou starsi restarty/
ERROR/ready, nelze je priradit k dosud neprovedenemu novemu pokusu.
Aktualni LIST v historii 2.80 ponechal 2551 B po 1,CLOSED a nasledovalo
cteni 2048+503 B; stary problem 2.79 se v tomto konkretnim prenosu neprojevil.
Dalsi krok: uzivatel nahraje/spusti novou Saru obvyklym postupem a oznami
provedeni. Pak znovu precist terminaly, porovnat s baseline a pripadne
precist stav debuggeru. Neresetovat modul ani necistit terminal pred
zachycenim. Zatim neni dolozena pricina ani vina emulatoru versus Sary.

## 30. 11. 2026: namety na budouci funkce ulozeny na zadost uzivatele

Uzivatel chce navrhy uchovat pro pozdejsi vyber. Zatim nejde o zadani
implementace ani o schvalene poradi praci. Kopirovani celych adresaru
zustava vyslovne odlozene. Aktualni optimalizovanou verzi chce vyzkouset doma.

Namety:
- Rozsireni CFG primo v Sare: SAVE CFG aktualnich hodnot do vybraneho
  profilu a MAKE MAIN PROFILE pro vychozi profil. Predbezne pred zalozkami;
  podrobnosti v TODO checkpointu z 1. 12. 2026. Zatim neimplementovat.
- Filtr adresare podle textu/pripony, napr. *.tap; zobrazit jen vyhovujici
  polozky. Odlisit od existujiciho hledani I a cyklickeho SS+I.
- Zalozky FTP cest: ulozit oblibene adresare a skakat do nich pres male
  vyvolavane menu. Predbezne doporuceny dalsi kandidat, ne schvalena volba.
- Po obnoveni adresare vratit kurzor na posledni polozku podle jmena,
  i kdyz se poradi zmenilo pridanim nebo odebranim jinych polozek.
- Soucet velikosti oznacenych souboru pred stahovanim; vyuzit dostupna
  metadata LIST, pro NLST nejdrive upresnit dostupnost velikosti.
- Strucny vysledek prenosu: pocet dokoncenych souboru, bajty, cas,
  prumerna rychlost.

Preference: usporny kod, logika/data pokud mozno v bance 6, nezahlcovat
hlavni obrazovku dalsimi trvalymi udaji. Pametova narocnost a konkretni
proveditelnost techto navrhu zatim nebyly overeny ve zdrojich.
Dalsi krok: vyckat na uzivateluv vyber funkce nebo vysledky domaciho testu;
bez dalsiho pokynu nic z tohoto seznamu neimplementovat. V tomto kroku
zmenen pouze checkpoint, bez noveho commitu/pushe.

## 30. 11. 2026: optimalizace commitnuta a pushnuta

Commit 077e9e5 (Speed up banked directory traversal and loading) obsahuje
optimalizace, aktualni TAPy, srovnavaci baseline a testy. Push na
origin/fix-ftp-directory uspesny, vetev posunuta z 5586068 na 077e9e5.
Uzivatelske mereni nacitani skoro 65 KB: priblizne 5 -> 4 s.
Zadne dalsi zasahy do kodu v tomto kroku. Dalsi prace podle nove domluvy;
pripadne nejprve profilovat metadata LIST a redundantni prepinani bank.

## 30. 11. 2026: optimalizace schvalena k publikaci

Uzivatel potvrdil nacitani skoro 65 KB za 4 s oproti predchozim 5 s
(20 % kratsi cas) a vyslovne zadal commit + push s popisem novinek.
Hotovo: aritmeticky item_add/sub, rychla cesta dr5_all/gfn_next,
LDIR pro jmeno v jedne bance, bezpecne hranice a plna RAM. +92 B pevne
RAM, banka6 beze zmen. Oba buildy a 59 regresnich behu prosly; benchmark
pocita instrukce, nikoli cas celeho prenosu. Zachovany srovnavaci TAPy,
symboly, benchmark a vysledky. Zadna dalsi optimalizace do tohoto kroku.
Dalsi krok: commit a push na origin/fix-ftp-directory, overit shodu HEAD.
Pripadnou dalsi optimalizaci nejdrive zmerit; organizace UI a kopirovani
adresaru zustavaji odlozene.

## 30. 11. 2026: uzivatelske mereni nacitani adresare S

Uzivatel po vyzkouseni optimalizace hlasi zkraceni nacitani adresare S
ze zhruba 5 s na 4 s (o 1 s / 20 % kratsi cas). Jde o cas nacitani,
ne o porovnani vyhledavani pismene S. Stara verze hledani zmerena nebyla.
CPU frekvence, LIST/NLST rezim a dalsi podminky tohoto mereni nejsou
v teto zprave uvedeny; neodvozovat je jako potvrzene.
Optimalizace zustava necommitnuta. Dalsi krok: podle dalsi domluvy
uzivatele, pripadne commit/push po jeho pokynu. Organizaci UI ani dalsi
optimalizace v tomto kroku nemenit.

## 30. 11. 2026: optimalizace bankovaneho adresare pripravena k HW testu

Implementovany oba schvalene pristupy: item_add/item_sub pocitaji posun
pres DIR128_ADD_DE/SUB_DE bez pruchodu bajtu zaznamu, vcetne vice bank.
Prijimaci smycka dr5_all pouziva INC HL/LD A,H/OR A a vola parser-safe
helper jen pri prekroceni #FFFF. gfn_next ma obdobnou rychlou cestu.
Kopirovani jmena v jedne bance pouziva LDIR, pres hranici zustava
kontrolovany pruchod. Ostatni volani se nemenila plosne: parser jinde
potrebuje zachovat AF a obecne helpery maji odlisne kontrakty.
Rust kodu +92 B pevne RAM, banka6 beze zmen. Pevna RAM je nutna pro
kod pristupujici do prepinanych bank adresare.

Puvodni overene TAPy a symboly z HEAD 5586068 ulozeny pred upravou do
tests/directory-speed-baseline/. Nove TAPy jsou v koreni projektu.
Mereni tests/directory_speed.cjs pocita vykonane instrukce, NE takty
ani cas celeho FTP prenosu. UI, fyzicke bankovani a sit jsou simulovane.
Stejny vysledek BSD/ESX, 4 banky, asi 61 KB stejnych dat pred/po:
FIND S NLST 718 polozek/239 shod: 1068796 -> 192810 instrukci (-81.96 %).
FIND S LIST 587 polozek/195 shod: 1412724 -> 462339 (-67.27 %).
Ukladani 62000 prijatych bajtu: 1488024 -> 682072 (-54.16 %).
Vysledky/shody/data overeny; JSON v tests/directory-speed-results.json.
Dalsi vlastni testy pro kazdy DOS: 480 aritmetickych hranicnych pripadu,
112 kopirovani vcetne prechodu a 1 uplne zaplneni 64 KB (vsechny bajty).
Kompletni regrese: 59 behu, 1191061 kontrol, 0 selhani. Oba buildy bez
chyb/varovani, git diff --check cisty. Vysledek sady v
 tests/directory-speed-regression-results.json. Bez noveho commitu/pushe.

Dalsi krok: uzivatel zmeri starou a novou SARA_ESX_LOADER.tap na stejnem
ZX, frekvenci CPU, serveru, adresari a LIST/NLST rezimu. Oddelit cas
nacteni adresare od nasledneho I -> S -> Enter; overit stejny pocet shod,
SS+I, sipky/J pres hranice bank a zacatek/konec seznamu. HW cas zatim
nemeren, procenta instrukci nejsou prislibem stejneho zrychleni v sekundach.

## 30. 11. 2026: overena verze commitnuta a pushnuta

Kod, testy a TAPy ulozeny commitem f7d345e (Add cyclic find-next navigation
and search result position) na vetvi fix-ftp-directory. Push na
origin https://github.com/milan-stava/Sarah_128.git uspesne dokoncen;
vzdalena vetev posunuta z 9c1af44 na f7d345e.
Uzivatel funkcnost potvrdil. Tento checkpoint pouze zaznamenava vysledek.
Dalsi prace az podle dalsi domluvy: kandidat je zrychleni item_add;
organizace obrazovky a kopirovani slozek zustavaji odlozene.

## 30. 11. 2026: uzivatel overil verzi a schvalil commit/push

Uzivatel potvrdil funkcnost aktualni verze (SS+I od posledni shody,
n/N v puvodnim poli, cislovani od 0) a vyslovne zadal commit a push.
Organizace obrazovky zustava na pozdeji, ted ji nemenit.
Pripraven snapshot vetve fix-ftp-directory vcetne dosud necommitnuteho
BIOS21 a startup CFG, souvisejicich testu a aktualnich TAPu; tyto zmeny
jsou soucasti otestovaneho sestaveni. Predchozi buildy i cilene testy
prosly, potvrzeni uzivatele je nove oproti starsim checkpointum.
Dalsi krok: vytvorit commit, pushnout na origin/fix-ftp-directory a
zkontrolovat shodu lokalniho a vzdaleneho commitu. Zadna reorganizace UI
ani optimalizace item_add v tomto kroku.

## 30. 11. 2026: SS+I pokracuje od ulozene shody, n/N v puvodnim poli

Uzivatel potvrdil funkcnost cislovani 0.. a zmenil chovani SS+I:
rucni pohyb kurzoru nesmi posunout zacatek dalsiho hledani. SS+I nyni
obnovi ulozenou adresu i banku posledni shody a pokracuje od ni.
Po rucnim pohybu se nedela celkovy prepocet. Prepocet zustava jen po
invalidaci/vymene adresare; stary pointer se tehdy nepouzije.
Zrusen samostatny radek Find: n/N. Puvodni pole poctu na predposlednim
radku (sloupec 50) nyni zobrazuje n/N pri aktivnim hledani, jinak pocet
oznacenych. Rucni pohyb zachovava udaj o posledni shode; znacky ani
mark_counter se nemeni. Novy potvrzeny dotaz zneplatni predchozi stav.
Tisk pres prn_mark_items presunut do banky 6, cele pole ma 14 znaku.
Banka6 mensi o 35 B proti predchozimu buildu: BSD 4722 B, ESX 3724 B.

Overeno oba buildy bez chyb/varovani a git diff --check. Pro kazdy DOS
item_position 48010 kontrol/3580 pohybu; find_input 1386 kontrol.
Test rucniho pohybu potvrzuje navazani na posledni shodu a nejvyse
jednu kontrolu jmena pri sousednich shodach, bez prepocitani seznamu.
Testy rovnez pokryvaji obtoceni, nulove/jedine shody, reset, znacky,
formatovani na puvodnim radku a SS+I bez predchoziho dotazu.
Aktualni oba SARA_*LOADER.tap pripraveny. HW test nove upravy jeste ne.
Dalsi krok: uzivatel overi SS+I -> rucni presun -> SS+I a n/N na
predposlednim radku. Commit/push az po jeho potvrzeni, dosud neproveden.
Optimalizace item_add a kopirovani slozek zustavaji dalsimi kroky.

## 30. 11. 2026: poradi shod Find n/N a SS+I bez dotazu dokonceny

Uzivatel schvalil jednosmerne cyklicke SS+I a pozaduje poradi shody/total.
Doplnen radek Find: 1/11 ve spodni vstupni oblasti; I prevezme total
z dokonceneho hledani, SS+I zvysuje poradi a obtaci na 1. Bez shod 0/0.
Stav v bance 6 nezavisi na mark_counter ani na rucnich znackach.
Po rucnim presunu kurzoru se stary udaj skryje; dalsi SS+I jednorazove
prepocita poradi i total. Dalsi stisky uz zastavi na dalsi shode.
Vymena adresare invaliduje vysledky (text zustava), dalsi SS+I prepocita.
SS+I bez ulozeneho dotazu otevira stejne zadani jako I; zruseni nic nemeni.
FIND nyni overuje existenci prvni skutecne polozky pres item_add;
v prazdnem adresari nezpracovava koncovy zaznam jako jmeno.
Napoveda doplnena. Prirustek proti predchozimu SS+I: banka6 +294 B,
pevna RAM +9 B. Banka6 BSD 4757 B, ESX 3759 B.

Overeno: oba buildy 0 chyb/varovani, git diff --check cisty.
Pro kazdy DOS: item_position 44830 kontrol/3580 pohybu, find_input 1386
kontrol. Testy zahrnuji cyklus poradi, nulove/jedine/vicenasobne shody,
vice bank, zachovani znacek, zmenu pozice/reset, zadani bez dotazu,
zruseni zadani a jediny vypis po hledani. HW test zatim neproveden.
Pripraveny SARA_ESX_LOADER.tap 28534 B a SARA_LOADER.tap 29532 B.

DOMLUVA: commit a push az po potvrzeni funkcnosti uzivatelem. Zatim
necommitovat/nepushovat. Predchozi rozpracovane zmeny zachovany.
Dalsi krok: uzivatel na ZX overi J 0/1, SS+I pred prvnim I, I a
cyklicke SS+I s Find n/N, jediny vypis; pak commit a push dle domluvy.
Napad na dalsi samostatnou optimalizaci: item_add prochazi delku jmena
po bajtech pres DIR128_INC_HL; proverit aritmeticky skok s osetrenim
hranice banky. Dale zmerit redundantni PAGE128 a cas prijmu/parsu LIST.
Zatim zadna takova optimalizace neimplementovana; kopirovani slozek odlozeno.

## 30. 11. 2026: SS+I a jediny vypis po I dokonceny

SS+I (#7F dle iiss) hleda od nasledujici polozky podle find_cache,
pri konci obtoci adresar, zastavi na prvni shode. Jednopismenne hledani
zachovava semantiku I (zacatek jmena), delsi text je podretezec, bez
rozliseni velikosti pismen. '..' preskakuje. Bez dalsi shody zachova
vybranou polozku. Nemeni znacky ani mark_counter, nepotrebuje FTP.
Smycka, normalizace a porovnani navratove pozice jsou v bance 6;
pevna RAM obsahuje jen obsluhu klavesy a thunky pro bankovany adresar.
Proti buildu s cislovanim 0 pridano 102 B v bance 6 a 58 B kodu v pevne
RAM (TAP hlavni blok ma stejnou delku diky zarovnani). Banka 6 BSD
4463 B, ESX 3465 B. Predchozi rozpracovane zmeny zachovany, bez commitu.

Opravena navratova cesta I: drive JP do rutiny koncici RET, nyni CALL
s explicitnim navratem do key_loop. Regrese skutecneho dispatch pro I
 i SS+I overuje prave jeden print_page a navrat ke klavesnici.
Oba buildy bez chyb/varovani, git diff --check cisty.
Z80 testy pro kazdy DOS: item_position 34857 kontrol/3580 pohybu;
find_input 1386 kontrol. Testovano dalsi/posledni/jedina/zadna shoda,
obtaceni, prazdny dotaz/adresar, rucni znacky, vice bank, J a historie.
Pripraveny SARA_ESX_LOADER.tap (28240 B), SARA_LOADER.tap (29238 B).
Na realnem ZX nove zmeny zatim neovereny.
Dalsi krok uzivatele: otestovat J 0/1, I s vice shodami, opakovane SS+I
vcetne obtoceni a jedine shody; po I overit jediny vypis adresare.
Kopirovani adresaru zustava odlozene.

## 30. 11. 2026: cislovani polozek od nuly dokonceno

Uzivatel potvrdil funkcni J a odlozil kopirovani adresaru na pozdeji.
Zobrazeni i vstup J nyni pouzivaji '..' = 0, prvni skutecna polozka = 1.
Interni item_counter/cache a historie zustavaji 1-based; nula je invalid.
Zmena pouze v bance 6, napoveda upravena. Banka 6 proti predchozimu
buildu mensi o 2 B: BSD 4361 B, ESX 3363 B (kratsi text zadani).
Oba buildy bez chyb a varovani. Aktualni oba SARA_*LOADER.tap sestaveny.
Z80 item_position regresni testy: 33901 kontrol a 3580 pohybu pro kazdy
DOS; overeny J 0, hranice seznamu, neplatne vstupy, LIST/NLST, historie,
FIND, prechody bank a formatovani. Na realnem ZX tato zmena neoverena.
Predchozi rozpracovane zmeny BIOS21/startup CFG zachovany, bez commitu.

SS+I zatim NENI implementovano. Uzivateli vysvetlen navrh: I dale projde
cely seznam, oznaci a spocita shody; SS+I hleda ulozeny text od dalsi
polozky do prvni shody, na konci jednou obtoci seznam, nemeni pocet ani
znacky. Pouzit text, nikoli znacky, ktere muze uzivatel rucne zmenit.
Dalsi krok: overit na ZX J 0 -> '..', J 1 -> prvni skutecna polozka;
pote navazat implementaci SS+I podle domluvy.

## 30. 11. 2026: navrh dalsich funkci Sary128

Uzivatel chce dalsi nalezeny vysledek (navrh SS+I), skok na zadane cislo
polozky a kopirovani celych adresaru; pokud mozno kod v bance 6.
Overeno ve zdrojich: I oznacuje shody a skoci na prvni, find_cache v bance6
uchovava posledni dotaz. Znacky sdili rucni oznacovani, nelze je bez
dalsiho povazovat za stabilni seznam vysledku hledani.
J/skok na cislo UZ existuje (jump_item_bank v item_position_bank.asm),
vcetne kontroly rozsahu; synteticke ".." ma cislo 1.
Existujici symboly: program_page_len BSD #110B=4363 B, ESX #0D25=3365 B.
Zbytek banky slouzi take CFG/help workspace, neni automaticky cely volny.

Navrh (dosud neschvalena implementace): SS+I znovu hleda ulozeny text od
nasledujici polozky, na konci jednou obtoci seznam, nemeni rucni znacky.
Ridici logika a stav v bance6; pristup k bankovanemu adresari pres male
sluzby v pevne RAM, ktere obnovi banku6 pred navratem.
Kopirovani stromu: nejdrive upresnit smer a cilovy DOS; navrh prvniho
rozsahu FTP -> ESXDOS, vcetne podadresaru, prazdnych slozek a BREAK.
Nezaměnovat ESXDOS strom za odlisne moznosti BS-DOS.
Zadne zmeny zdrojaku/buildy v tomto kroku. Dalsi krok: odpoved uzivatele
na smer kopirovani a volbu prvni implementovane funkce.

## 28. 11. 2026: hlaseni odeslano Janovi, cekame na odpoved

Uzivatel potvrdil, ze Janovi (LMN) sam odeslal pripravene hlaseni chyby
pasivniho prijmu ESP8266 v emulu 2.69/2.79. Asistent nic neodesilal.
Cekame na odpoved nebo opravenou verzi; oprava zatim neni potvrzena.
Uzivatel chce LMN emulator vyuzivat pro prubezny vyvoj Sary128.
Dalsi krok po dodani verze: spustit SARA_ESX_LOADER.tap, overit LIST,
zachovani neprectenych dat po remote close a opakovane nacitani adresare
v TX/RX zaznamu. Casovani UART a skutecny ESP pak overit take na HW.
Zdrojaky ani buildy Sary se v tomto kroku nemeni.

## 28. 11. 2026: stejna chyba pasivniho prijmu potvrzena i v LMN 2.79

Po hlaseni prazdneho adresare uzivatel otevrel Terminal; oba smery
precteny pres UI Automation z okna eLeMeNtEmu 2.79, PID 16956.
MB03+ UART 3456000 Bd. RX posledniho LIST: +IPD,1,1460,
+IPD,1,1091, 1,CLOSED, pak +CIPRECVLEN:63,0,0,0,0.
Ridici odpoved obsahuje 150 a 226 Directory send OK; data kanal1=0.
V zachycenem TX neni CIPRECVDATA=1; CIPCLOSE=1 posila ZX az pozdeji.
Jev 2.69 tedy trva i v 2.79. Spojeni UART funguje, data se ztraci
z hlasene dostupnosti na rozhrani emulovaneho ESP po remote close.

Dukaz doplnen do tests/lmn-directory-20261128.txt, bez hesel.
Kod/buildy Sary ani HW nastaveni nemenene, puvodni dirty zmeny zachovane.
Presna pricina uvnitr emulatoru (zahozeny buffer vs chybne CIPRECVLEN)
stale neprokazana. Dalsi krok: s LMN proverit disconnected/CIPRECVLEN/
CIPRECVDATA, pripadne dodat zdroje emulatoru a rizeny reprodukcni test.
Zadna zprava LMN nebyla odeslana, zadny novy build ani commit.

## 28. 11. 2026: uzivatel potvrzuje zprovozneni nastaveni emulu 2.79

Po hlaseni, ze Sara nenachazi rychlost, uzivatel napsal "jo, uz to jede"
a chce spustit Saru128. Presna zmena nastaveni neni dolozena.
Byl videt dialog eLeMeNt ZX SetUp s rezimy UART MB03+ via USB2 to PC,
UART MB03+, UART ZXUNO a UART ZX128-AY. Vybrany rezim nebyl spolehlive
precten; ulozene INI melo serial device=esp, usb=true, wifi fitted=true.
Nic z toho samo o sobe nedokazuje pricinu ani presne uspesne nastaveni.
Asistent nastaveni nemenil. Dalsi krok: spustit SARA_ESX_LOADER.tap,
pri prazdnem adresari jednou R a ponechat emulator otevreny pro srovnani
TX/RX. LIST v 2.79 dosud nepotvrzen; neoznacovat chybu 2.69 za opravenou.

## 28. 11. 2026: nova verze LMN emulu 2.79 - nastaveni Wi-Fi

Pres UI Automation overeno bezici eLeMeNtEmu 2.79 (PID 16956).
Otevren Wi-Fi Network: SSID LMN, Any other SSID can be joined too = On.
Stav modulu: joined eLeMeNtEmu, 0 connection(s), 115200 Bd.
Dialog vysvetluje virtualni AP, pristup do site pres sitove pripojeni PC.
Heslo necteno, nastaveni nemeneno. Dalsi krok: potvrdit OK, spustit
SARA_ESX_LOADER.tap a R, potom porovnat UART zaznam s chybou verze 2.69.
Funkcnost LIST v 2.79 zatim neoverena.

## 28. 11. 2026: Sara v LMN emulatoru - data LIST zmizi z hlasene delky po CLOSED

Uzivatel potvrdil, ze ESXDOS spousti SARA_ESX_LOADER.tap, nikoli samotny
SARAH12ESX.tap. Predchozi odpoved v tomto vlakne vychazela ze stareho D1
stavu a byla opravena. Aktualni kompletni ESX loader ma 28140 B.

Primo pres Windows UI Automation a snimky oken proveren bezici
eLeMeNtEmu 2.69 (elementemu.exe, PID 19408 v teto relaci).
Debugger #93AD odpovida inkey/ii3 aktualniho ESX listingu. Server vraci
PWD/NOOP, Sara je prihlasena; adresar ma jen "..", Dirs 0 / Files 0.
Terminal ma oba smery MB03+ UART 3456000 Bd. Z jeho dosavadniho zaznamu:
RX +IPD,1,1460; +IPD,1,1091; 1,CLOSED; potom CIPRECVLEN hlasilo kanal1=0.
TX predtim neobsahuje zadne CIPRECVDATA=1. Ridici kanal normalne predal
150 a 226 Directory send OK. Stejny jev je ve dvou zachycenych LIST.

Dolozen problem rozhrani emulovaneho ESP pri pasivnim prijmu po uzavreni
TCP. Silne podezreni: emulator zahazuje buffer nebo nehlasi delku pro
uzavreny socket. Ktera z variant plati, zatim neovereno ze zdroju.
Specifikace ESP8266 Non-OS vyzaduje zachovat buffer po odpojeni.
Samostatny reprodukcni vyrez bez hesel: tests/lmn-directory-20261128.txt.

Zdrojaky ani buildy Sary nemenene, vsechny predchozi dirty zmeny zachovane.
Emulator nebyl resetovan ani nove spousten; jen Memory prepnuto na Terminal.
Uzivatel nabidl novy start, zatim nebyl potreba.
Dalsi krok: proverit implementaci pasivniho RX/disconnect v LMN emulatoru
nebo udelat rizeny test CIPRECVLEN a CIPRECVDATA po remote close, pred
AT+CIPCLOSE. Pripadne predat pripraveny reprodukcni vyrez LMN; nic se
nikomu neposilalo. Stare HW problemy tim nejsou vysvetlene ani opravene.

## 26. 11. 2026: BomberNet 05 - ASM herni krok pro ZX128

D:\zx\projekty\wifi\Bombernet\test-tap\05-rychlejsi-logika.tap.
Draw_players prepsano do Z80 ASM (postavicky a detekce zasahu, puvodni
pravidla). Sestaveni s -DBOMBERNET_FAST_PLAYERS, adaptace z 04, banka 6 z 01.
Emulace pri 3,5 MHz dm4: draw_players 3,04 -> 0,59 ms, median od vstupu po
hotovy obraz vcetne barev 30,0 -> 27,1 ms. Vsech 7 dostupnych offline
replayu: shoda referencnich hashu a celeho obrazu oproti 03. 05 HOST + 03
JOIN: 96 kroku, 6 shodnych hashu, zadny abort/ztrata FIFO, oba 180 -> 120 ms.
04 se pri coop4 replayi odchylila od reference od snimku 304; 03 a 05 OK.
TAP XOR a adresy overeny. HW zatim neovereno. Dalsi krok: na ZX zkusit
05 vs 01 offline pri stejnem beznem taktu; 05 pouzivat namisto 04.

## 26. 11. 2026: BomberNet na ZX citelne lepsi v 20 MHz

Uzivatel hlasi lepsi hratelnost pri prepnuti ZX na 20 MHz. Neni dolozeno,
zda bez prepnuti mistnosti, se stejnym delayem a v kterem TAPu. Kod drzi
herni takt pres ROM FRAMES (3 TV snimky); turbo zkracuje praci ZX uvnitr
kroku a muze zmenit i okamzik obsluhy site a rezervu pro adaptaci.
Uzivatel potvrdil subjektivne lepsi odezvu v 20 MHz i offline. Sit tedy
neni nutnou podminkou zpozdeni. Upstream nameril v emulaci ZX u dm4
median 32,9 ms od nacteni vstupu po dokonceni obrazu. Nas konkretni
hardware zatim bez casovani. Dalsi krok: stejnym offline replayem pri
bezne rychlosti zmerit zvlast logiku a flush po nacteni vstupu, najit
nejdrazsi rutinu a overit shodu obrazovek i hashu pri pripadne ASM uprave.

## 26. 11. 2026: BomberNet 04 - zkracovani prodlevy pri hostovani ZX

V D:\zx\projekty\wifi\Bombernet\test-tap je 04-adaptivni-odezva.tap.
ZX128 jako host driv konzervoval prodlevu z lobby. 04 v Z80 ASM pouziva
stavy a pravidla existujici adaptace protokolu. Banka 6 je binarne z 01.
V ARM/6502 ani 48K host adaptace se nic nemenilo. Cache ZX ma porad
32 zaznamu, kazdy bez jednoho dosud nevyuziteho bajtu.
Emulace: 04 HOST, 03 JOIN, 4 hraci/2 klienti, cilene nastaveny start
180 ms, potom oba 120 ms; 150 kroku, 9 shodnych hashu, FIFO a abort 0.
Rezerva zasobniku 04 byla 52 B, TAP XOR a adresy overeny. HW neovereno.
Dalsi krok: 04 zvolit na ZX jako HOST, stejni hraci jako u 01, po startu
nechat aspon 10 s bezet. Pri JOIN o delayi dale rozhoduje vzdaleny host.

## 26. 11. 2026: HW porovnani BomberNet 01 vs 03

Uzivatel na ZX subjektivne nepozoruje rozdil 01 vs 03. Prodleva stisku
pretrvava. C64 ted nema. Presne casy, lobby DELAY a pocet zarizeni v tomto
A/B testu nezname. Predchozi 4hracovy emulovany test mel dva ZX klienty
po dvou hracich, ne ctyri samostatna sitova zarizeni.
Dalsi krok jen pokud chce overit vliv poctu hracu: s 01 porovnat tempo
pri drzenem smeru ve dvou a ve ctyrech sitovych klientech se stejnym hostem.
Uprava UART se pocitove neprojevila; zadny dalsi build v tomto kroku.
C64 v0.3.0 pouziva znakovou obrazovku, VIC-II HW sprity vypina pres D015=0.
Dokumentovana doba flush je 14,3 ms C64 a 16-17 ms ZX v emulaci.

## 23. 11. 2026: BomberNet ZX128 - tri TAPy pro kratky A/B test

Oddeleny klon D:\zx\projekty\wifi\Bombernet, tag v0.3.0 (b8f0900).
V test-tap jsou 01-original-v0.3.0.tap (oficialni ESP-01), 02-diagnostika.tap
(Z80 barvy okraje, puvodni binarni bank6) a 03-rychlejsi-prijem.tap (Z80
prime cteni UARTu s kontrolou preteceni, bez zmeny protokolu). Nove TAPy
sestaveny Windows z88dk 2.5. Overeny XOR soucty, adresy bloku, shoda novych
TAP dat se sestavenymi binarkami a pamet banky 6. Navod v TEST-ZX.md.

Emulovany 4hracovy lockstep 02 proti 03: 160 kroku, 10 shodnych hashu,
bez abortu a ztrat FIFO. Test odhalil malou rezervu zasobniku prvniho 02,
znacky zmenseny. Finalni 02 proti 03: 64 kroku, 4 shodne hashe, bez
abortu a ztrat FIFO. Rezerva zasobniku 66 B (02) a 96 B (03). Struktura
finalnich tri TAPu overena. Na skutecnem HW zatim netestovano. Dalsi krok:
stejny host a hraci, porovnat 01 vs 03 po 30-60 s, zapsat lobby DELAY a
odezvu. 02 natocit jen pri nejasnem vysledku. Jedna posledni zkouska s C64
jako hostem, pokud drive hostoval jiny stroj. Bez zlepseni skoncit.

## 23. 11. 2026: BomberNet v0.3.0 - staticka diagnostika odezvy ZX

Pres GitHub byly overeny zdroje tagu v0.3.0 a build recepty ZX 48K,
ZX 128K ESP-01 a C64. Release stranku se nepodarilo nacist primo. Zdroje
jsou pro analyzu dostupne; mistni build ani mereni na HW neprobehly.
Hra sdili jadro v C, ZX uz pouziva Z80 ASM pro cast vykresleni a sitovy
ovladac ESP-01. Bomber.asm je puvodni Sharp MZ-700, ne aktualni sitova hra.

Obe platformy jedou lockstep s hernim krokem 60 ms. ZX ma v plat_config.h
PLAT_NET_NO_ADAPT pro oba buildy: jako host po startu drzi delay z lobby,
jako joiner prebira delay hosta. C64 muze delay za hry upravit. V jedne
mistnosti je po prevzeti delaye cislo spolecne. C64 obsluhuje WiC64/UCI na
pozadi, ZX128 pumpuje UART synchronne v tcp_send/tcp_recv. Dopad na HW
zatim nezmereny. Herni zdroje ani rozpracovana Sara se neupravovaly.

Uzivatel potvrdil ZX 128K s ESP-01 a stejnou mistnost s C64, Sharpem
a SAPI. DELAY 180-240 ms, C64 i tak sviznejsi. Spolecny lobby delay
odpovida 3-4 hernim krokum a sam rozdil ZX/C64 nevysvetluje. Vstupy jdou
binarne pres WebSocket, ESP pouziva transparentni TCP; pri modelovych
115200 Bd trva odvysilani 12 B asi 1 ms. Zbyva zjistit cas cekani na data,
fazi kroku a cas vykresleni. HW/firmware C64 a role hosta neznamy.

Doplneny audit v0.3.0: ZX cte klavesnici primo, jednou za 60 ms. Pohyb
na ZX i C64 probiha ob krok. ZX128 ma neblokujici AY. Pri doplneni
WebSocket RX ZX prepina banku 6 a kopiruje pres mezibuffer. Net_poll nejdriv
obslouzi vsechny dostupne zpravy, pak overi uplnost prave cekaneho kroku.
Na HW zmerit zvlast cekani na sit, kompozici, logiku a vykresleni. Podle
vysledku v ASM zkratit binarni prijem nebo nejdrazsi herni rutinu.

Dalsi krok: v jedne mistnosti natocit obe obrazovky a stisk. Zkusit
stejnou postavu sledovat na ZX i C64 pri stisku na ZX, pak obracene pri
stisku na C64. Opakovat s bombou (akce v kazdem kroku) a pohybem (ob krok).
Pripadne v ASM merit stisk, odeslani, dojeti net_poll, zacatek/konec flush.
Zasah delat v oddelene kopii tagu a overit crossplay/hash.

## 21. 11. 2026: Amstrad CPC DSK archiv roztriden

Z archivu tosec-amstrad-cpc-games-dsk_202603.zip byl zpracovan vnoreny RAR
a 4669 ZIPu. Vsech 4669 DSK souboru je rozbaleno do
D:\zx\parties\speccy party 2026\201126\Amstrad\Tosec\, do slozek A-Z
a 0-9 s pocty v nazvech; diakriticka pocatecni pismena jsou normalizovana
(Ś patri do S). Kazdy ZIP obsahoval prave jeden DSK, nazvy nekolidovaly.
Pocty souboru ve vsech cilovych slozkach byly overeny, docasna data uklizena.
Archiv zustal nedotcen a rozpracovane zmeny projektu nebyly meneny.
Dalsi krok: vyzadat od uzivatele pripadne dalsi upresneni.

## 10. 11. 2026: HW PASS - Default=1 profil a automaticke pripojeni BSDOS

Po oprave Default=1 v jeho CFG uzivatel potvrdil: "bomba, uz to jede".
HW OVERENO na BSDOS: prevzeti vychoziho profilu/Host z CFG a automaticke
pripojeni pri startu. Pozorovany stary Host vysvetluje chybejici Default=1.
Uzivatel spravne poznamenal, ze to mohlo fungovat uz drive; predchozi
verze s opravenym CFG se netestovaly, proto pricinu neuspechu nepripisovat
s jistotou recovery ceste. Oprava te konkretni cesty byla overena modelove.

HW bod9 je overen JEN v zakladni uspesne BSDOS vetvi. Zbyva A=NO a nasledne
L/SS+L, opakovany start bez reloadu, zdrava existujici relace, orphan recovery
a ESXDOS. Puvodnich8 HW bodu neoznacovat za splnene bez dalsich vysledku.
Produkce v projektu/FTP nadale TAP29138B BSD,28140B ESX, zadny novy build,
commit ani push. Posledni commit9c1af44, BIOS21/startup opravy rozpracovane.

## 10. 11. 2026: zjistena chybejici Default=1 v CFG na HW

Uzivatel hlasil stary Host i po opravene TAP29138B. G profily nacita,
adresar po startu neni (puvodni Host je neplatny). Po dotazu na oznaceni
profilu VYSLOVNE potvrdil: "aha, neni tam 1" u radku Default.
To vysvetluje toto hlaseni: G prochazi Name= vsech profilu, startup parser
vybira pouze presny Default=1, jinak spravne ponecha ulozene hodnoty.

Dalsi krok: na BSDOS disku v sara.cfg nastavit Default=1 u pozadovaneho
profilu, u ostatnich Default=0, ponechat A=YES pro auto login a Saru znovu
spustit. Projektovy a FTP sara.cfg uz maji Default=1 u mobilniho profilu,
ale uzivateluv CFG na skutecnem disku se muze lisit. CFG neprepisovat bez
znalosti jeho vybraneho serveru/udaju. ZADNA dalsi zmena produkcniho ASM
ani diagnosticka TAP v tomto kroku; navrhovane chybove hlasky nepridany.
Predchozi oprava skutecne nalezene recovery cesty zustava zachovana.
Na FTP stale SARA_LOADER.tap29138B / SARA_ESX_LOADER.tap28140B.
HW bod9 CEKA na retest s opravenym Default=1; ostatnich8 stale neovereno.

## 10. 11. 2026: opravene preskoceni CFG pri startup recovery, nova TAP29138B

Uzivatel potvrdil stejny HW problem i s aktualni TAP29129B ze4:09:
vychozi Host, profil nepouzity. G profily z CFG nacita. Jeho poznamka
"YES/NO uz ne" znamena potvrzeni po vyberu profilu, NIKOLI poruchu klavesy A.
V kodu Y/N jen pri prechodu ze zdraveho FTP prihlaseni na jiny server;
bez prihlaseni vyber pres G/ENTER spousti SS+L primo, bez otazky.

Nalezena konkretni nepokryta cesta: get_status_ftp pri opustenem DATA socketu
skace pres ftp_recover_session/error_handler do ftp_recovery_begin,
zahodi startup zasobnik a jde primo na auto_login. Navrat za get_status_ftp
a puvodni startup CFG call se nikdy neprovedou -> zustava puvodni Host.
To je dokazany problem v toku kodu; skutecny stav modulu pri HW pokusu
nebyl zachycen, proto zatim NETVRDIT ze cele HW hlaseni je vyresene.

Oprava: startup_cfg_pending na BFF0 nastaven pri kazdem vstupu6000,
zdrava relace jej zrusi; bank6 load_cfg_startup jej spotrebuje jednou.
Recovery po zavreni starych socketu/prepnuti baudu nejdriv prevezme cekajici
CFG a teprve pak rozhodne o loginu podle A. A=NO po uklidu skonci idle.
Runtime recovery s pending0 CFG nenacita a nepremapovava kvuli tomu banky.
Parser, cteni a prekresleni zustavaji v bance6; dole flag a ridici mosty.

Oba preklady0 chyb/varovani. 59 regresnich behu1162411 kontrol PASS;
startup_cfg BSD817/ESX803 vcetne skutecneho unwindingu recovery, A obou
hodnot a runtime bez reloadu CFG. Native BSDOS loader test zachovan.
Celkem proti stavu s BIOS21 pred dnesnimi startup upravami: +44B podC000
(43B v hlavnim kodu +1B ve vyhrazenem paging bloku), +24B banka6.
Volno doBFE0 BSD6140B/ESX6025B; banka6 BSD4363B/ESX3365B.

Obe FTP TAPy znovu aktualizovane a SHA256 shoda s projektem overena:
BSD SARA_LOADER.tap29138B, ESX SARA_ESX_LOADER.tap28140B.
Predchozi verze zalohovane v TEMP/sara-before-startup-recovery-<cas>/.
Dalsi krok: uzivatel znovu NAHRAJE29138B, overi Host z Default=1 a login.
HW bod9 ma neuspesny pokus29129B a CEKA na retest29138B; ostatnich8 stale
neovereno. Zadny commit/push. Pokud bude Host stale chybny, zjistit presny
stav A a CIPSTATUS nebo nacist CFG z jeho BSDOS disku; G funguje.

## 10. 11. 2026: HW hlaseni defaultni Host - na FTP byla stara TAP

Uzivatel hlasil BSDOS pipnuti pri hledani CFG, vychozi Host a nepripojeni
k profilu. VYSLOVNE potvrdil, ze Saru stahoval z lokalniho FTP.
Na D:/zx byla jeste TAP z5.11, nikoli opraveny start z10.11 (jine SHA256).
Ted aktualizovany oba FTP TAPy a SHA256 shoda s projektem overena:
SARA_LOADER.tap29129B, SARA_ESX_LOADER.tap28131B. Predchozi kopie v TEMP/
sara-before-startup-cfg-20261110-043412/. CFG na serveru ani disku nemenen.

Navic rozsiren startup_cfg.test.js: skutecne BS-DOS file_exist/load_init/
load_file/next_params a aktualni projektovy sara.cfg, simuluji se jen DOS
sluzby, UART stav a UI. Test717 kontrol PASS; skutecny parser pouzil profil
Default=1. Nejde o dukaz funkcnosti realneho diskoveho API na HW.
V teto diagnostice ZADNA dalsi oprava produkcniho ASM; potvrzena stara
distribuovana verze. Dalsi krok: uzivatel ZNOVU NAHRAJE novou TAP z FTP,
nejen spusti puvodni obraz v RAM, a overi Host/A a profil z CFG.
Pokud selze i aktualni sestaveni, proverit G a konkretni CFG na jeho BSDOS
disku. Dosavadni HW testy stale neoznacovat PASS. Zadny commit/push.

## 10. 11. 2026: start CFG podle zive FTP relace a volby A

Uzivatel chce pri KAZDEM spusteni bez FTP prihlaseni nacist platny profil
z CFG a automaticky pripojit podle A. Maximum nove logiky do banky6.
Hotovo pro oba DOSy: nacitani CFG odlozeno az po BIOS/baud inicializaci
a overeni get_status_ftp. Bez prihlasene relace startup_connection jednou
nacte Default=1 pres bank6 load_cfg_startup a prekresli nastaveni. Parser
validuje profil pred aplikaci, chybejici/neplatny CFG zachova ulozene hodnoty.
IX je po parseru explicitne obnoven. Opakovany start v RAM cte CFG znovu.

A=YES automaticky pripoji/prihlasi; A=NO zustane idle, neotevira rucni input,
neposila USER/PASS a neceka na AP. Zdrava prihlasena relace zachova nastaveni
i cache adresare. Obnova po chybe CFG nenacita, aby neprepsala zmeny z behu.
Priprava CIPMUX presunuta beze zmeny velikosti do connect_to_ftp_server,
aby pozdejsi explicitni L/SS+L po A=NO fungovalo i na modulu s CIPMUX=0.
Start nema dalsi duplicitni status dotaz; cekani na AP pri A=YES omezeno8x.

Proti predchozimu ROZPRACOVANEMU stavu s BIOS21 (nikoli HEAD s BIOS20):
+14 B podC000 a +15 B v bance6 pro oba DOSy. Volno doBFE0 BSD6169B,
ESX6054B; banka6 BSD4354B/ESX3356B. BIOS21 a ostatni rozpracovane zmeny
z 5.11 zachovany. Oba preklady0 chyb/varovani, TAPy v projektu aktualni.
59 regresnich behu, 1162197 kontrol PASS; nove startup_cfg.test.js 703
kontrol na kazdy DOS: statusy2/3/4/5/prihlaseno, A obe hodnoty, CFG platny/
chybejici/neplatny/bezdefaultu, opakovany start a manualni spojeni po A=NO.
Vysledky tests/startup-cfg-regression-results.json; modely nejsou HW testy.
Historicka BIOS-only izolace proti HEAD v testu nyní volitelna --bios-only;
bezne se stale kontroluje vlozeny BIOS21, struktura a checksumy TAPu.

Dalsi HW bod9: ukoncit FTP spojeni a spustit Saru znovu (i bez reloadu),
overit aktualni Default=1 z CFG, A=YES login/A=NO idle a nasledne L/SS+L;
chybejici/neplatny CFG, existujici zdrava relace, navrat po chybe bez reloadu
CFG. Puvodnich8 HW bodu stale CEKA, zadne vysledky uzivatel neoznamil.
Zadny commit/push ani nova kopie FTP v tomto kroku. Posledni commit9c1af44.

## 5. 11. 2026: BIOS 2.1 vlozen do Sary 128 a TAPy na lokalnim FTP

Na vyslovnou zadost uzivatele nahrazen pouze aktivni INCBIN v
sarah_ftp_client.asm: WifiBios20_MB_EL.cod -> WifiBios21_MB_EL.cod.
Nova binarka ma 566 B (+22 B), verejne vstupy/ABI zustavaji stejne.
Puvodni binarka 2.0 zustala zachovana. Zadna dalsi zmena aplikacniho ASM.

Hotove a sestavene bez chyb/varovani:
- BSDOS SARA_LOADER.tap 29114 B (bank6 4339 B), volno pred BFE0 6183 B.
- ESXDOS SARA_ESX_LOADER.tap 28116 B (bank6 3341 B), volno 6068 B.
- CODE-only SARAH12BSD.tap a SARAH12ESX.tap take aktualni.
Celkovy rozmer TAPu se nemeni kvuli pevnemu rozsahu hlavniho CODE bloku.
BIOS zabira v nem o22 B vice; bank6 i BASIC loader jsou beze zmeny.

Overeni: 57 regresnich behu, 1160835 kontrol, vse PASS. Testy cteji
novy BIOS21; z80-directory.js odvozuje vnitrni adresy RX/TX ze vstupni
JR/JP tabulky misto pevnych offsetu 2.0. ESX fixture upload_response
navic simuluje fClose (disk neni predmet UART testu). Test integrace
porovnal vlozeny BIOS, TAP checksumy a shodu vseho mimo oblast BIOSu
s HEAD 9c1af44; shodna je i bank6. Podrobnosti tests/bios21-integration-audit.md
s vysledky v tests/bios21-regression-results.json.

Uzivatel dodatecne schvalil vlozeni2.1 take do WiFi Setupu1.8 a kopii
hotovych TAPu na lokalni FTP. Setup: flash15578B, standaloneTAP15614B,
pod16384; 112 regresnich scenaru PASS, vlozeny BIOS a TAP payload overeny.
Samostatny BIOS21 ma129 regresnich scenaru, viz Wifi Setup/ver18/bios21_MB_EL.

FTP root D:/zx potvrzen z FileZilla konfigurace. Nahrany/zkopirovany
SARA_LOADER.tap, SARA_ESX_LOADER.tap a wifi_setup_standalone18.tap,
SHA256 shoda s projekty overena; viz tests/bios21-ftp-deployment.json.
Predchozi FTP soubory jsou zalohovane v TEMP:
sara-before-bios21-20261105-093523. Zadny commit ani push.

HW stav: vsech predchozich8 cekajicich HW bodu nize zustava NEOVERENO.
Uzivatel chce novy BIOS otestovat v Sare; zatim neoznamil vysledek.
BIOS21 opravuje hrany (prazdne bloky, FF rychlost, TX status), nelze
predpokladat, ze vyresi drivejsi chyby FTP toku nebo nestihani UARTu.
Dalsi krok: uzivatel otestuje nove TAPy BSD/ESX na MB/eLeMeNtu,
pripojeni/rychlost, adresar, download/upload a navrat po chybe.
Next port zatim nebyl proveden; aktivni vetev je stale MB/eLeMeNt.

## 2. 11. 2026: commit/push cislovani a J na zadost uzivatele

Uzivatel zadal commit a push soucasneho stavu na fix-ftp-directory.
Popis: Add directory item position display and jump by number.
Zahrnuty zdroje, menu/help, testy, audit, TAP/LST/SYM a vsech8 cekajicich
HW bodu. Vysledek overit git log/status a shodou HEAD s origin vetvi.
Zadny z cekajicich HW bodu zatim uzivatel neoveril.

Budouci ZX Next port: uzivatel uz ma vlastni Wi-Fi BIOS pro Next a doda ho.
Az ho doda, porovnat API/flags/baud/CPU ovladani se stavajicim BIOSem;
zatim zadne upravy pro Next nedelany, nepovazovat podobny UART za HW test.

## 2. 11. 2026: poradove cislo kurzoru a skok J hotovy, HW CEKA

Na zadost uzivatele doplnen 1-based item_counter (stale IX+35), vcetne '..',
vpravo5 sloupcu radku File/Start. Bez adresare0. Banka6 drzi posledni
potvrzenou pozici a dopocte jen rozdil; kurzor/sipky/page/FIND/navraty
aktualizuji pole pres draw_cursor, zmena File/Start pres prn_file_start.
Docasne pruchody tiskem/oznacovanim pocitadlo nerozhodi. Novy listing resetuje
cache. Hlavni logika v item_position_bank.asm, dole jen paging/step mosty.

Uzivatel dodatecne schvalil J-jump. J v menu i helpu; pracuje nad cached
adresarem i offline. Editor max5 znaku, sdileny cfg_decimal kontroluje cisla
a preteceni. Zruseni/prazdny/nula/necislo/nadpocet NIC nezmeni (posledni
upresneni uzivatele: NE skok na posledni). Platna polozka se ukaze nahore
stejne jako FIND pres existujici restore_dir_view. Bez noveho FTP dotazu.

Proti commitu f50f154 pro OBA DOSy: cislo +47B podC000/+194B banka6,
J navic +28B/+89B; CELKEM +75B podC000/+283B banka6.
Volno doBFE0 BSD6205B, ESX6090B; banka6 celkem BSD4339B, ESX3341B.
Oba preklady0 chyb/varovani. 61 starych regresi1107164 PASS; nove2 behy
po33685 PASS (3580 navigacnich kroku kazdy, 1000 polozek pres4 banky,
skutecny FIND a paginace, J LIST/NLST, neplatne vstupy); TAP handoff1071 PASS.
Podrobnosti tests/item-position-audit.md. Jeste zadne HW overeni tohoto kroku.
TAPy v projektu aktualni, HGFX vypnut; zadny novy commit/push ani FTP kopie.

Dalsi HW bod8: cislo pri sipkach/pages/FIND/CDUP/refresh/oznacovani/navratu
z TXT/screenu/helpu/CFG; J prvni/stred/posledni/presbanky a neplatne cislo,
nadpocet/overflow/BREAK; bez cached adresare J ignorovano. PUVODNICH7 bodu
nize zustava vsech NEOVERENO. Posledni commit/push stale f50f154.

## 2. 11. 2026: sedm cekajicich HW testu - NEPOVAZOVAT ZA OVERENE

Uzivatel ted nema moznost realne HW testovat a chce prejit na dalsi praci.
Nasledujicich 7 bodu zachovat pro pristi HW testovani. Odlozeni neni uspech.
Zaklad pro test: commit f50f154b650f6abd0ca5b1baa7384e165aabe3cb, uspesne
pushnuty na origin/fix-ftp-directory. BSD: SARA_LOADER.tap;
ESX: SARA_ESX_LOADER.tap. Automaticke modelove testy viz nizsi checkpoint.

1. Pripony/rolovani na obou DOSech: 1-3 znaky pevne zarovnane vpravo,
   dlouhy nazev X/Z roluje jen telo a ponecha priponu, delsi pripona roluje
   cele jmeno; adresar s teckou a soubor bez pripony.
2. BSD TAP: SS+T Delete a CS+T Run, vsechny4 kombinace; default Y/Y.
   Run=N vrati Saru a funkcni adresar; Delete maze jen puvodni TAP.
3. ESX ENTER TAP/SNA/Z80/TRD/SCL; SNAPLOAD a VDISK dle instalace;
   chyby se vraci bez zamrznuti; TAP se nemaze.
4. Lokalni G/K hlavne ESX: CFG vyber, ENTER login, BREAK obnova profilu;
   sara.hlp listovani vlevo/vpravo, BREAK navrat a funkcni kurzor/adresar.
5. Save V oba DOSy: zmenit nastaveni, ulozit a znovu nacist kompletni
   aplikaci vcetne banky6; overit nastaveni, G/K, text viewer; ESX vytvari
   SAR12SAV.tap. Overit i preruseni ukladani a bezpecny navrat.
6. ESX upload/download: maly, presne16384B, vicebankovy a pokud mozno
   prazdny soubor; shoda obsahu a funkcnost po prenosu. Drivejsi zakladni
   HW upload testy zustavaji platne, novy diskovy kod jeste neoveren na HW.
7. Menu oba DOSy: vsechny radky citelne bez prekryvu, dynamicke A/W stavy
   a BSD TAP volby na spravnych mistech.

Vsech7 bodu CEKA na HW. Dalsi prace nesmi tento seznam ztratit ani zmenit
stav na hotovo bez vysledku od uzivatele. Dalsi ukol zatim nebyl upresnen.

## 2. 11. 2026: uzivatel zadal commit a push celeho ESXDOS kroku

Commit zahrnuje ESX TAP/SNA/Z80/TRD/SCL loadery, nativni diskove opravy,
spolecne G/K, kompletni Save V vcetne banky6 na obou DOSech, menu/help,
odstraneni mrtveho kodu, testy a sestavene TAP/LST/SYM vystupy.
Cil fix-ftp-directory -> origin/fix-ftp-directory. Vysledek operace overit
pomoci git log/status a shody HEAD s origin/fix-ftp-directory.
HW testy uvedene nize stale cekaji; automaticke testy nejsou HW overeni.

## 2. 11. 2026: spolecne funkce 128K, Save banky6 a audit hotovy

ESXDOS: opravene lokalni cteni/zapis (cil C000, write flag0E, 32bit delky,
hranice16K, kratke I/O a zavirani); G CFG a K sara.hlp jiz pro oba DOSy.
V nove uklada komplet BASIC loader + hlavni kod + banku6 na obou DOSech.
BSDOS ponechava ROM vystup, ESXDOS M_TAPEOUT do SAR12SAV.tap. ROM BREAK/error
osetren ERR_SP, obnova stranky/IX/cache, ulozena kopie nema platnou dir cache.
Vetsina noveho kodu a vsechny hlavni menu texty jsou v bance6; treti radek
menu doplnuje chybejici kombinace. HGFX vypnut. Mrtve rutiny odstraneny
konzervativne, fallthrough zachovan. Podrobnosti tests/esxdos-port-audit.md.

Oba preklady 0 chyb/varovani. 61 regresnich behu / 1107151 assertions PASS,
navic TAP handoff1071 PASS. Endpointy ROM/disku modelovane, nove HW testy NE.
Proti stavu pred rozsirenim (jiz s ESX loadery): BSD podC000 -174B,
banka6 +524B (celkem4056B); ESX podC000 -163B, banka6 +1839B (3058B).
Volno doBFE0: BSD6280B, ESX6165B. Help do64 sloupcu, opravena i zastarala
veta o ponechani TAP (nyni se ridi SS+T/CS+T).

Pripraveny SARA_LOADER.tap (BSD) a SARA_ESX_LOADER.tap (ESX); male stare
SARAH12*.tap obsahuji jen hlavni blok, pro 128K pouzit komplet *_LOADER.tap.
Zadny novy commit/push ani kopie na FTP. Posledni commit stale f1badad.
Dalsi krok: HW ESX G/K, V + znovunacteni na obou DOSech, upload/download
(0/16K/vetsi), ESX starty/chybove navraty, pripony/rolovani, BSD TAP4 volby.

## 2. 11. 2026: ESXDOS loadery preneseny na vcerejsi zaklad f1badad

Uzivatel pri Save/Overwrite omylem vratil stary hlavni zdroj (mnoho regresi,
21 chyb v kazdem prekladu). VYSLOVNE zadal pouzit vcerejsi commit jako zaklad
a prenest jen jeho nove ESXDOS rutiny TAP, SNA, Z80, TRD a SCL.
Originalni oba zdroje + diff jsou v TEMP/sara-user-esx-edits-20261102-111803/.
Obnoveny sarah_ftp_client.asm a 2nd_program_bank.asm presne z f1badad;
2nd_program_bank.asm zustava vuci HEAD nezmenen. Nove ESX vetve oddeleny do
esxdos_launch_bank.asm (prikaz) a esxdos_launch_io.asm (terminalni API nizko).

TAP M_TAPEIN/M_AUTOLOAD; SNA/Z80 snapload; TRD/SCL vdisk0 eject/mount a TRDOS.
Vsechny5 typu se nejprve jednou stahnou a overi uspech. Puvodni ESX napady
opraveny: bs_dos conditional, zapojeni banky6, download TRD/SCL, symbolicky
offset item_extension (42), bezpecny INPBUFF misto prepisu pred exp_name,
Carry/error navrat (IX, stranka, stack), zadny HALT/fallthrough snap->TRDOS.
ESXDOS TAP se NEMAZE, BS-DOS prepinace/pripony/rolovani/upload/help zachovany.

Oba preklady 0 chyb/varovani. BSDOS TAP BAJTOVE SHODNA s f1badad
(Git blob b4e2af15546224f42e0b8f620532f4b84b1a834d), velikost/volno stejne.
52 regresi 749874 PASS + TAP handoff 1071 PASS. ESX nove 42 scenaru/2482 PASS.
ESX narust +142 B podC000 a +64 B banka6, volno doBFE0 6002 B, banka6 1219 B.
Tests/detaily: tests/esxdos-launch-audit.md. Zadne nove HW overeni.

Dalsi krok: HW test vsech5 ESX typu (SCL dle podpory nainstalovaneho VDISK),
navrat pri chybe. Cekaji take vcerejsi testy pripon/rolovani a BSDOS TAP voleb.
Novy commit/push ani kopie na FTP neprovedeny. Posledni commit stale f1badad.

## Commit/push tohoto kroku: zarovnane pripony a BS-DOS TAP volby

Uzivatel vyslovne zadal commit a push vsech zmen od 03a1194.
Nazev commitu: Align directory extensions and add BS-DOS TAP options
Vetev a push cil: fix-ftp-directory -> origin/fix-ftp-directory.
Vysledny hash a stav push overit z git log / git status / origin reference.
Soucasti commitu jsou zdroje, nove bankove rutiny/testy, help a preklady.

UZIVATEL MUSI HW OTESTOVAT: zobrazeni pripon, rolovani dlouhych nazvu
a praci s TAP (vsechny4 Delete/Run kombinace, hlavne Run=N a dalsi navigace).
Toto NENI dosud HW overeno. Automaticke testy/predchozi upload testy viz nize.
FTP ma posledni TAP Delete=Y, Run=Y, SHA C436E167...83CA37 (plny nize).
SNA/Z80 a zakladni upload byly overeny drive; tato zmena je nemenila.
Spousteni TAP/snapu pod ESXDOSem si chce uzivatel napsat sam.

## Posledni domluva: Delete=Y, Run=Y; ESXDOS spousteni pise uzivatel

Na zadost uzivatele BS-DOS vychozi flag2=#20: Delete=Y, Run=Y.
ESXDOS flag2 zustava 0. Overeno v sestavenych binarkach: zmenen jen 1 B
v hlavnim kodu a 1 B v bance6, velikost stejna. ESXDOS binarka beze zmen.
Oba preklady bez chyb/varovani, TAP options regresni test 277 PASS.
Nova SARA_LOADER.tap 28307 B uz i na lokalnim FTP se shodnym SHA256:
C436E16753E51218446F70DCE55DB2865549865DCA64FBEE228AF1D13883CA37.
Predchozi TAP: TEMP/SARA_LOADER-before-delete-default-yes-20261101-211420.tap.
Posledni domluva: dalsi funkcni krok bude spousteni TAP a snapshotu pod
ESXDOSem, uzivatel si jej chce napsat sam. Neimplementovat bez dalsiho zadani.
BS-DOS HW test noveho vypisu a TAP voleb stale ceka. Zadny novy commit/push.

## 1. 11. 2026: BS-DOS TAP prepinace hotove, pripraveno k HW testu

SS+T Delete (flag2/IX+3 bit5), CS+T Run (bit6=STAY, tedy obraceny Run).
Samotne T dal nastavuje startovni adresu. Default Delete=Y, Run=Y, flag2=#20.
Volby nezavisle, TAP se vzdy stahne/rozbali, smazani jen puvodni TAP.
JEN BS-DOS; ESXDOS binarka zustala presne stejna jako po zmene pripon.
Menu na druhem radku odspodu pri idle; pri akci uvolni oba input radky.
Ovladani/texty v bance6, pod C000 wrapper klavesnice a navrat z TAPmastera.
Run=N obnovi ROM/IX/SP/3.5MHz, zneplatni bankou0 prepsany adresar,
prekresli UI a znovu nacte adresar s ulozenym ordinalem/radkem kurzoru.
Fatalni TAPmaster chyby zatim maji puvodni chovani. HW navrat jeste neoveren.

Narust PROTI VERZI S NOVYMI PRIPONAMI: +50 B pod C000, +145 B banka6.
Celkem +195 B. Volno do BFE0 6106 B; banka6 3532 B / 0DCC.
Oba preklady 0 chyb/varovani. 50 regresi 747391 PASS + TAP handoff 1071 PASS.
Detaily tests/tap-options-audit.md. sara.hlp doplnena, max64 znaku/radek.

Nove SARA_LOADER.tap 28307 B uz na D:/zx/SARA_LOADER.tap, SHA256 overen:
E0255710D25724BBAF854CFB38D8D2EE4464AE3E6E9B394861E14AB447EC2E12.
Predchozi FTP TAP v TEMP/SARA_LOADER-before-tap-options-20261101-211016.tap.
Aktualizovana sara.hlp take na FTP. Zadny novy commit/push, posledni03a1194.
Dalsi krok: 2. 11. HW test zarovnanych pripon a vsech4 TAP voleb, hlavne
Run=N -> navrat do adresare a dalsi navigace/download. Predchozi zmeny zachovany.

## 1. 11. 2026: zarovnane pripony implementovany, pripraveno k HW testu

Novy directory_display_bank.asm: vypis/rolovani a stav v bance 6 pro oba DOSy.
Pripony 1-3 znaky vlevo zarovnane ve stejnem pravem trojznakovem sloupci,
pred nim mezera. X/Z posouvaji jen telo radku, pri dalsim textu vpravo ..,
na konci plny vyrez bez tecek. Delsi pripona: puvodni cele jmeno vcetne pripony.
Adresare v kratkem LIST, synteticke .., dotfiles a plny LIST se nerozdeluji.
NLST nezna typ; pripona se urcuje syntakticky. LIST metadata zachovana.
Originalni adresar a jmena zustavaji nezmeneny, cteni pres hranice bank.

PROTI 03a1194: pod C000 USPORA 245 B, banka 6 +429 B, soucet +184 B.
BSDOS bios A5B4..A7D4, volno do BFE0 6156 B (drive 5911 B).
Banka 6 3387 B / 0D3B, volno 12997 B. ESXDOS stejna zmena -245/+429.
SARA_LOADER.tap 28162 B. Oba preklady bez chyb/varovani, HGFX zustava OFF.
48 regresnich behu (vcetne noveho vypisu): 747113 kontrol, vse PASS.
Navic TAP handoff 1067 PASS. Vykonavan sestaveny Z80, fyzicka klavesnice,
strankovani a tisk simulovany. Detaily tests/directory-display-audit.md.

Dalsi krok: uzivatel otestuje novou projektovou SARA_LOADER.tap na eLeMeNtu:
kratke/dlouhe pripony, X/Z, adresar s teckou, navrat a ENTER/download.
Na zadost uzivatele nove SARA_LOADER.tap zkopirovano na D:/zx/SARA_LOADER.tap.
Overena shoda SHA256 projektu a FTP:
4F8131768933A8FCCBEE155503189789310B763B50E11377B226DDAF7FC4D966, 28162 B.
Predchozi FTP verze zalohovana v TEMP:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-aligned-extensions-20261101-205421.tap.
Uzivatel planuje HW test zitra, 2. 11. 2026. Commit/push neproveden,
posledni push stale 03a1194. Puvodni rozpracovane checkpointy zachovany.

## Dohodnute zobrazeni pripon

Uzivatel potvrdil pevny, zarovnany sloupec pro pripony delky 1 az 3 znaky.
Pri delsi pripone zachovat puvodni vypis a rolovat cely nazev vcetne pripony.
Pri kratke pripone zustava pripona vpravo a roluje se jen jmeno, s indikaci ..
pred sloupcem pripony. Bez pripony a rozpoznane adresare ponechat puvodne.
Implementace zatim nezacala, ASM beze zmen od commitu 03a1194.
Pri posledni kontrole HEAD i lokalni origin/fix-ftp-directory ukazuji na 03a1194;
push byl drive overen, aktualni ls-remote selhal na nedostupnem proxy spojeni.
Necommitnuty je pouze tento checkpoint. Zadny novy commit ani push proveden.

## Priprava oddeleneho zobrazeni pripon v adresari

Uzivatel chce priponu vzdy vpravo, pri dlouhem jmenu dve tecky pred priponou
a Z/X rolovat pouze jmeno. Prozkoumany print_item (radek 4604), roll_item
(4819), print_item_roll (4955), get_item_name a bank-safe DIR128 pomocne rutiny.
Dosud zadna zmena ASM ani binarek. Uprava ma menit jen zobrazeni, nikoli
ulozeny FTP nazev. Je nutne sjednotit bezny vypis a rolovani, vcetne hranic bank.
Zkraceny LIST obsahuje take velikost a datum, nesmi se bez domluvy odstranit.
get_item_name zna soubor/adresar v kratkem LIST, NLST vraci neznamy typ,
plny LIST zatim neni rozebiran (A=3). Adresare s teckou nerozdelovat, pokud
jejich typ zname. Pripona neni omezena tabulkou get_extension (CFG apod.).
Polozena async otazka: pevne 3 znaky nebo promenliva sirka pro delsi pripony.
Odpoved zatim neprisla. Ilustrace https://hood.speccy.cz/dwnld/osl_07_4.png
nedostupna pres web open i Invoke-WebRequest; netvrdit, ze byla prohlednuta.
Dalsi krok: dohodnout sirku/sloupec a implementovat spolecne formatovani,
overit dlouha jmena, vice tecek, bez pripony, adresare a prechody bank,
spocitat skutecny narust pod C000. Upload ponechat beze zmen.

## Kontrola moznosti zkraceni uploadu

Uzivatel preferuje stabilitu pred usporou; navrhl odstranit stare nepouzivane rutiny.
Kontrola uploadove cesty: send_data, send_abort a cipsend_lod jsou stale volane.
receive_data_timeout a look_for_string pouzivaji jine casti programu.
tests/transfer-pause-audit.md potvrzuje drivejsi odstraneni ftp_upload_legacy.asm
a stareho parseru. Aktualni upload uz nema druhou starou implementaci k vymazani.
upload_last_event je diagnostika pouzivana take regresnimi testy, zachovana.
Zakomentovana diagnostika nezabira bajty ve vysledne binarce.
V tomto kroku zadna zmena zdroju/binarniho kodu, uspora 0 B; nejde o globalni
audit dosazitelnosti vsech rutin cele aplikace. Nemeritelnou usporu neslibovat.

## DOKONCENO1.11.2026 commitpush, aktualni mereniuploadu

Commit03a1194bd8c9aab5973f866743c88ed2cfbd0965
"Keep basically tested upload settings and restore normal UART baud"
bylUSPESNEpushnutnaorigin/fix-ftp-directory, overenols-remoteSHAshodnyHEAD.
Prvnipushauto-reviewodmitl kvulineoverenivlastnictvi/cile. Ověřen GitHubconnector:
authenticatedmilan-stava ID200896926, stejnyownerrepo1407818292, public,
admin/pushtrue, presnyclone_urlorigin. Potompuvodnipushpovolenaproveden.
Nevyskytlseforcepush. Poslednimcommitemzahrnutpredchozilokalni2589400.
Tedpo commitupribyvapouzetotomeřicí/checkpointdoplnění.

Uzivatelchcespocitatuploadbajty a pakporovnatstarouSaru. Prostarounejlepsi
LSTsadresami+strojovymibajty (spravnyDOSbuild), ASMstacisINCLUDEaprekladem.
AktualniBSDOSsestavenisymboly:
ftp_upload_file634B->ftp_quit_connection64FA =431B
cipsend_lod80A7->display_progress80E6 =63B
send_data79F9->count_com_len7A11 =24B
send_abort7DDD->send_ftp_command7DE1 =4B
ftp_upload_baud_beginA66F->savedA6A8vcetne1B =58B
ftp_upload_cancel->ftp_line_prefix =9B, ftp_upload_wait1B.
Samostatnerutiny+dataCELKEM590B (v tom7Bstavovychdat).
Dalsiupload-specificvložkyvesdilenemkodu:
14Bftp_read_byte uploadwaitcheck,
17Bat_wait_eventuploadclosurecheck(A30A->A31B),
11Bbaudrestorehooksmimohlavniblok(2CALL+vymazsavedmarker).
SevsemiuploaddodatkyCELKEM632B, ztoho625Binstrukce+7Bstav.
NEZAHRNUJEtisky/texty/FTPverbstrings, obecnyATparser, BIOS, DOSčtenísouboru,
obecneklavesnicove/FTPsluzby pouzivaneidalsimicestami.
Pri srovnanistareverze dodrzetstejnyrozsah, nescitatcelekvsechzavislosti.
## ZAVER1.11.2026: zakladniuploadotestovan,commit+pushzadany

Uzivatel vyslovne: uploadtednechat,jakje, commitspoznamkouapushnaGit.
Zvolena konecnaprofil: normal3456000Bd, uploaddocasne2304000Bd,
DATA7MHz,prompty/ACK20MHz,~20mspauzapo>. SNA/Z80overene, TAPswitcheTODO.
UploadzakladneHWoveren(dvauplne344602B/hash/226/navratLIST/PWD).
Sirsierrorpodminkynepovazovatzaabsolutnevyresene;automatickeUARTrestore
ma46simulacnichregresi705102checks+1067TAPhandoff. Zdrojbezezmenynovehojednani.

NEWznovupotvrzen1.11session70 17:57:00Praha:
STOU GAUNT3.TAP ->500Syntaxerror,commandunrecognized; ABOR->226success.
COMnova session66185 READY2304000Bd8N1 od16:56:24UTC,
temp/sara-uart-20261101-165624/,limit1800s. ZachycenSTOU,ABOR a
AT+UART_CUR=3456000,8,1,0,0 (pozadaveknavratubaudu). PrijemCELEdalsikomunikace
na3456000fixed2304000captureuznezachyti. NevydavatpozadavekzaovereneACK.
PriprotoOLDserveruNEWnepodporovano. UzivatelvybralNEOPRAVOVATted.

Tento stav ukladan podcommitnazvem
"Keep basically tested upload settings and restore normal UART baud".
Pushcil origin/fix-ftp-directory. Presnycommithash/pushstavoveritgitlog/
gitstatusvsorigin (checkpointpripravenpredgitoperaci, netvrdiuspechpredem).
AktualniTAPhash03BE8B9A92D3FD7DD668D37BCB0207E479E76BCCB245FD2B7F7B58546A3180FF,
je shodnynalokalnimFTP. Volno5911BpredBFE0,HGFXOFF.
Dalsiprace: TAPdelete/run/stayswitche, pripadne NEWfallback aznovymzadanim.
## ZVOLENA KONECNA KONFIGURACE UPLOADU1.11.2026

Uzivatel sezeptal,zdaaktualniverzema20mspauzu,a vyslovne reklnechatjikonecnou.
OVERENOvezdroji a shodnouTAP ve workspaceiFTP:
- normalniprovoz3456000Bd(index16);
- jenuploaddocasne2304000Bd(index15), popotvrzenemuklidunavratvstupnibaudu;
- DATA7MHz,prompty/ACK20MHz;
- pauza~20ms po>predkazdymdatovymblokem,BC1500/5376iteraci pri7MHz.
Tato NASTAVENI UZ NEMENIT beznovehozadani. Neznamena dokoncenyTAPswitche
ani vsechnyerrorpodminky. SNA/Z80 uzivatelemoverene, TAPvolbystaleTODO.
Zdroj/binarnebezezmeny, pouzezapisrozhodnuti. Zadnynovycommit/push.
SARA_LOADER.tap obaSHAs:
03BE8B9A92D3FD7DD668D37BCB0207E479E76BCCB245FD2B7F7B58546A3180FF.
Posledniovereni46regresi705102assertions+1067TAPhandoff,free5911BpredBFE0.
Poslednicommit2589400je starsi1152000checkpoint;aktualnizmenyjsounecommitovane.
Dalsipripadnytestoveritbaudprepinani/abort/restore, ne honitrychlost.
## UPRESNENI MERENI1.11.2026: GAUNTcasoveodpovida STOR/upload

Uzivatel nazyva38sGAUNT3priindex12i15stahovanim, ale noveproctenylogsession70
ukazujeSTORGAUNT3 17:45:11->22617:45:50 (39s) a17:46:46->22617:47:23(37s).
Casoveodpovidaobema~38smereni; STORjeUPLOADnaFTP. Neukladat jakoovereny
benchmarkDOWNLOAD/RETR. Dosavadniodstavce nize zachovavajiuzivatelovopojmenovani.
V17:49:10->22617:49:34jedalsiSTOR24s; posledniSTOR17:49:49 pri kontrole bez226.
Nelze bezdalsichudaju priraditjednotlivympokusumpresnybaudneboverzi.
Zaverpro38spri12a15: vyssibaudsamvtestunepomohl; presnybottleneckneznamy.
Kodbezezmeny,novyFTPbuild03BE...jeporadaktualni.
## AKTUALNI1.11.2026: normal3456000, upload2304000,38sdownloadobaindexy

Uzivatel vyslovne zadal normalniprovoz3456000, jenuploadnizsi.
Dokonceno: defaultud_speed16=3456000, fuf2predTYPE/PASV/STORuloziverifbaud
a prepne2304000(index15). DATA7MHz,prompty/ACK20MHz,20mspauzavrácena.
Novyftp_upload_baud.asm sdili existujiciset_ud_speed_a+find_out_speed.
Normalnidokonceni po226 a potvrzeneABOR predLISTobnovivstupnibaud.
Komunikacniobnova nejprveuzavreoldsockety+active modepriuploadbaudu,
pakobnovibaudprednovymloginem. BeznachybaobnovipoUSPEsnemuklidu.
Neuspesny/neoverenyuklid dalsiATbaudnaslepoNEposila; vymazemarker.
Restoremarkermazepredzmenou, abysenezacyklil. ATdefaultneniprepsanna15.
Actualget_baudresiipolovicatouchybuswitchsezastaralymcachedflag7.

Obapreklady0errors/0warnings,HGFXOFF;46regresi705102assertions0failures,
navicTAPhandoff1067. Novetestupload_baud28checks/build.
+78B proti2304000/7MHzS20mspauzou: biosA6A9/konecA8C9,
volno5911BpredBFE0,banka6B8E2958Bbezezmeny. HWswitchingjesteCEKA.
Audit tests/upload-baud-switch-audit.md.
NovaTAPi D:/zx/SARA_LOADER.tap hash03BE8B9A92D3FD7DD668D37BCB0207E479E76BCCB245FD2B7F7B58546A3180FF.
ZalohaFTPC:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-upload-baud-switch-20261101-164652.tap.
Beznovéhocommitu/pushe. Poslednicommit2589400(1152000baseline).
PozorCOMfixed2304000ctepouzeupload, obecnyprovoz3456000nutneprepnoutmonitor.
NoveCOMnynineotvirano; posledni80955uzskoncilcasovym limitem31.10.

Uzivatel38sekGAUNT3.TAPpriindex12 a index15, vyjasnilze jdeostahovani.
ZaznamenatjakoUZIVATELSKEdownloadmereni1152000i2304000stejne38s.
NEplestspredchozimilogovymiSTORcasystare61s/nove40,46,50s.
Toznamena,zevyssibaudvtomtokonkretnimdownloadtestunepomohl; presnou
brzduCPU/DOS/modul/WiFiztohoNEURCIME a neprokazujevsechnybaudyzbytecne.

Stary1152000downloadSARA_LOADER27733B: logsession64 RETR14:24:16/226
stejnasekunda(jenserverovycas). Capture131813nemačitelnýRETR,
nelzezetohopoctivedatcelkovyčasulozeniSary. Teduzivatelzmerilsam38sGAUNT3.
Dalsikrok: novouTAPnacist,overitgeneral3456000->upload2304000->3456000,
dokonceni iBcancel/komunikacnirecovery, pakazpripadneoptimalizace.
Zadnynovyzásah pro dalsirýchlost nanovelatestdiskusi.
## AKTUALNI1.11.2026: bezpauzy ted1upload50s a obsahOK, jenrozborrychlosti

Uzivatel zmerilstaraSara pri7MHz61s, potom nova2304000/7MHzBEZ20mspauzy50s.
Overenlogsession69: starymerenySTOR16:23:38->22616:24:38 (~60s),
novySTOR16:30:20->22616:31:10 (50s), nasledneLIST226/PWD257.
ServerGAUNT3.TAP344602B SHA256presneshodnyspredchozimoverenymCOMpayloadem.
Tedytentokonkretnibezpauzovypokus dokoncil aobsahOK. Predchozibezpauzovy
pokus31.10ovsemerror43aposkozenyposledniblok, neniobecnedeclaredstable.

Casyhistorie:2304000/7MHzS20mspauzou40s a46s (obaobsah/226overeny).
Drive3456000/7MHzBEZpauzyjednou35s, aleopakovanevytuhy.
20mspauzax169bloku=3.38s samotnacena; rozdily40-50snutneovlivnujeidalsirezie/
spojeni, nejsoucistymmeritkemvypnuti/zapnutipauzy.
KEYSCANbezstiskuklavesyreturndelabezcekani, takze nejdeovzdyvkladanydelay.
Mozne dalsi optimalizacezatimjenkrozboru: zmeritcasdisku, DATAaSENDOK;
rychlejsiperbyteTXmuzesimulovatproblemysrychlejsimCPU. Uzivatel sejenpta,
ZADNAnovauprava kodu/TAP/baudu/CPU. AktualniFTPporadBEZpauzyhashD9D860...
COMstary80955 automatickylimitupravdepodobneukoncen; nehlasitbezovereni.
## AKTUALNI31.10.2026: bez20ms error43 A POSKOZENY POSLEDNIBLOK

Uzivatel hlasi43; overenologsession67 STOR22:05:56/150, bez226.
COM205104:61uplnychbloku124928B, potomAT+CIPSEND0,6 (ABORrequest bezpayloadu),
AT+CIPCLOSE5.43 pravdepodobne azclose/recovery, prvniATevent neznamy.
NMI64E4/7F27nedodan (uzivateluznemelnovouSaruvpameti).

DULEZITY NOVY DUKAZ: serverpartial124928B NENI obsahoveshodny.
Prvnirozdil offset123229 od0 = blok61byte349, celkem1624rozdilnychbajtu.
Pritom aktualniodchozi124928B presne odpovidaji stejnemuprefixu predchoziho
uspesneho344602Bzaznamu! Servernesouhlasi sobema. Tedy odchozidatazCOMspravna,
rozdilvznika azpo odposlechnutemTX. Konkretni fyzickapricina NEPROKAZANA.
Vserverfile NENI textAT+CIPSEND0,6/CIPCLOSE5/UART_CUR; netvrditzeATvtelese.
Srovnani jsou nad presneSTORsegmentyCOM, nejdeopredchozistaryupload.
Audit tests/upload-no-delay-audit.md doplnen vysledek nahore.

Uzivateljde sdetmispata vrati se, muzepakpridalsimpokusuopsatNMI.
Chce prehledzjisteni, asi vratit20mspauzu, takezjisti rychloststarehouploadu.
Zatim ZADNA dalsiuprava kodu/FTP: aktivniTAP2304000/7MHzBEZpauzy
hashD9D8602382793CC4DFCF4A03440A46C68B9DBD31CC5111F0CE980852CA024D6A.
Navrzeny dalsikrok: obnovitoverenou20mspauzu2304000/7MHz,2uploady+hash,
pripadnepriopakovanichyb zachytitPC/SP/ATevent predresetem. NMIadresyvzdyzeSYM.
OVERENYfallbackS20ms: temp/SARA_LOADER-before-2304000-14mhz-20261031-210034.tap,
hash5C0F15B0A42F1EDFCBF204E4D314DF7500B080E234DB59D48475C46BE238DD5C.
2predchoziHWuploadyspauzouobsahspravny344602B/226/LIST/PWD.
COM80955capture205104,2304000Bd, limit21:21:04UTC; po navratuoverit/restartovat.
Zadnynovycommit/push. Poslednicommit2589400 je1152000/7MHzSpauzou.
## AKTUALNI31.10.2026:2304000/7MHz BEZ20mspauzy, TAPnaFTP

14MHzpokus selhalprvniblok: session66 STOR22:01:59Praha/150, COM1x2048B
a potom ticho, server0B. Uzivatel vidi20MHzindikator = ACKcekani, DATAbylo14.
Uzivatel vyslovne zadal vratit7MHz a takeODSTRANIT20mspauzu.
Hotovo: DATA/setup/postACK7MHz, UART15=2304000 zustava, prompty/ACK20MHz.
Odstranena8Bpauza i uznepouzity4Bset_14mhzhelper. Ostatnibezemeny,HGFXOFF.
Obapreklady0errors/0warnings;44regresi704378assertions0failures,
navicTAPhandoff1067. BIOSA653/konecA873, volno5997BpredBFE0, bankaB8E2958B.
Audit tests/upload-no-delay-audit.md. Novecekame2HWuploady BEZpauzy.

FTP D:/zx/SARA_LOADER.tap SHA256overen:
D9D8602382793CC4DFCF4A03440A46C68B9DBD31CC5111F0CE980852CA024D6A.
Zaloha14MHz:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-2304000-7mhz-no-delay-20261031-210412.tap.
OVERENYfallback2304000/7MHzS20mspauzou (2uploady/hash/226/LIST/PWD)zustava:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-2304000-14mhz-20261031-210034.tap,
hash5C0F15B0A42F1EDFCBF204E4D314DF7500B080E234DB59D48475C46BE238DD5C.
COM80955overenobezicipoFTPkopii,2304000Bd8N1,capture205104,
limit21:21:04UTC/22:21:04Praha. Zadnynovycommit/push,baselinecommit2589400.
Dalsikrok: novouTAPnacist a2uploady, posouditvlivodstranene20mspauzy.
## AKTUALNI31.10.2026:2304000/7MHz2xHWOK, pripraveno14MHz

Uzivatel potvrdil2uploady2304000/7MHz. Navicovereno:
session66 STOR21:56:30->22621:57:16 a STOR21:57:41->22621:58:21Praha;
oba nasledovaneLIST226/PWD257. Capture205104 offsety13857/362854:
kazdy169bloku344602B, SHA256kazdehoshodny se serverGAUNT3.TAP344602B.
Tedy overenykompletniprenos i obsah a navratadresare protyto2pokusy.
Tuto verzi povazujeme za overenyfallback (ne vsechnyWifi/errorpodminky).

Uzivatel zadal pouzeDATAclock14MHzpri stejnem2304000baudu.
NovaTAPpripravena: set_14mhz selektor2 (+4B), DATA/setup/postACK14MHz.
Prompty/ACK20MHz aUI3.5MHz zustavaji; pauzapo>10752iteraci/#2A00
zachovava~20mspri14MHz. Jinak protokol/chunks/cekanicancelbezezmeny,HGFXOFF.
Obapreklady0errors/0warnings,44regresi705046assertions0failures,
navicTAPhandoff1067. BIOSA65F/konecA87F, volno5985BpredBFE0, bankB8E2958B.
Audit tests/upload-2304000-14mhz-audit.md. Cekaji2HWuploady14MHz.
Pokudneprojdou,uzivatelchcezustatuoverene2304000/7MHz.

Nova D:/zx/SARA_LOADER.tap SHA256overen:
403A43A6EBD5B6B05561F3B9B3996E266C8B9B2EC21E955B5C2608A3495E5A80.
FUNKCNI7MHzTAPzalohovana:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-2304000-14mhz-20261031-210034.tap
SHA2565C0F15B0A42F1EDFCBF204E4D314DF7500B080E234DB59D48475C46BE238DD5C.
COM80955overenobezici po kopii,2304000Bd8N1, capture205104,
limit21:21:04UTC/22:21:04Praha. Prednovymtvrzenimaktivituoverit.
Zadne dalsicommit/push. Predchozicheckpoint1152000/7MHzje2589400.
## AKTUALNI31.10.2026: NOVATAP2304000/7MHz naFTP, cekaHW

Po stallu prvniho2048Bbloku na2304000/20MHz uzivatel schvalil izolovany
pokus2304000/7MHz. PripravenoaFTPaktualizovano. Prompty/ACK20MHzzustavaji,
DATA a inicialniuploader7MHz. Pauzapo>zpet5376iteraci/#1500 (~20ms na7MHz).
Ud_speed15=2304000 zustava. Bloky/protokol/cekanicancel bezezmeny, HGFX OFF.
Oba preklady0errors/0warnings;44regresi705046assertions0failures.
Velikostbezezmenyvolno5989B/bankaB8E. Srovnani se1152000/7MHzbaseline:
jediny zmeneny mainbajt8E61 (12->15), banka6identicka.
Tedy proti uzivatelem overene baseline ted menime POUZEbaud.
ZatimNEovereno2uploady, zadnynovycommit/push. Baselinecommit2589400.

D:/zx/SARA_LOADER.tap SHA256shodny sworkspace:
5C0F15B0A42F1EDFCBF204E4D314DF7500B080E234DB59D48475C46BE238DD5C.
Zaloha predchozi20MHzFTPkopie:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-2304000-7mhz-20261031-205506.tap.
COM80955 overeno bezici po kopii,2304000Bd8N1,temp/sara-uart-20261031-205104/.
Limit21:21:04UTC (22:21:04Praha); azuzivatelzavola overitaktivitu.
Dalsikrok: nahratNOVOUtap, dvaGAUNT3uploady, posoudit226/hash/LIST/PWD.
## HWTEST2304000/20MHz: zastavil uz po prvnim bloku

Uzivatel nactenou novouTAP potvrzuje zamrznuti/cojeCOM.
Logsession65: RETR SARA_LOADER.tap21:52:04/226, startupLIST/PWD21:52:15.
STORGAUNT3.TAP21:52:46/150, bez226 pri21:53:14kontrole.
COM205104: pouze1 CIPSEND1,2048, presne2048payloadbajtu pote, celkem5870B.
Poslednidata20:52:46.475UTC, potezadnydalsiATprikaz. Serverfile0B.
Tedy stalli pri prvnim bloku na2304000/20MHz. Baud vsCPUzatimnerozliseno;
1152000/7MHz uzivatelemprochazel, tedzmenenyobeveliciny dlejeho zadani.
Mozny dalsi izolovanytest2304000/7MHz s~20mspauzou, ale zatimneproveden.
Zadne dalsizmeny kodu. COM80955 stale zaznamenava2304000,limit21:21:04UTC.
## AKTUALNI31.10.2026: pripraveno2304000baud/20MHz pro2uploady

Uzivatel POTVRDIL nizsi1152000/7MHzuploadprochazi (pocet neuvedl).
Drivezadany lokalnicommit dokonceny:2589400
"Checkpoint upload diagnostics at 1152000 baud". ObsahujeWIPupload,
SNA/Z80hardwareOK aTAPswitcheTODO. Zadnypush.
Aktualnipokus2304000/20MHz zatimNEcommitovan, baseline1152000 zachovana.

NovaTAP: ud_speed15=2304000, DATA i prompty/ACK20MHz. Po>15384iteraci
#3C18 misto5376/#1500, pauza zustava~20ms pri20MHz. UI3.5MHzbezezmeny.
HGFX OFF, zadnazmenaostatnichprotokolu/chunks/cekanicancel/obnovy.
Velikost+0B: biosA65B/konecA87B, volno5989B predBFE0, banka6B8E2958B.
Obapreklady0errors/0warnings,44regresi705046assertions0failures,
navic1067TAPhandoff. Audit tests/upload-2304000-20mhz-audit.md.
Zatim CEKA2realneuploady a jejich226/obsah/navratadresare.

TestTAPi D:/zx/SARA_LOADER.tap, shodaSHA256 overena:
D09FAF553AEC2BFCFC94E3103E52BAC41EA63AF57C5BA729908C253907D04B94.
ZalohaFTP1152000:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-2304000-20mhz-20261031-205102.tap.
COM6stara81387/capture131813 skoncila1053109B.
NOVYCOM6 READY2304000Bd8N1 receive-only,session80955.
Capture temp/sara-uart-20261031-205104/, limit1800s od20:51:04UTC
(21:51:04Praha),konci21:21:04UTC/22:21:04Praha. Stop souboremstop.
Odposlech spravny az novaSara prejde2304000; EL/stazeni muze bezet jinymbaud.
Dalsikrok: uzivatel nacteNOVOUtap, overi2304000+20MHz,2xGAUNT3,
potomoveritCOMaFTPlog226,celouvelikost/hash a LIST/PWD. Kodneni HWoveren.
## POTVRZENO UZIVATELEM:1152000baud/7MHz upload prochazi

Uzivatel po navratu potvrdil, ze nizsi1152000 pri7MHzupload prochazi.
Nyni pozaduje dalsitest2304000baud+20MHzCPU, dva uploady.
Nejprve ukladame drive zadany lokalni checkpointcommit overene1152000verze.
SNA/Z80 uzivatelem overeneOK, TAPdelete/run/stayswitche staleTODO.
Uploadpri vysokychrychlostech zustava rozpracovany. Push neni pozadovan.
Dalsikrok po tomto commitu: pripravit2304000/20MHz, pauzu>zachovat~20ms,
overit a datNOVOUtestTAP naFTP. NemenitHGFX.
## AKTUALNI31.10.2026: baud1152000, lokalni checkpointcommit

Pauza20msnepomohla: nova guardTAP stazena session63 14:13:08.
STORGAUNT3 session63 14:14:22/150, progress213530, bez226.
70bloku143360B ven, server141312B, SHA256prefixshodny. Poslednidata13:14:38.444UTC.
Uzivatel vyslovne zadal snizitbaud a commit s rozpracovanymuploadem,
SNA/Z80OK, TAPswitcheTODO. Push nyni nezadal.

Hotovo: ud_speed16->12, default1152000 misto3456000. Datazustava7MHz,
prompty/ACK20MHz. Sviceni20MHz pri cekani je zamerny stav, neni to DATAclock.
Pauza20ms i Bcancelzustaly. Zmena0B navic, volno predBFE0=5989B,
biosA65B/konecA87B, banka6B8E2958B. HGFX OFF.
Oba preklady0errors/0warnings,44regresi705008assertions0failures.
Startupregrese overilaAT+UART_CUR1152000 a nasledneAT pri novemUARTindexu.
Srovnani predchoziguardbinarky: jedina zmena mainbajt#8E61 16->12,
banka6identicka. Hardware novybaud jeste NEOVEREN.
SNA/Z80 uzivatelem potvrzenoOK. DokoncitTAPvolby smazat/spustit/zustat pozdeji.
STOU/N tento mistniFileZilla odmita500 unsupportedcommand (samostatny limit).
Audit tests/upload-baud-audit.md.

NovaTAP i D:/zx/SARA_LOADER.tap, shodaSHA256 overena:
A72E2D0FA35D53530D6FBE40ACE9F3A2B7A4276BA20767B1885F1403CA78EBC4.
Zaloha predchoziFTPkopie:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-baud-test-20261031-131806.tap.
COM6stara session63794/capture125050 zastavena581849B.
COM6NOVY READY1152000Bd8N1 receive-only, session81387, limit1800s od13:18:13UTC
(14:18:13Praha), temp/sara-uart-20261031-131813/. Stop souborem stop.
EL/stazeni mohou jestebezets puvodnimbaud, spravnyodposlech aznovaSara1152000.
Scriptcapture ma take1152000default.

Dalsi krok: uzivatel noveSare overi1152000 naobrazovce, dvaGAUNT3uploady,
226/celavelikost/obsah/navratadresare a pripadneB. ZatuhlyESPpredtestemobnovit.
Tento checkpoint ukladan lokalnimcommitem jakoROZPRACOVANE, uploadneni vyreseny.
## AKTUALNI31.10.2026: testovaci pauza po >, TAP uz na lokalnimFTP

Uzivatel upresnil: nezadaval menu ani baudvolbu; dokoncit rozboruploadu,
baud az kdyz dalsi pokus selze. Schvalil kratke cekani a vyslovne zadalFTPkopii.
Pridana pouze5376iteraci pauza poCIPSEND promptu pri7MHz predprvnimDATA
bajtem (~20ms, bezHALT/preruseni). Hypoteza casovani vstupuESPdoRX,
NENI prokazana pricina zavad ani povinna pauzaESPspecifikace.
UART index16/3456000, DATA7MHz, prompty/ACK20MHz, blok2048 BEZEZMENY.
Zadna dalsi zmena wait/recovery/menu/reset. Dalsi baudtest1152000 az potom.

44regresi705002assertions0failures, navicTAPhandoff1067.
Oba normalnipreklady0errors/0warnings, HGFX OFF.
Zmena+8BpodC000: biosA653->A65B, konecA87B, volno5997->5989B.
Banka6bezezmenyB8E2958B. TAP27733B. Audit tests/upload-prompt-guard-audit.md.
Aktualni NMIadresy proNOVOUtap: upload_last_event64EC, RX_buf8E8A.
Drive namereneNMI (64E4/8E82) patrilo predchoziHWverzi.

D:/zx/SARA_LOADER.tap aktualizovana, SHA256overen protiworkspace:
8B1FE9AE294075464F87E16BBC0E338359D27DB64565181A120489B52B287055.
Predchozikopie zaloha
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-prompt-guard-20261031-131129.tap.
ZadnyCFGkopirovan. Zadnycommit/push.
Dalsikrok: uzivatel nacteNOVOUtap, funkcnimodulem dvaGAUNT3uploady,
overit226 a navratadresare; dalsi pripadnyvytuh diagnostikovat. Pakmoznybaudtest.
COM6session63794 capture125050, limit13:20:50UTC (14:20:50Praha);
pred dalsim tvrzenim oaktivite overit/obnovit.
## AKTUALNI31.10.2026: rychlosti NEMENIT, upresnit nastaveni

NMI doplneni uzivatele: #64E4=00, slova zasobniku oddrive SP5FE4:
8500,9E03,0FFF,7F20,A174 (uvedl jako SP=...; bereme jako obsah zasobniku).
9E03 je navrat z rece_byte do ftp_read_byte; A174 navrat do at_next_event.
0FFF a7F20 zapadaji do cekani parseru po mezere vyzvy. Posledni udalost0:
cekani na potvrzeni posledniho bloku se nevratilo. Neprokazuje pricinuUART/TCP.

Uzivatel navrhl pouze jako napad UART1152000 priCPU7MHz (nyniUART3456000,
DATA7MHz, cekani20MHz). Zatim zadna zmena. Nasledne vyslovne rekl
rychlost zatim nemenit a udelat nastaveni. Neni jasne ktere nastaveni:
polozena otazka baudvolba versusdrive odlozeneTAPvolby. CEKA se upresneni.
Neimplementovat snizeni rychlosti ani odhadovat jine nastaveni bez odpovedi.
## NMI31.10.2026 pro progress279066

Uzivatel dodalPC=A72B SP=5FE4, RX#8E82:
4F4B0044204F4B003820627974657300636365...
= OK\0 +stareD OK\0 +stare8 bytes\0. Odpovida postupnemu prepisu
Recv2048bytes -> SEND OK -> OK, neni to jeden aktualniFTPtext.
Bios_startA653, A72B=offsetD8 (PUSH DE v rece_byte, hned poPUSH BC).
Je tedy v BIOSUARTreceiveru; presneho volajiciho musi potvrditzasobnik.
#64E4 uzivatel dosud nedodal. Pozadan bajt#64E4 a6slovodSP5FE4.
NMI nedokazuje, zda ESP nedostalo celypayload, ztratila seUARTodpoved, nebo
stale cekaTCP; nedelat ztoho jistouWiFizavadu. Beznovychzasahu do kodu.
## HW31.10.2026: jeden GAUNT3 dokoncen, druhy stoji279066

Uzivatel hlasil New/STOU Transfer aborted, pak smazani stareho souboru proslo.
Vlogu stara session56 ukoncena Administrator13:52:13. Nasledny cistySTOR:
session61 13:52:42 GAUNT3.TAP150 ->13:53:17 skutecne226, TYPEA/PASV/LIST226,
PWD257 ve13:53:18. Capture125050 prvniSTOR offset2610:169CIPSEND1,
deklarovano344602B, uzavreni1, bezCIPCLOSE5. Jeden upload tedy dolozene
dokoncil server a dosel zpet k adresari. Neprokazuje vyreseni prerusovanehoWifi.

DruhySTOR stejnasession61 13:53:51/150, bez226 pri kontrole.
Uzivatel progress279066 a vytuh. Capture poslednidata12:53:58.393UTC,
36uplnychbloku=73728B, serverpartial71680B se shodnymSHA256prefixem.
Za poslednim blokem zadnyATprikaz, zadnyCIPCLOSE; cekani zustava aktivni.
Pozadan NMI PC/SP, bajt#64E4 a prvnich16B od#8E82 (aktualniTAP!).
Noveadresy: ftp_upload_wait#9E29, at_closed#A4D6, ftp_last_error#7F27.
Cekame naNMI; predtim nedavatB anireset, aby se stav neztratil.
COM6 session63794 capture125050, limit13:20:50UTC.
## COM6 ZNOVU READY31.10.2026

Predchozi session43581 skoncila limitem,335959B. Na dotazuzivatele znovu
zapnutCOM6 3456000Bd8N1 receive-only, READY, session63794.
Capture C:/Users/milan/AppData/Local/Temp/sara-uart-20261031-125050/.
Limit1800s od12:50:50UTC (13:50:50Praha). Stop souborem stop v tomtoadresari.

## HW TEST31.10.2026: tentokrat server odmitl cilovy soubor550

Uzivatel po uploaduGAUNT hlasi ze se nicnestalo. Logoveren:
session57 13:41:48 STOR GAUNT3.TAP ->150 a hned550 can't access file.
ABOR226, reconnectsession58 USER/PASS230, LIST226/PWD257.
Druhy pokus session58 13:42:06 stejnySTOR150/550, ABOR226,
reconnectsession59 USER/PASS230, LIST226/PWD257 ve13:42:08.
Toto neni potvrzeni uspechu velkehouploadu ani test dlouhe pauzy.
ServerpartialGAUNT3 stale309248B, atributArchive (neniReadOnly).
Stara session56 z minuleho zamrzleho uploadu vlogu dosud bezdisconnect/226;
mozny lock cilovesouboru, zatim neprokazany. Zadne odpojovani ani mazani.
COM6zachytil2 CIPSEND1,2048 (kratke pokusy),2CIPCLOSE5 a nasledne prikazy.
Dalsi krok zkouset jiny/unikatni cil (volbaN/STOU pri existujicim souboru),
pripadne uzivatel uvolni starouFTPsession56. Velkyprenos stale ceka overeni.
## NOVA TAP NA FTP31.10.2026: cekani bez pevneho limitu pri pauze

D:/zx/SARA_LOADER.tap aktualizovana, shodaSHA256 s workspace overena:
2AF5BDD1F443D6B3F890A774A8240A7FB7E7A5C2A6A5DCAEEC7E3ECB6B38A5EB
Zaloha predchozi testovane verze:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-cooperative-wait-20261031-123112.tap.
Na realnem stroji nove cekani jeste NEOVERENO. Predtestem musi byt modul
opet funkcni (uzivatel hlasil zatuhnuti a neuspesne hledani rychlosti).

## AKTUALNI31.10.2026: cekat a pokracovat bez odpojeni pri samotnem tichu

Uzivatel po dalsim48 rekl, ze novy startSary pomalu hledal rychlost a zadnou
nenasel, modul asi potrebuje reset. Pak vyslovne upresnil: idealne pockat a
pokracovat v prenosu jakoPC. Dokoncena tato politika cekani:
- Upload po plne odeslanem bloku ceka naSEND OK bez casoveho odpojeni.
  B pravidelne cte INKEY; nic znovu neposila, zadneATbehem cekani.
  PotvrzeneERROR/SEND FAIL/busy/CLOSED/WIFI DISCONNECT stale znamena chybu.
- Download platnou prazdnou odpoved naCIPRECVLEN opakuje s pauzou az do dat,
  closed neboB. Bez poctoveho limitu2048, stale konecna kontrola fronty priCLOSED.
- BeznaATodpoved (take kazdyCIPRECVLEN dotaz) ma dal timeout; mlcici modul
  neni povazovan za platnou prazdnou odpoved.
- Nepridan nepodmineny reset, ten by zrusil relaci. Skutecne zatuhnutiESP
  neni timto prokazane vyreseno. Obnova po ztrateTCP neni resumeuploadu.

Oba preklady0chyb/varovani, HGFX OFF;44regresi704334assertions,0failures.
Upload1910BSD/181ESX, pause76/build. Test i celeho32768Buploadu s pauzou
2200000UARTpolls a pokracovanim bezreplay, download4096prazdnych dotazu.
Audit tests/transfer-pause-audit.md (nova sekce nahore).
Velikost podC000 dalsi-24B proti posledniHWverzi:
A66B->A653, konecBIOS A873, volno predBFE0=5997B (bylo5973).
Celkem-321B protiA794. Banka6 bezezmenyB8E=2958B. ESX take-24B.
NovaSARA_LOADER.tap zatim ve workspace; FTPkopii aktualizovat poovereniSHA.
Bezcommitu/pushe. Dalsikrok: nahrat novouTAP, modul predtestem uvest do
funkcniho stavu, zkouset kratky a pakGAUNT3 upload s pauzou, B, download.
COM6 session43581 limit1800s od12:19:52UTC; aktivitu predtestem overit.
## DOPLNENI HW TESTU: potvrzen timeout48

Uzivatel potvrdil48. Po CIPCLOSE5 capture daleobsahuje CIPSTATUS a AT,AT;
novy USER/PASS/LIST v tomto useku neni. LokalniFTPlog stale konci session56
STOR/150; nelze potvrdit uspesnou obnovu adresare. Zjistit aktualni stav UI.
Dalsi prodluzovani cekani neni dolozene reseni priciny.
Aktualni diagnostika v nove TAP: upload_last_event #64E4, ftp_last_error #7F27,
RX_buf #8E92, ftp_upload_wait #9E41 (starsi adresy z chatu NEPOUZIVAT).

## HW TEST 31. 10. 2026: upload opet zastavil, zbyva49690

Nova TAP stazena z FTP (session56 SIZE27733/RETR150/226 ve13:20:23-24).
UploadGAUNT3 session56 STOR13:20:44/150, bez226 pri kontrole.
Capture121952:152 uplnych2048B bloku=311296B; posledni data12:21:27.801UTC.
Serverpartial309248B, SHA256 shodny s odchozim prefixem teto delky.
Posledni jeden blok navic vUARTu nez vserverpartial; neni dokazano ztraceni.
V12:23:40.789UTC dalsich15B po132.988s, tj.prodlouzene cekani4x opravdu
probehlo, ale prenos neobnovilo. Overeny prikaz AT+CIPCLOSE=5 (obnova).
Uzivatel hlasi stejny vytuh/zbyva49690. Presnou ESP odpoved stale nemame,
jen odchozi smer. Uzivatel POTVRDIL chybu48 na konci. Zadna dalsi uprava kodu.
COM6 session43581 stale nahrava s limitem1800s od12:19:52UTC.
## COM6 ZAPNUT 31. 10. 2026 pro test nove TAP

Na pokyn uzivatele: COM6 3456000 Bd 8N1 receive-only, READY.
Exec session43581, limit1800s od12:19:52UTC (13:19:52 Praha).
Capture C:/Users/milan/AppData/Local/Temp/sara-uart-20261031-121952/.
Ukonceni souborem stop v tomto adresari. Uzivatel spousti EL a stahuje novou Saru.

## PREDANO K TESTU 31. 10. 2026: pauzy prenosu

Nova overena SARA_LOADER.tap je i na D:/zx/SARA_LOADER.tap.
SHA256 DAEBC52B13838B33D5866BE78E5E4E22B2B7C21D94DD1E8DF219B649D04BE39A
27733B, shoda s workspace overena. Predchozi kopie zalohovana:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-pause-fix-20261031-115423.tap.
Nahrat tuto novou verzi pred dalsim uploadem. Nekopirovan CFG ani jine soubory.
COM6 session96429 skoncila na automatickem limitu, STOPPED148934B.
COM6 je nyni OFF; pred dalsim testem znovu otevrit podle domluvy.
## AKTUALNI 31. 10. 2026: pauzy prenosu, hotovo pro novy HW test

Uzivatel zadal pokracovat, odolne cekani pri slabem spojeni i pro download,
sdilet co jde, minimalizovat bajty a odstranit nepouzite stare vetve.
Posledni HW test pred touto upravou: session53/STOR GAUNT3.TAP/150,
63 odchozich bloku=129024B; server v tu chvili126976B. Pak asi33.28s pauza,
CIPCLOSE5 a obnova. Uzivatel229914 zbyva, nakonec48. Bez226.
USB zachycuje jen odchozi smer; pricina prvniho chybejiciho ACK neprokazana.
Slabe spojeni bylo zamerne.

Hotovo: upload SEND OK ceka4x dele (jen tato faze), B muze cekani zrusit.
Zname CLOSED/WIFI DISCONNECT jej ukonci. Download prazdny buffer nepovazuje
za EOF: paced dotazy az2048, konec az prazdno+closed s posledni kontrolou.
B ma oddeleny navrat pro disk/screen/TXT; uklid pres existujici ABOR.
Timeout jde do existujici jednorazove obnovy. Zadny replay dat ani FTP resume.
Opraveny take dva32bit testy rest_len (65537/131074 nesmi byt nula).
Odstraneny ftp_upload_legacy.asm, prepinani jeho rezimu, stary parser,
look_for_ipd/look_on_fly, jejich decimalni helper a nepotrebne retezce.

Pri cisteni zachytil assembler prilis siroke odstraneni zdroje. Obnoveno,
vraceny i dosavadni guards/FIND/screen/recovery upravy. Zadne chybne
mezisestaveni nepredano naFTP. Znovu overeny vsechny regrese a chybejici
symboly proti predchozi dobre binarce (jen zamerny legacy ubytek).
Oba preklady0 chyb/varovani, HGFX OFF. 44 testbehu704319assertions,
navic TAP handoff1067. Nove pause69/build, upload1909BSD/181ESX.
Audit tests/transfer-pause-audit.md. Novy HW test stale CEKA.

Velikost oproti naposledy testovane TAP: podC000 -297B,
BSD bios_start A794->A66B, konecBIOS A88B, volno predBFE0 5676->5973B.
Banka6 B8B->B8E=2958B (+3B). SARA_LOADER.tap27733B.
ESX stejna uspora297B, banka+3B. Priorita stale BSDOS, pakESX, pakHGFX.

Uzivatel potvrdil SNA/Z80 na stroji. Pozdeji: nastaveni TAP spustit/smazat/
zustat v Sare; take precedence CFG cilove relace proti jiz existujici relaci.
Tyto dve veci nyni NEMENIT. Indikator poradi polozky stale odlozen.
Dalsi krok: nova TAP z FTP, kratky upload, GAUNT3, druhy upload;226, velikost,
obsah a navratadresare. Pak slaba sit/B a downloadpauza. Bezcommitu/pushe.
COM6 session96429 overena jako bezici pri dokoncovani; limit1800s od11:24UTC.
Capture temp/sara-uart-20261031-112400. Pred tvrzenim ze stale bezi overit.
FTPkopii aktualizovat az po testech, zaloha starekopie a shodaSHA256.
## Zivy COM6 capture31.10.2026 pro novou uploadovou verzi

Na vyslovny pokyn uzivatele znovuzapnutCOM6,3456000 Bd8N1, receive-only.
Exec session96429,READY,limit1800s od2026-10-31T11:24:00Z.
Zaznam C:/Users/milan/AppData/Local/Temp/sara-uart-20261031-112400/
rx.bin,chunks.jsonl,settings.json; stop pres soubor stop v adresari.
TestovatNOVOU TAP z FTPkopieD:/zx/SARA_LOADER.tap (spolecnyreceiver,
20MHzACK,7MHzDATA,EDIT), nepredchozi nactenou verzi. Predchozi8170skoncila.

## DOKONCENO31.10.2026: nova testovaci TAP i na lokalu FTP

Po vsech testech nahrana aktualni SARA_LOADER.tap take doD:/zx/SARA_LOADER.tap
(povolena eskalace pro zapis mimo workspace). SHA256 overeny se workspace:
6EE99D3AB8FF68B1946575DE924AE7FACD4A868D7B4B666713A703A803C6C02B.
Stara FTPkopie zalohovana do temp:
C:/Users/milan/AppData/Local/Temp/SARA_LOADER-before-upload-fix-20261031-112059.tap.
Ta nova kopie obsahuje spolecny upload receiver,20MHz ACK/7MHz DATA,
jasny offlineobraz po chybe, EDITclearing. +43B, volno5676 B.
Normalni callerFTPloader a testscripty jsou hotove; realny upload staleceka.
COM6 session8170 dosla na automaticky limit1800 s a je ukoncena; ulozeny
capture103104 obsahuje diagnostiku chyby16/48. Pred dalsim uzivatelskym
testem znovu otevritCOM6 dle navazujici domluvy; tedport neni drzen.
Bez noveho commitu/pushe.

## AKTUALNI 31. 10. 2026: nova uploadova vetev a EDIT, ceka realny test

Po potvrzenem navratu z preruseneho uploadu selhal prvni plny GAUNT3.TAP:
server session52 STOR11:35:07/150,36 bloku=73728 B, bez226. USB pak
CIPSEND0,6 bez ABOR, uzivatel16 a cekani, potom48. NMI flags D8/00 potvrzuji
neplatne spojeni/adresar; sipky blokuje flag, stary obraz zustal videt.
PC nedodan. Skutecny chybejici ESP vysledek stale nezname (USB jenven).

Uzivatel rekl pracovat dale a zadal EDIT mistoSS+Q, spocitat volne misto.
Hotovo: uploadmode0 sdili AT/activeFTP prijimac. Prompty/SEND OK na20MHz,
DATAzustava7MHz, UI3.5MHz. Potvrzeni/formalne chyby a fronta FTP jsou
cteny spolecnym parserem. CloseconsumeOK a pak skutecneFTP226; ABOR
pokracovani stejnym active-readerem. Chyby16/43 smeruji do jedne obnovy.
Pri zneplatneni spojeni se smaze stary adresar a vykresli offline stav,
takze nebudou videt nefunkcni sipky nad starou strankou. Stavove bajty
upload_last_event/ftp_last_error uchovaji prvni diagnostiku pres uklid.

INPUT: EDIT(CS+1,kod7) nyni vymaze radek; SS+Q uz ne. BREAK stale rusi.
Aktualizovan sara.hlp a regresni testy včetněskutecne klavesove matice.
Zmena klavesy sama o sobe0B. Cela nova uprava +43B pod C000, proti
predchozimu testovanemu sestaveni: bios_start A769->A794, konecA9B4,
volno predBFE0 5719->5676B. Banka6B8B=2955B beze zmeny.
Oba preklady0 chyb/varovani, HGFX OFF. Vsechny souvisejici regreseprosly:
upload1911/183,recovery149,input436,FIND1386 a dalsiFTP/TXT/CFG/screen.
Audit tests/upload-shared-receiver-audit.md. Hardware zatim NEovereno,
netvrdit ze upload je definitivne opraven ani ze prijem rychlosti byl pricina.

Aktualni SARA_LOADER.tap ve workspace sestaven. Kopie v D:/zx byla shodna
se STAROU testovanou verzi, nyni po kompilaci muze byt stara; aktualizaci
kopie na FTP provest az po testech/zalohovani a overit SHA256.
COM6 session8170 ma limit1800s od10:31:04UTC; zaznam103104 zustava ulozen.
Nespoustet nove uploady bez nahrani nove verze; po navratu uzivatele nejprve
kratky upload, pak GAUNT3 a druhy upload, overit226/velikost/navratadresare.
Bez commitu/pushe. Priorita BSDOS; indikator poradi stale pozastaven.

## POTVRZENO NA STROJI 31. 10. 2026: obnova po prerusenem uploadu

Uzivatel provedl upload ->NMI ->BS-DOS ->novy start bez Q/resetu Wi-Fi,
prihlaseni podle nej probehlo OK. Overen USB capture103104 a mistni FTP log.
Pred restartem35 bloku po2048 B (71680 B), STOR GAUNT3.TAP na lokalu,
server session51:11:31:43 150, bez226;11:32:03 disconnected.
USB v offsetu72565 zachytil skutecne AT+CIPCLOSE5, CIPRECVMODE0,
CIPSTATUS, nove CIPSTART0 na sarah.speccy.cz (vychozi CFG profil),
USER/PASS, NOOP, TYPE A, PASV, LIST a navrat PWD po docteni adresare.
Tim je konkretni automaticke odpojeni stare nedokoncene relace a nove
prihlaseni po restartu POTVRZENE hardwarem, vcetne funkcniho adresare.

Pozdeji capture ukazuje dalsi CIPCLOSE5 v offsetu73718 a nove pripojeni na
192.168.0.105; mistni server session52 11:32:43 USER/PASS230, LIST150/226,
PWD257 a nasledny NOOP200. Jde o nasledne dalsi pripojeni, nemichat ho
s prvnim automatickym obnovenim na vychozi server. Odpovedi ESP stale
nemame, ale serverovy log a uzivatelske potvrzeni souhlasi s prubehem.

Zbyva plny upload GAUNT3.TAP s novymi cekanimi (ukonceni226, velikost,
druhy upload, nasledny pruchod adresari). Test umele preruseneho uploadu
sam o sobe NEpotvrzuje kompletni upload ani vsechny varianty vypadku.
Kod ani TAPy ted nemenene. COM6 capture session8170 stale muze bezet,
limit1800s od10:31:04UTC; slozka sara-uart-20261031-103104. Raw obsahuje
prihlasovaci udaje, nevkladat jej do Gitu ani chatu. Bez commitu/pushe.

## Zivy odposlech 31. 10. 2026: test preruseneho uploadu a noveho startu

Na aktualni dotaz uzivatele zapnut COM6,3456000 Bd8N1 receive-only.
Exec session8170, READY, limit1800s od2026-10-31T10:31:04Z.
Vystup C:/Users/milan/AppData/Local/Temp/sara-uart-20261031-103104/
rx.bin,chunks.jsonl,settings.json; stop pres soubor stop v tomto adresari.
Plan testu: upload ->NMI ->BS-DOS bez Q a bez navratu do behu Sary,
pote znovu nacist aktualni SARA_LOADER.tap, Wi-Fi modul/server ponechat
bez resetu. Overit automaticke uzavreni stare relace a nove prihlaseni.
Aktualni test zatim bez vysledku. Predchozi capture9053 je ukonceny.

## AKTUALNI 30. 10. 2026: automaticke obnoveni zamrzle FTP relace hotovo

Uzivatel vyslovne zadal opravit36 pri startu nad zamrzlou relaci a aby Sara
sama odpojila starou relaci a znovu se nalogovala. Implementovano:
CIPSTATUS eviduje datovy socket1, jeho preziti pri kontrole spojeni vyvola
obnovu jeste pred NOOP/TYPE/PASV. Chyby4/36/48/49 pouziji stejnou obnovu.
Obnova invaliduje stav/cache, bounded vycisti stare odpovedi, CIPCLOSE5,
reset parseru a aktivni prijem, pak existujici auto_login s ulozenymi udaji.
CIPCLOSE ERROR se toleruje jen po overeni STATUSem, ze0/1 uz neexistuji.
Zdravou control-only relaci start zachova. Upload se sam neopakuje.

error_recovering:0 normal,1 plain cleanup,2 automatic reconnect. Jen JEDEN
pokus pres cleanup/prihlaseni/novy adresar. Druhe selhani zobrazi chybu a
vrati klavesnici; chybne USER/PASS ani uklid uz neroztoci login smycku.
Ostatni chyby take po uklidu vraci klavesnici, misto opakovani startovaciho
error_handler_loop. Novy fixed-RAM ftp_recovery.asm, status parser upraven.

Oba normalni loadery sestaveny bez chyb/varovani, HGFX stale OFF.
Test ftp_recovery 121 kontrol pro kazdou DOS variantu; vsechny souvisejici
regrese prosly. Podrobnosti tests/ftp-recovery-audit.md.
Naklad teto opravy +232 B pod C000: bios_start A681->A769,
konec BIOS A989, volno pred BFE0 5719 B. Banka6 stale B8B, stejna delka.
Novy SARA_LOADER.tap je pripraven na realny test.

Dalsi krok po navratu uzivatele: overit spusteni pri stare/nedokoncene FTP
relaci (automaticke odpojeni+login+adresar), pak upload GAUNT3.TAP.
Skutecny duvod ESP odpovedi pri drivejsi36 stale neni dokazany; netvrdit
hardware potvrzeni teto obnovy ani uploadove opravy bez dalsiho testu.
COM6 je NADaLE VYPNUT dle vyslovneho pozadavku, capture session9053 skoncil
441 B; nespoustet bez dalsi domluvy/testu. Zaznamy jsou ulozene v temp.
Bez commitu/pushe; posledni vzdaleny d8356dc. Indikator poradi pozastaven.

## AKTUALNI 30. 10. 2026: COM6 VYPNUT na zadost uzivatele; start chyba36/4

Uzivatel po nahrani nove TAP hlasi36 PRI STARTU, ne pri uploadu. Potom se
opakuje4. Musel odejit; zadal proverit a odposlech COM6 VYPNOUT. Splneno:
stopfile v sara-uart-20261030-192430, session9053 ukoncena (exit0),
STOPPED bytes=441. COM6 je uvolnen, zadny aktivni capture.
Ulozene rx.bin/chunks.jsonl zustavaji v temp slozce. NEznovuotevirat bez
navazujiciho testu po navratu uzivatele. Program/TAPy v tomto kroku NEMENENY.

Provereno USB a FTP log:
20:25:40 STALE session50 z nedokonceneho GAUNT3 uploadu. SARA po startu
odesila NOOP200, TYPE A200, PASV227. Potom uz zadny LIST ani CIPSTART1,
novy upload se vubec nerozbehl. Prvni USB cast ma109 B. Po potvrzovani chyb
UART pokazde CIPRECVMODE0, CIPSTATUS, CIPSEND0,6/NOOP, CIPSEND0,12/USER.
Server20:26:27 NOOP200/USER331; nasledne NOOP530/USER331 opakovane.
PASS se v novem pokusu NEODESLAL. Zadny novy STOR ani uploadovy blok.

Zdroj:36 je v receive_ftp_answer/rfa3 pri C z at_wait_send v moderni
(neuploadove) vetvi. C zde znamena explicitni AT_ERROR/SEND_FAIL/BUSY;
obycejny timeout moderniho cteni by skoncil48. Ktery z techto AT vysledku
nastal, NEVIME, dostupny USB proud odpovedi neobsahuje. Pri opakovane4
je sfcerr3 (neshoda ocekavaneho FTP kodu) a error_handler_loop automaticky
znovu get_status_ftp/NOOP, pak al_user_pass/USER. To vysvetluje opakovanou
pokusnou prihlasovaci smycku, ale presny chybne precteny kod nemame.

Nedokoncena predchozi FTP/datova relace je dolozena, zda prave ona zpusobila
36, je zatim HYPOTEZA. Neslibovat potvrzenou pricinu ani opravu36.
Dosavadni oprava55B usetreno v uploadovem cekani zatim na novem HW
uploadu NEBYLA overena; start selhal driv. Nasledujici test po navratu:
nejprve cisty stav ESP/FTP (po domluve restart Wi-Fi modulu / ukonceni stare
relace), overit start a adresar; pak teprve upload a novy COM6 capture.
Pokud36 zustane i pri cistem startu, nutno zachovat konkretni AT vysledek
pred potvrzenim chyby (NMI/RX_buf nebo cilena diagnostika), misto hadani.
Posledni build stale bios_start A681, banka6 B8B, volno5951 B, HGFX off.
Bez commitu/pushe. Indikator poradi stale pozastaven; dalsi prace BSDOS.

## Zivy odposlech pro test opraveneho uploadu

COM6 znovu OTEVREN,3456000 Bd8N1 receive-only, exec session9053,
limit1800s od2026-10-30T19:24:30Z. Novy vystup:
C:/Users/milan/AppData/Local/Temp/sara-uart-20261030-192430/
(rx.bin,chunks.jsonl,settings.json; stop vytvorenim souboru stop).
Uzivatel ma nahrat aktualni SARA_LOADER.tap s opravou uploadovych cekani.
Dalsi krok: precist posledni bajty tohoto NOVeho zaznamu a FTP log po
vysledku uzivatelskeho testu. Predchozi capture190332 uz neni aktivni.

## Aktualni checkpoint 30. 10. 2026: opravena uploadova cekani, ceka hardware

Uzivatel nemuze prepojit odposlech a na navrh opravit cekani rekl 'ok,
pokracuj'. Opravena potvrzeni uploadu, nikoli diskova cast ani deleni dat.
SEND OK nyni cte existujici look_on_fly po bajtech s timeoutem; neztraci
cast shody pri prestavce mezi ctenimi. Prompt uploadu stejne bounded,
char_zob premapovan na samotne > (nevyzaduje OK ani koncovou mezeru).
Po uspechu se dalsi UART bajty nemazou. Prazdny prijem/busy uz nemuze
znovu a znovu restartovat nekonecne cekani. Original FTP/IPD parser zachovan.

Test prokazal ztratu rozdeleneho SEND OK ve starem binarnim prekladu;
novy prosel 515 kontrol BSDOS/152 ESXDOS, vcetne simulovaneho uploadu
32768 a307201 B pres16KB banky a CIPCLOSE/226/navrat do adresare.
Prosly vsechny souvisejici regrese; podrobnosti tests/upload-wait-audit.md.
Neni tim potvrzen puvodni HW duvod abortu, odpovedi ESP odposlech neukazuje.

Sestaveny aktualni oba normalni loadery, bez chyb/varovani, HGFX vypnuto.
Oprava USPORILA55 B pod #C000: bios_start A6B8->A681, konec BIOS A8A1,
volno pred BFE0=5951 B. Banka6 stale B8B. Zmeny bez commitu/pushe.
Dalsi krok: uzivatel nahraje NOVY SARA_LOADER.tap a opakuje GAUNT3.TAP,
vcetne druheho uploadu a nasledneho pruchodu adresari. Dostupny USB
odposlech COM6 3456000 Bd zachovat stejnym zpusobem. Novy capture oddelit
od ulozeneho sara-uart-20261030-190332 (291612 B, zastaveno).
Indikator poradi polozky zustava pozastaven. Priorita BSDOS ->ESXDOS ->HGFX.

## Aktualni checkpoint 30. 10. 2026: NMI presne potvrzuje cekani na ABOR prompt

Uzivatel opsal HEX PC79C5, SP5FE6, zasobnik A17E,0080,8F12,8ABF,7E80.
Adresy PRESNE odpovidaji aktualnimu BSDOS prekladu s opravou screenu:
79C5 = OR D v receive_data1 (casovac receive_data_timeout).
A17E = navrat po receive_data_timeout v upl_old_check_module_answer.
0080 = pozadovany pocet bajtu; 8F12 = RX_buf; 8ABF = char_zob
("OK" CRLF "> ");7E80 = navrat z check_module_answer v cipsend_request.
Spolu s poslednim UART AT+CIPSEND=0,6 bez ABOR je tim potvrzeno, ze Sara
zamrzla pri cekani na prompt pro ABOR. upl_old_check_module_answer pri
opakovanem prazdnem prijmu zacina znovu bez celkoveho limitu.

Puvodni pricina vstupu do ful_abort stale neni dokazana. Vsech139 datovych
bloku po2048 B proslo na server bitove shodne (SHA256 overeno). Mozna
ztrata/rozdelene SEND OK, ale odposlech neobsahuje smer ESP -> Sara.
Nutny dalsi zaznam TX ESP / RX Sary pro odliseni chybejici/nespravne nebo
predcasne spotrebovane odpovedi. Zatim zadny dalsi zasah do ASM/TAPu.

Dosavadni capture zastaven vytvorenim 'stop' v temp slozce
C:/Users/milan/AppData/Local/Temp/sara-uart-20261030-190332/; zkontrolovat
ukonceni exec session4920 pred dalsim otevrenim COM6. Uchovat rx.bin a
chunks.jsonl, NEcommitovat raw komunikaci. Dalsi capture zalozit oddelene
pri stejne3456000 Bd po prepojeni smeru ESP -> Sara.

## Aktualni checkpoint 30. 10. 2026: UART zachytil upload session50

Uzivatel: upload tentokrat dojel podle obrazovky, ale na konci zamrzl.
UART COM6 capture v sara-uart-20261030-190332/rx.bin ma aktualne291612 B;
metadata LastWriteTime/Length jsou pri otevrenem writeru ZAVADEJICI, cist
skutecnou delku pres FileStream.Length. Zaznam obsahuje pouze SARA -> ESP,
nikoli odpovedi ESP (zadne SEND OK/Recv/+IPD). 139 prikazu
AT+CIPSEND=1,2048 a plnych139 payloadu =284672 B. Extrahovany payload
SHA256 presne souhlasi se souborem D:/zx/GAUNT3.TAP (284672 B).

Posledni UART prikaz je AT+CIPSEND=0,6 CRLF v offsetu291596 (UTC19:06:53).
Za nim uz neni ABOR ani dalsi prikaz. To odpovida vstupu do ful_abort a
cekani na prompt pro odeslani ABOR; normalni uploadovy CIPCLOSE=1 se po
datech NEODESLAL. Server log session50 STOR19:06:15 UTC /20:06:15 mistni
->150, stale bez226/ABOR. Nelze zatim dolozit puvodni duvod abortu
(chyba SEND OK je moznost, ne potvrzeni).

Uzivateli poslana async otazka: NMI PC,SP,prvnich8 slov zasobniku v
zamrzlem stavu. Cekame na odpoved. Alternativne dalsi odposlech TX ESP
(smer modul -> Sara), aby bylo videt skutecne potvrzeni/prompty.
Program ani TAPy se v teto diagnosticke fazi nemenily. Capture session4920
stale otevrena, automaticky limit1800s od19:03:32 UTC; stop pres soubor stop.

## Zivy UART odposlech COM6 - 30. 10. 2026

Uzivatel pripojil USB odposlech COM6, rychlost3456000 Bd. CoolTerm musel
uvolnit port. Capture je nyni OPRAVDU spusteny: exec session4920,
COM6 3456000 8N1, receive-only, bez odesilani, DTR/RTS false.
Skript tests/capture_uart.ps1, limit1800 s. Data a casove znacky:
C:/Users/milan/AppData/Local/Temp/sara-uart-20261030-190332/
rx.bin, chunks.jsonl, settings.json. Stop pres vytvoreni souboru 'stop'
v tomto adresari. Zaznam je mimo Git; necommitovat zachycene prihlaseni.
Dalsi krok: uzivatel zopakuje upload GAUNT3.TAP, pri zamrznuti zkontrolovat
konec rx.bin a FTP log. Smer odposlechu zatim nebyl uzivatelem upresnen.
Program Sary se pri priprave odposlechu nemenil.

## Aktualni checkpoint 30. 10. 2026: upload GAUNT3.TAP zamrzl

Uzivatel POTVRDIL funkcni opravu navratu ze screenu na stroji ('uz to jede').
Pak testoval upload asi300 kB a pruchod adresari. Upload zamrzl, bez cisla
chyby; podle obrazovky cca po jedne16KB strance. Precten konec lokalniho
FileZilla logu: session49,19:57:54 SIZE GAUNT3.TAP ->550 (normalni test
neexistujiciho cile), TYPE I200, PASV227;19:57:55 STOR ->150.
Nasledne zadne226 ani ABOR. Cilovy soubor D:/zx/GAUNT3.TAP ma30720 B,
LastWriteTime19:58:01 (15 bloku2048 B); NEBYL menen ani mazan agentem.
Serverovy log neukazuje pricinu zamrznuti na strane Sary/ESP.

Stary upload pouziva upl_old_check_module_answer, kde opakovany prazdny
prijem nebo busy muze cekat bez celkoveho timeoutu. Bez UART/NMI zaznamu
nelze urcit, zda aktualni zamrznuti je zde, pri SEND OK, nebo v ABOR.
Podobny drivejsi problem a referencni zdroj jsou zdokumentovany nize.
V tomto kroku nebyl menen program ani TAPy. Dalsi diagnostika: slibeny USB
odposlech AT/UART komunikace, pripadne NMI PC/SP pri zamrznuti; pak urcit
posledni uspesny prikaz/blok. Indikator poradi nadale pozastaven.
Posledni sestaveni stale obsahuje opravu screenu +15B; bez commitu/pushe.

## Aktualni checkpoint 30. 10. 2026: oprava navratu ze screenu

Uzivatel hlasi po screenu error49 ->21 ->4 a zadal zkontrolovat log.
Precten C:/Program Files (x86)/FileZilla Server/Logs/FileZilla Server.log:
obsah ma dnesni zaznamy, ac soubor ukazuje stary LastWriteTime. Session47,
19:47:23: 2BRSHLP1.SCR SIZE6144, RETR150/226 Transfer OK; potom PWD/NOOP
server stale spravne odpovida. UART dukaz chyby49 zatim nemame.

Ve zdroji screen konec nedocetl226 pred pasivni->aktivni zmenou prijmu.
Oprava: vypnout tisk, docist a overit226, uzavrit datovy kanal1, vypnout
pasivni prijem, teprve pak cekat na klavesu nad obrazkem. UI navrat stejny.
Naklad +15 B pod #C000, banka6 beze zmeny. BSDOS bios_start #A6B8,
konec BIOS #A8D8, volno do #BFE0 5896 B. Oba loadery prelozeny bez
chyb/varovani, HGFX vypnuto. Test screenu 222 kontrol pro kazdou DOS
variantu, souvisejici regrese prosly. Audit tests/screen-download-audit.md.
Dalsi krok: uzivatel nahraje NOVY SARA_LOADER.tap a zopakuje SCR6144/6912,
navrat klavesou a dalsi FTP operaci; overit zmizeni49/21/4 na stroji.

INDIKATOR PORADI JE POZASTAVEN: uzivatel chtel najit stare prubezne
pocitani. Git6.rijna jej neobsahuje, item_counter pridan21.rijna pro
save_dir_position/restore_dir_view, ne pro kazdy pohyb. Rozpracovany
novy indikator odstranen ze zdroju i sestavenych TAPu (nebyl otestovan).
Pripadny dalsi navrh nejprve podle uzivatelova smerovani. Priorita BSDOS,
pak ESXDOS, nakonec HGFX. Bez noveho commitu/pushe; posledni d8356dc.

## Aktualni checkpoint 30. 10. 2026: opraven navrat do rodice (kurzor na konci)

Uzivatel pri testu BSDOS hlasi spatny navrat stranky/kurzoru, vzdy posledni
polozka. Nalezena konkretni pricina: natvrdo IX+41 pro priponu kolidovalo
s hornim bajtem dir_list_pointer (IX+40..41). item_extension je IX+42.
ENTER tak posilal historii z RAM #5F80 do ROM #0A80 u bezneho adresare;
vadne obnovene poradi se pri navratu omezilo na konec seznamu.

Opraveny vsechny 3 pristupy k pripone na IX+item_extension-flag1; komentar
opraven a pridana kontrola rozsahu displacementu. Naklad PRESNE 0 bajtu.
BSDOS bios_start #A6A9, banka6 #B8B, volno pred #BFE0 stale 5911 B.
Oba loadery prelozeny bez chyb/varovani, HGFX vypnuto.

Novy tests/directory_roundtrip.test.js selhal na puvodnim prekladu pri
kontrole neporuseneho ukazatele historie, po oprave 140 kontrol pro kazdou
DOS variantu proslo. Realne ENTER/get_item_name/get_extension/save/pop,
item_add/sub/restore; simulovane FTP, obsah noveho adresare a vykresleni.
Pokryty BREAK i ENTER na '..', chybne CWD a prechod pametove banky.
Prosly i souvisejici regrese, podrobnosti tests/directory-roundtrip-audit.md.

Dalsi krok: uzivatel nahraje NOVY SARA_LOADER.tap a zopakuje pruchod
adresari v BSDOS. Priorita domluvena BSDOS -> ESXDOS -> nakonec HGFX.
Zmeny nadale bez noveho commitu/pushe, posledni vzdaleny d8356dc.

## Aktualni checkpoint 30. 10. 2026: posledni dotaz pro I/FIND

Hotovo na zadani uzivatele: klavesa I predvyplni posledni potvrzeny dotaz.
Prvni hledani je prazdne. Cache 64 B je v programove bance 6, mimo CFG/help
workspace; BREAK nebo prazdny ENTER ji nemeni. Uklada se puvodni velikost
pismen, samotny FIND nadale normalizuje jen INPBUFF. Kratsi novy dotaz ma
terminator na skutecnem konci. Pouziva se existujici input_line_edit.

find_input pod #C000 pristrankuje banku 6 po dobu editoru a ulozeni cache,
pote obnovi puvodni banku a Z/NZ. Nova bankova cast find_input_bank.asm.
Naklad teto zmeny: +19 B pod #C000, +81 B v bance 6 (17 kod, 64 cache).
BSDOS bios_start #A6A9, konec BIOS #A8C9, do #BFE0 volnych 5911 B.
Banka 6 #B8B B, cfg_file_here #CB8B. ESXDOS narust stejne +19/+81.

Oba normalni preklady bez chyb/varovani, HGFX vypnuto, aktualni oba loader
TAPy. Nove testy find_input: 1386 kontrol pro kazdou DOS variantu; prosly
navazujici regrese editoru, adresare, downloadu, FTP ochran, Wi-Fi, TXT,
a BSDOS CFG/profilu/helpu/uploadu/snapshotu. Audit tests/find-input-audit.md.
Dalsi krok: uzivatelsky test I -> dotaz -> I, editace a BREAK na stroji.
Zmeny nadale bez noveho commitu/pushe; posledni vzdaleny d8356dc.

## Aktualni checkpoint 30. 10. 2026: oprava ochran FTP klaves hotova

Uzivatel schvalil opravu s minimalnim narustem; predchozi help ponechat.
Hotovo: sdilene ftp_ready / ftp_item_ready / ftp_control_ready a ochrany
verejnych vstupu U/O/S/D/SS+D/CS+D/R/7/C/ENTER/BREAK/DELETE/6/Z.
Kontroluje se spojeni a CLOSED ridiciho socketu, u polozek platny adresar.
C dovoluje rucni FTP prikazy pri otevrenem TCP spojeni. Pametove operace
nad cachovanym adresarem zustavaji dostupne offline. Klavesa 7 je pred
branou platneho adresare. undraw_cursor bez adresare nesaha na ukazatel.
Podrobnosti a testy: tests/action-guards-audit.md, action_guards.test.js.

Oba normalni preklady bez chyb/varovani, HGFX vypnuto. Regresni testy
sestaveneho Z80 prosly, nove ochrany 1697 kontrol pro kazdou DOS variantu.
Naklad opravy +58 B pod #C000; odstraneni CS+L popisku -3 B, celkem
+55 B proti poslednimu commitu. BSDOS konec BIOS #A8B6, do #BFE0 volnych
5930 B (navic 32 B rezervovano do #C000). Banka 6 stale #B3A B.
Sestaveny SARA_LOADER.tap a SARA_ESX_LOADER.tap jsou aktualni.

Dalsi krok: uzivatel otestuje odpojene/pripojene ovladani na stroji,
zejmena R, downloady, ENTER a mazani. Nelze zatim tvrdit, ze vsechna
pozorovana zamrznuti zmizela. Zmeny jsou BEZ noveho commitu/pushe;
posledni vzdaleny commit d8356dc. Nize je historicky checkpoint auditu.

# Predtestovy checkpoint Wi-Fi — 22. 10. 2026

## Aktualni rozpracovano — 30. 10. 2026: audit klaves a podoba helpu

Uzivatel chce zkontrolovat klavesy a doplnit sara.hlp, radky nejvyse64.
Prohledany key_loop, INKEY tabulky, INPUT, roll, marking, FIND a dialogy.
CS+L nema login akci: INKEY vraci 76 (velke L), main reaguje pouze na
108 (l manualni login) a61 (=, SS+L automaticky). Overeno vykonanim skutecne
INKЕY s modelovanou matici i pro CS+M77, SS+M46, CS+D68.
Opraven zavadejici menu2 popisek Cs/ss+/L-login na ss+/L-login (jen text).
Rozsireny pracovni sara.hlp: samostatne oznacovani/odoznacovani (SPACE
posouva dolu, CS+M vse, SS+M odznacit), FIND nahradi oznaceni shodami,
hromadne D/DELETE, X/Z pro dlouha jmena, INPUT klavesy, CFG a dialogy.
Help ma121 radku, nejdelsi61 znaku, pouze ASCII. ASM funkce se nemenily;
preklad po zmene menu zatim neproveden, dnesni upravy bez commitu/pushe.

POSLEDNI STEERING: uzivatel chce nejprve ukazat podobu sve napovedy na
strance, libi se mu oddeleni ovladani s/bez pripojeni. Cekame na ukazku,
pak podle ni upravit strukturu helpu. Pri deleni respektovat take dostupnost
nacteneho adresare: nektere operace nad nim jsou pouze pametove.
Posledni zaloha dne29 je d8356dc na origin/fix-ftp-directory.

## POTVRZENO UZIVATELEM A PRIPRAVENO KE COMMITU — 29. 10. 2026

Uzivatel vyslovne potvrdil obe posledni funkce: K nacita a zobrazuje mistni
sara.hlp a G -> ENTER provadi pripojeni akci SS+L. Drive potvrdil funkcni
TXT, prijatelnou rychlost po cache optimalizaci a uspesne spusteni TAP.
Skutecny start snapshotu s NMI 1.67 zustava bez vyslovneho potvrzeni.
Potvrzeni funkci samo o sobe neznamena overeni vseho na realnem hardwaru;
realne Wi-Fi casovani a odlozeny upload maji stale drivejsi omezeni.

Na aktualni pokyn se dnesni zdroje, testy, audity, sara.hlp a sestavene
BSDOS/ESXDOS artefakty commituji a pushuji na origin/fix-ftp-directory,
https://github.com/milan-stava/Sarah_128.git. Posledni preklady jsou
bez chyb a varovani, HGFX je vypnute. Presny commit a vysledek pushe
overit v historii Gitu/posledni zprave; starsi zminky 'bez commitu' nize
jsou historicke. Dalsi prace podle novych testu/pozadavku uzivatele;
neopakovat uz potvrzene implementace.

## AKTUALNI: lokalni sara.hlp a SS+L po potvrzeni profilu

Uzivatel potvrdil zrychleni prohlizece jako snesitelne rychle. Dale zadal
mistni napovedu podobne CFG, vse pokud mozno do banky 6; VYSLOVNE nechce
pridavat kontroly delky help souboru a urcil nazev sara.hlp (ne sara.txt).
SARA_HELP.TXT proto prejmenovan na sara.hlp, distribuovat vedle sara.cfg.

Hotovo pro BSDOS: K-Hlp funguje nezavisle na FTP/adresari. Pomoci existujiciho
file_exist/load_init a cfg_read_file.load_body se soubor nacte do cfg_file_here
v bance 6 bez novych kontrol delky. Sdileny prohlizec ma text_local_base;
lokalni text cte primo z banky 6, bez datove cache/prepinani bank. FTP vstup
vzdy resetuje lokalni zdroj, aby dalsi TXT/POK/Z cetlo spravna data.
Pri chybejici napovede hlaska, pak normalni navrat. Help obnovuje rozlozeni
a cachovany adresar bez jakehokoli FTP prikazu i offline. Aktualni FTP cesta
se nevyzaduje pres PWD, misto ni se obnovi nadpis Sary.
Menu ma K-Hlp pri zachovani ostatnich klaves, zkraceno P-pw/S-sz/Q-q.
Napoveda 2220 B, aktualni volna oblast banky 6 zacina #CB3A.

Dalsi potvrzeny pozadavek: po ENTER ve vyberu CFG provest akci SS+L.
Cfg_browser vraci cfg_accepted: 1 jen pro platny ENTER, 0 pro BREAK/missing.
Pevny cfg_choose_profile zachova vysledek pres obnovu banky/UI a pak
CALL NZ,auto_login. Tim se zachovava cele puvodni chovani SS+L vcetne
pripadneho dotazu pri spojeni na jiny server. BREAK nepripojuje.
Vysledna klavesa je spotrebovana, navrat A=0, zasobnik vyvazeny.

Naklad pod #C000: help +30 B vcetne K dispatch/trampoliny, profil SS+L +7 B.
Posledni bios_start #A65F, konec BIOSu #A87F, volno pred #BFE0=5985 B.
Cela banka 6 2874 B; spolecny textovy prohlizec v ni 642 B.
Oproti zacatku dnesni implementace textu je nyni hlavni kod celkem +235 B.
BSDOS/ESXDOS binarky/TAP/symboly/listingy obnoveny: 0 chyb/varovani.
HGFX zustava vypnute.

Testy: lokalni help45 kontrol vcetne offline a skutecnych volani diskoveho
loaderu s modelovanym diskem; cfg_profiles10217, cfg_exit164 (ENTER vola
SS+L jednou, BREAK/missing ne); ostatni BSDOS regrese5564. Textovy prohlizec
336684 kontrol pro BSDOS i ESXDOS, vcetne navratu z lokalniho zdroje na FTP.
Viz tests/local-help-audit.md a tests/text-viewer-audit.md.
Dalsi krok: uzivatel testuje novou SARA_LOADER.tap + mistni sara.hlp (K),
a G/ENTER pripojeni. Fyzicke diskove cteni napovedy a tento novy loginflow
zatim bez uzivatelskeho potvrzeni. Dnesni zmeny stale bez commitu/pushe.

## Posledni zmena: rychlejsi Page Up; TAP start potvrzen uzivatelem

Uzivatel potvrdil TXT funkcni, Page Up ale trval asi sekundu; pozadal
o zrychleni. Behem prace take potvrdil, ze TAP uz se spustila.
Snapshot/NMI start 1.67 zatim v teto casti znovu nepotvrzen.

Novy text_fill nahradil pevny text_byte: nacita zarovnanych 256 B do
existujiciho INPBUFF, ktery po FTP uz nepotrebujeme pro nazev. Dalsi
buffer RAM nepridan; text_get ma 2B tag v bance 6 a cte cache. Pri novem
otevreni souboru se cache zneplatni. Podporuje CRLF/hranice bank/EOF.
Kresleni a zpetny scan bezi na 20 MHz, pred KEYSCAN zpet 3.5 MHz.
Historie stranek stale neni. HGFX se nezapinal.

Mereni sestaveneho Z80 kodu modelem, Page Up u konce 65535B textu:
drive 129108 prepnuti bank/4202370 instrukci, nyni 506/3113303.
Skutecne casovani na stroji nezmereno. Stress test vcetne dokresleni
predchozi obrazovky: 520 prepnuti dlouhe radky, 512 samotne LF.
Testy text_viewer: 336674 kontrol pro BSDOS i ESXDOS, vcetne cache,
zmeny souboru, CPU rychlosti a navigace pres 2700+ obrazovek.
Dalsich 15903 dosavadnich BSDOS regresnich kontrol proslo.
Obe projektove sestavy/TAP/symboly/listingy obnoveny: 0 chyb/varovani.
Pod #C000 za zrychleni +5 B: pevne mosty 195 B, celkovy prirustek
prohlizece proti zacatku implementace 198 B, bios_start #A63A,
volno pred #BFE0 6022 B. Bankovy prohlizec 620 B, cela banka 6 2759 B.
Dalsi krok: uzivatelsky test rychlosti Page Up v SARA_LOADER.tap.
Dnesni zmeny stale bez commitu/pushe, vcerejsi zaloha je 7818893.

## Posledni oprava z testu TXT: TYPE I prepisoval nazev pred SIZE

Uzivatel hlasil 2x 200 switching to binary a pak 550 could not get file size.
Pricina prokazana regresnim testem: send_type_command_i vola clear_inp_buf
a zapisuje "I" do INPBUFF, takze pri volani z text_viewer_control uz zrusil
pripraveny nazev. Server dostaval SIZE I (buffer nasledne trimovan prikazem).
Oprava: Z vstup view_as_text posila TYPE I PRED ziskanim/kopii nazvu;
ENTER TXT/POK jde na view_as_text.ready, protoze enter_directory uz TYPE I
poslal. V bankove text_viewer_control uz TYPE I neni. Kazdy vstup tak
posila TYPE jen jednou a SIZE dostane puvodni jmeno.
Novy regresni test pousti skutecnou rutinu TYPE (vcetne clear_inp_buf)
a zachytava nazev pri SIZE pro ENTER i Z. Pred opravou test selhal,
po oprave proslo 333876 kontrol pro BSDOS i ESXDOS (drivejsi dve dlouhe
navigacni stress smycky nebyly opakovany, ostatni sada ano).
BSDOS a ESXDOS projektove TAP/bin/symboly/listingy obnoveny bez chyb/varovani.
Pod #C000 +3 B za opravu: nyni celkem +193 B proti zacatku implementace,
bios_start=#A635, konec BIOSu=#A855, volno pred #BFE0=6027 B.
HGFX zustava vypnute. Dalsi krok: znovu testovat ENTER na TXT/POK a Z na CFG.

## Posledni opravy: NMI >=1.65 a rychlost extrakce TAP

Uzivatel testuje NMI 1.67; puvodni kontrola vyzadovala presne slovo #B536
(text 65 s inverznim poslednim znakem), proto 67 odmitla.
Work_snap nyni u obou cislic VER na #26D2/#26D3 odmaskuje bit 7,
overi ASCII cislice, spocita desitky*10+jednotky a prijme hodnotu >=65.
Podporovany rozsah teto dvouciselne kontroly je 1.65..1.99, ne obecne major2.
Vstupni adresy do NMI zustaly podle uzivatelova kodu #5AA0/#57E2/#11DD.
Nova tests/snapshot_entry.test.js: 214 pripadu, 712 kontrol (00..99,
normalni/inverzni posledni cifra, neplatne znaky, predani cisla a SP).

TAPmaster START jiz nastavoval 20 MHz. Na zadost uzivatele explicitne
pridan CALL set_3_5mhz do run1 pred predanim do ROM/loaderu. Nret navic
ponechava sve drivejsi nastaveni 3.5 MHz. Checksum varovani stale pokracuje.
Test tap_handoff nyni 1071 kontrol vcetne 20MHz startu a poradi navratu na
3.5 MHz pred ROM/loaderem. Tapmaster 977 B, banka 6 2716 B.
Aktualni BSDOS binarky/TAP/symboly/listing obnoveny: 0 chyb a varovani.
Hlavni kod pod #C000 beze zmeny, HGFX v beznem sestaveni vypnute.
Dalsi krok: znovu testovat SARA_LOADER.tap na uzivatelove NMI 1.67,
a rozbaleni TAP s checksum varovanim a naslednym startem na 3.5 MHz.

## Posledni oprava po uzivatelskem testu: checksum TAP je pouze varovani

Uzivatel upresnil, ze pri 'Checksum error' se MA pokracovat v extrakci.
Predchozi Codexem vlozeny RST 0 zpusoboval odchod (na stroji do NMI menu).
Evaluate_crc nyni po priprave hlasky konci JP bsdos_tm: zprava a navrat
volajicimu, bez resetu; dale se rozbaluje a normalne spousti podle toku kodu.
Sestaveni BSDOS vcetne SARA_LOADER.tap, binarky, symbolu/listingu obnoveno:
0 chyb/varovani. Test tap_handoff ma nyni 1070 kontrol vcetne shodneho
i neshodneho checksumu, navratu a vyvazeneho zasobniku. Tapmaster 974 B,
banka 6 2691 B; prostor pod #C000 beze zmeny (prirustek vieweru stale190 B).
HGFX se nezapina; bezna projektova TAP je klasicka ZX verze.
Starsim tvrzenim o fatalni chybe checksumu nize predchazi tato domluva.

## AKTUALNI: RAM prohlizec TXT/POK a libovolnych souboru

Uzivatel autorizoval implementaci s prioritou co nejmensiho kodu pod #C000.
Hotovo: ENTER na TXT/POK a klavesa Z pouzivaji view_as_text. V zustava save_app
(uzivatel vyslovne opravil docasny navrh V-Txt; zadne premapovani neprobehlo).
Menu je zkracene na 42 znaku vcetne Z-Txt, pridany ASSERT proti preteceni.
Ovladani prohlizece: vlevo predchozi obrazovka, vpravo dalsi, BREAK navrat;
pri odchodu ceka na uvolneni BREAK, aby se neprovedl nasledny parent dir.

text_viewer_bank.asm ma vetsinu kodu a vsechen stav v bance 6 (577 B).
text_viewer_io.asm ma mosty ve stabilni RAM (187 B): validace/kopie nazvu,
navrat do UI, mapovani dat, cteni bajtu a blokovy prijem bez disku.
Kazdy bajt pro scanner prepne datovou banku a zpet na 6; uzivatel to prijal.
Prijem pouziva cele bloky, omezene hranici banky. Zadne ukladani na disk,
buffer cele obrazovky ani historie stranek. Page Up pocita od zacatku
stejnym pruchodem bez kresleni. CRLF/CR/LF, TAB=mezera, ostatni netisknutelne
bajty=tecka. Aktualni ZX/HGFX rozmery jsou 64x24, HGFX bere max_chars/max_lines.
Budouci HGFX 512x384 vyzaduje upravu celkoveho GUI; zatim se nezavadelo.

Data jsou v bankach 4,0,1,3. Do #4000 vcetne zustane cely adresar zachovan;
pred prvnim zapisem do dalsi banky se zrusi validita adresare. Po navratu
se zachovany adresar prekresli z RAM, jinak znovu stahne. Plati i pro abort.
Velke soubory maji varovani a limit #FFFF bajtu, pak vracejici ABOR/NOOP
barieru (nova sdilena ftp_abort_transfer) pro korektni dokonceni protokolu.
Stary ftp_abort_download nadale provadi sve puvodni UI a reset zasobniku.
Mazani souboru a jinych diskovych rutin se prohlizec nedotyka.

Presne mereni proti stavu uzivatelovych vstupu pred implementaci:
bios_start #A574 -> #A632, cisty prirustek POD #C000 = 190 B.
Konec BIOSu #A852, volno pred #BFE0 = 6030 B; cela banka 6 = 2692 B.
Proti vcerejsimu commitu 7818893 je prirustek hlavniho kodu 205 B,
protoze uzivatelovy dnesni vstupy uz pred implementaci pridaly 15 B.

BS-DOS/ESXDOS/HGFX sestaveni 0 chyb a 0 varovani. Aktualni projektove
BSDOS/ESXDOS binarky/TAP/listingy/symboly obnoveny, HGFX kontrola pouze TEMP.
Pro BS-DOS testovat SARA_LOADER.tap. ESXDOS novy kod take potrebuje banku 6:
pridan kombinovany SARA_ESX_LOADER.tap. Stary SARAH12ESX.tap je pouze hlavni
blok a sam neni kompletnim dvoubankovym sestavenim.
Pridan ASCII SARA_HELP.TXT vedle sara.cfg, oba distribuovat se Sarou 128.
Nahrat TXT na FTP pro zobrazeni ENTER/Z; lokalni diskove cteni TXT neni.

Testy sestaveneho kodu: tests/text_viewer.test.js 333874 kontrol pro KAZDOU
ze tri variant, vcetne 65535 LF (>2700 obrazovek), dlouhych radku, hranic
bank, zkraceni 702026B souboru, castecnych/prazdnych ramcu a navratu pri
abortu/chybe. Dalsich 15903 dosavadnich BSDOS regresnich kontrol proslo.
Testy bezi CPU modelem ve V8 (Node neni v PATH), FTP/BIOS/kresleni simulovane.
Podrobnosti a Node prikazy viz tests/text-viewer-audit.md.
STALE CHYBI realne Wi-Fi, emulatorovy/hardwarovy vzhled a rychlost Page Up,
a drive odlozene skutecne spousteni TAP/snapshotu. Dalsi krok: uzivatelsky
test nove SARA_LOADER.tap. Dnesni zmeny zatim NEcommitovany ani pushnuty.
Vcerejsi checkpoint 7818893 je lokalne i na origin/fix-ftp-directory.
Starsim protichudnym checkpointum nize predchazi tento aktualni stav.

## Aktualni navaznost — 29. 10. 2026: spousteni TAP

## ZAVERECNY CHECKPOINT PRED SPANIM — navazat zde

Dodatecne uzivatel pozadal o lokalni checkpoint commit a push na origin,
vetev fix-ftp-directory. Pred commitovanim znovu sestaveny BSDOS i ESXDOS
vcetne projektovych TAP/bin/symbolu/listingu: oba 0 chyb, 0 varovani.
Projektova SARA_LOADER.tap tedy jiz obsahuje posledni ulozene zmeny.
Nize uvedeny pokyn k novemu prekladu pred testem zustava vhodny pri dalsich
upravach; tvrzeni o starych projektovych binarkach je timto prekonane.
Checkpoint zahrnuje rozpracovane spousteni TAP a snapshotu, test v emulatoru
a na stroji je nadale odlozen na rano. Dokonceni commitu/pushe viz historie
Gitu a posledni zprava chatu, nikoli starsi zminky 'NEcommitovano' nize.

Uzivatel odklada emulatorovy/hardwarovy test na rano. Nasledujici krok:
1. Precist tento checkpoint a overit aktualni zmeny, neprepisovat praci uzivatele.
2. Pred testem aktualizovat projektove binarky pres assembly.bat: posledni
   kontroly noveho snapshot kodu sestavovaly pouze do TEMP. Projektova TAP
   tedy nemusi obsahovat posledni snapshot upravy.
3. Testovat SARA_LOADER.tap (hlavni kod + banka 6), nikoli stary jediny blok.
4. Overit ENTER na TAP: stahnout jedinou polozku pod kurzorem, rozbalit,
   opustit Saru a spustit program. Aktualne puvodni TAP NEMAZEME:
   flag2 db 0, bit 5 neni nastavovan. Mazani je implementovane, menu zatim ne.
5. Overit ENTER na Z80/SNA: download, predani do konkretniho NMI menu.
   Pri nepodporovanem menu text/klavesa/uklid a navrat do Sary s puvodni
   RAM bankou. NMI adresy jsou dodane uzivatelem, skutecny beh neoveren.
6. Po vysledcich testu vyresit chyby a pripravit commit; dosud NEcommitovano.

Posledni ulozeny stav: obe varianty BSDOS/ESXDOS se kontrolne prekladaji
bez chyb/varovani. Text nmi_not_found_txt je v bance 6; slb CALL pts a pak
JP snap_not_found pod #C000; tam port23=#40, POP AF, CALL PAGE128, XOR A, RET.
Spolecny enter_tap/enter_snap uklada puvodni PAGE128_STATE pres PUSH AF.
Dispatch CP 3 / JP C bere TAP=0,Z80=1,SNA=2. Banka 6 ma aktualne #0843=2115 B.
Hlavni kod s BIOSem konci #A785: volno do #BFE0 je #185B=6235 B,
do #C000 #187B=6267 B, poslednich 32 B rezervovano pro strankovaci rutinu.
Automaticke kontroly TAP pred snapshot zmenami: handoff 1063, pripony 2474,
download return 26. Snapshot vetve zatim pouze kontrola zdroje a preklad.
Nove low-level Wi-Fi stale vyzaduje realne overeni, upload zustava odlozen.

Tento soubor uchovava pracovni domluvu a dalsi kroky, NIKOLI uplny prepis
chatu. Ukladani/obnoveni historie konverzace ridi aplikace; Codex je nezarucuje.
AGENTS.md uklada pri dalsim zahajeni tento checkpoint precist.
Nize jsou prubezne a historicke zaznamy; prednost ma tento zaverecny stav.

Nejnovejsi SNAP kontrola: nmi_not_found_txt je nyni v bance 6, pred cfg_file_here.
Slb CALL pts tiskne/ceka/uklidi pri stale pripojene bance 6, pak JP
snap_not_found v hlavnim kodu. Ten obnovi port23=#40, POP AF puvodni banky,
CALL PAGE128, XOR A, RET. Umisteni textu i vyvazeni zasobniku sedi.
BSDOS a ESXDOS kontrolni preklady do TEMP: oba 0 chyb, 0 varovani.
ASM ani projektove binarky pri kontrole nemenene. Skutecny NMI vstup
a ROM zavislosti pri cekani s port23=#63 zustavaji neoverene behom.
Predchozi tvrzeni, ze port23 musi byt obnoven pred cekanim, bylo odvolano:
nutnost neni dolozena; soucasny kod jej obnovi az po pts pred navratem.

Novejsi kontrola SNAP: uzivatel opravil rozliseni na CP 3 / JP C,enter_tap
a presunul snap_not_found pod #C000. PUSH/POP AF i navrat banky nyni sedi.
Zbyva presunout OUT (23),#40 pred CALL pts (nyni je az po tisku/cekani)
a definovat nmi_not_found_txt. Kontrolni BSDOS preklad: 1 chyba prave na
chybejicim textu; ESXDOS 0 chyb/varovani. ASM pri teto kontrole nemeneno,
vystupy pouze TEMP. Dvoji tisk uz odstranen; slb pouze pripravi HL/DE a JP.

POSLEDNI KONTROLA SNAP: uzivatel doplnil work_snap (NMI menu pres port 23,
#63, kontrola #26D2 na #B536, fnum -> #5AA0, SP=#57E2, JP #11DD).
Vstup enter_tap/enter_snap je spolecny, po downloadu uklada PAGE128_STATE
pres PUSH AF, prepina banku 6 a rozlisuje item_extension. Toto ulozeni sedi.
Aktualni BSDOS kontrolni preklad do TEMP: 4 chyby (tri JR z enter_directory
na enter_tap/enter_snap mimo rozsah +137/+133/+129, chybi nmi_not_found_txt).
ESXDOS kontrolni preklad bez chyb/varovani. Projektove binarky neprepsany.
Navrat slb je chybny: vola PRINTHL a pak pts (druhy tisk se zmenenymi registry),
a po call PAGE128 pokracuje XOR/RET stale v odpojene bance 6.
Navrh v chatu: slb obnovi port23=#40, pripravi HL/DE a JP snap_not_found
v hlavnim kodu pod #C000; ten CALL pts, POP AF, CALL PAGE128, XOR A, RET.
Rozliseni typu lze zkratit na CP 3 / JP C,enter_tap (kody 0/1/2).
NMI adresy/ABI je nutno overit proti konkretni verzi NMI menu; komentar
1.64 nesouhlasi se signaturou textu "65". ASM pri kontrole nemeneno.

NOVY POZADAVEK: pridat ENTER spousteni snapshotu SNA a Z80. Rozpoznani
pripon (A=1 Z80, A=2 SNA) a download pod kurzorem jsou k dispozici.
V projektu ani prohledanych okolnich zdrojich nebyl nalezen BS-DOS loader
techto formatu. TAPmaster zpracovava TAP, neni to loader SNA/Z80.
Uzivateli polozena otazka na existujici loader nebo BS-DOS prikaz, ktery
pouziva. Cekame na odpoved pred zapojenim; zadna snapshot ASM vetev zatim
nepridana. Nezaměnovat start rozbaleneho BASICu pres NEW s podporou snapshotu.

AKTUALNI OPRAVA: nizsi hlaseni o nefunkcni relokaci je jiz historicke.
Na zadost uzivatele opravene DISP/ENT: blok loaderu #5B00 je oddelen od
bloku #4000 a fyzicka pozice banky 6 se obnovuje pres ENT, bez ORG.
Tapmaster ma 975 B, banka 6 2055 B; stpb=#5B00, rstpe=#5B6A.
Work_tap kopiruje pri DI; az START na #4000 pres PAGE128 pripoji RAM 0.
Bit 5 mazani se zachyti pred zmenou banky a IX. Bit 6 je stale pouze rezerva.
Buffer seq_buff=#C400, seq_buf_len=#3800 ma predni i zadni rezervu na
sektorove zaokrouhleni (puvodni #C000/#4000 mohlo pretekat nebo sahat pod banku).
Inicializace mazani obrazovky ma urcene cele BC=#1300.
Chybny XOR checksum nyni po hlaseni konci RST 0: zadne mazani/spusteni.
BS-DOS predani v enter_directory/enter_tap ohranicene IFDEF bs_dos.
BSDOS i ESXDOS sestaveni aktualizovana: 0 chyb, 0 varovani, symboly/listingy
a projektove vystupy obnoveny; SARA_LOADER.tap obsahuje i celou banku 6.
Nova tests/tap_handoff.test.js: 1063 kontrol baleni, realneho kopirovani,
predani na #4000, zachyceni volby mazani, prepnuti banky az po kopii,
predani loaderu na #5B00 a mezi sektorovych cteni. ROM/disk/paging simulovany.
Regrese 89a: 408 pripadu/2474 kontrol; download_return: 26 kontrol.
Node neni v PATH; JS testy vykonany dostupnym V8 runtime s timtez CPU modelem
a nacitenymi skutecnymi sestavenymi daty. Test handoff lze spustit take Node
s cestou k build slozce obsahujici bsd.sym a SARA_LOADER.tap.
STALE NEOVERENO: skutecne BS-DOS diskove operace, Wi-Fi prenos a start hry
pres ROM v emulatoru/na stroji. Dalsi krok je tento integracni test.

Kontrola cele cesty po uprave mazani: NYNI NEPOUZIVAT VYSLEDNY BUILD.
Kontrolni preklady do TEMP (projektove binarky neprepsany): BSDOS 0 chyb,
2 varovani, ESXDOS 1 chyba (work_tap neni pod IFDEF bs_dos).
Symboly BSDOS: tapmaster_start=#C437, tapmaster_len=#8800 (chybna delka!),
program_page_end=#4C37 a program_page_len=-#73C9, nikoli nula.
Podminka program_page_len>0 proto vynecha baleni banky 6.
Work_tap by kopiroval #8800 B na #4000 a prepsal i hlavni kod a fnum.
Vnoreny DISP #5B00 assembler ignoruje: stpb=#431D, SLAVE=#4380,
nret=#4351, rstpe=#4387, ackoli se loader kopiruje na #5B00.
Nejprve opravit oddelene relokacni bloky #4000 a #5B00 a obnovu fyzicke
pozice banky 6; pak znovu preklad a overeni velikosti/kopirovani/loaderu.
Kontrola neprovedla nove upravy ASM. Beh na emulatoru/hardwaru neoveren.

Posledni uprava Codexem: TAPmaster START zachyti flag2 bit 5 do del_tap+1
pred dalsimi volanimi a zmenami IX. del_tap nyni pri nule preskoci mazani,
pri #20 maze input_file. Odstranen stary test bitu 1 a neurceneho A.
V hlavnim ASM zdokumentovany bity 5 (mazani) a 6 (rezervovany navrat).
Kontrolni BSDOS preklad sjasmplus 1.20.3 s vystupy do TEMP: 0 chyb, 2 varovani:
vnoreny DISP v tapmaster.asm a preteceni ORG v 2nd_program_bank.asm.
Sestaveni hlasi program_page_len=0 a nevytvori uplnou dvoubankovou TAP.
Pred testem opravit relokaci DISP/ENT/ORG. Funkcnost mazani na stroji ani
emulatoru neoverena; checksum chyba nadale jen hlasi a pokracuje.
Projektove binarni vystupy nebyly timto kontrolnim prekladem prepsany.

Uzivatel implementuje ASM sam, Codex kontroluje a navrhuje kod v chatu.
Aktualne uz je zapojeno get_extension a item_extension na IX+41,
ftp_download_file_under_cursor a enter_tap s predanim do work_tap v bance 6.
Novy tapmaster.asm se kopiruje na #4000; vstupni cislo bere z fnum.
Zatim se implementuje natvrdo rozbaleni a spusteni, menu prijde pozdeji.
Kontrola zdroje nasla volne sousedni bity flag2 (IX+3): 5 a 6
(take 7 je volny). Navrh: bit 5=1 smazat puvodni TAP po uspesnem rozbaleni,
bit 6=1 zustat v Sare, 0 spustit rozbaleny program. Zatim pouze navrh,
ASM deklarace ani TAPmaster nebyly Codexem upraveny. Stary test bitu 1
v TAPmasteru koliduje s dokumentovanym AP CUR/DEF a musi byt nahrazen.
Setrvani v Sare zatim neni funkcni: TAPmaster meni SP a prepise banku 6;
navrat bude vyzadovat dalsi upravy. Posledni zmeny nebyly prelozeny/testovany.
Nize starsi domluva, aktualni stav vyse ma prednost.

Uzivatel chce pokracovat implementaci spousteni TAP souboru. Potvrzeny postup:
ENTER na polozce zjisti priponu; TAP se vzdy nejprve ulozi a rozbali.
Dve nezavisle volby musi byt trvale dostupne jako prepinace v menu:
spustit po rozbaleni ano/ne a smazat puvodni TAP po rozbaleni ano/ne.
Uzivatel vyslovne nechce dialog pri kazdem stazeni TAP. ENTER pouzije aktualni
nastaveni menu bez dalsiho dotazu. Konkretni klavesy, vychozi hodnoty,
trvale ulozeni nastaveni a mechanismus rozbaleni/spusteni zatim nejsou
potvrzeny. Dalsi krok: navrhnout zacleneni prepinacu do existujiciho menu
a proverit rozbaleni/predani BS-DOSu pred implementaci.
Nezaměnovat sara_tap.asm (baleni samotne Sary) za spousteni vybrane TAPky.

Dolozeny stav: 89a/get_extension je ve zdroji za 89), zatim bez volajicich.
ENTER obsluhuje enter_directory, ktere dosud rozlisuje adresare a obrazky
podle velikosti. Nova funkce spousteni TAP zatim nebyla pridana.
Existujici necommitnute zmeny vcetne 89a zachovat; v teto etape nebyl menen
assembler ani provaden novy preklad nebo test.

Domluva k navaznosti: Codex prubezne uklada stav a dalsi kroky sem; uzivatel
oznami zavreni VS Code, aby mohl vzniknout zaverecny checkpoint. AGENTS.md
uklada pri dalsim zahajeni tento stav precist. Historii chatu to nenahrazuje.

## Rutina 89a get_extension

Pridana samostatna rutina za 89), bez zmeny puvodniho get_item_name nebo
jeho volajicich. Vstup HL=platny nazev, BC=16bitova delka, item_name_page=banka
(vystup 89). A vraci TAP=0, Z80=1, SNA=2, TZX=3, SCR=4, TRD=5, SCL=6,
TXT=7, POK=8, AY=9, ostatni/chybejici/prazdna pripona=10. ASCII case insensitive.
Zachovava BC/DE/HL, IX/IY, alternativni registry, mapovani banky i fdp_pointer.
Jde pouze o priponu nazvu; typ soubor/adresar musi volajici vyhodnotit z 89).

Proti c2d9dbc +165 B v hlavnim kodu: kod 135 B, tabulka 30 B, bez noveho
pracovniho bufferu. bios_start #A501, volno pred #BFE0 6335 B. Banka 6 stale
1066 B, SARA_LOADER.tap stale 25841 B. Symboly get_extension_code_len a
get_extension_len vyjadruji presnou velikost kodu a celeho bloku.

BSDOS/HGFX/ESXDOS preklady bez chyb/varovani; nova sada 408 pripadu a 2474
kontrol pro kazdou variantu, vcetne skutecneho volani puvodniho 89), vsech
hranic bank, jmen nad 255 B a az 65530 B, chybejicich a ruzne dlouhych pripon,
obnovy libovolne puvodni banky a ochrany dat. Hlavni BSDOS regrese celkem 15906
kontrol. Rutina zatim neni zapojena do uzivatelske funkce. Bez noveho commitu.
Podrobnosti viz tests/extension-audit.md. Nize je stav pred jejim pridanim.

## Aktualni oprava INPUT: soubeh dvou klaves nerusi editaci

Proti a6958e3 +14 B v hlavnim kodu, bios_start #A45C. Volno pred #BFE0
6500 B. Banka 6 stale 1066 B, SARA_LOADER.tap stale 25841 B. Celkem INPUT
proti 4603dbd +157 B. KEYSCAN, INKEY, opakovani klaves ani prodlevy beze zmen.

INKEY vraci kod 1 jak pro BREAK, tak pro dve bezne soucasne stisknute klavesy.
Nova interpretace kodu 1 jako zruseni INPUT v a6958e3 proto zpusobovala
vypadnuti z editoru pri rychlem psani, bez ulozeni. INPUT nyni pri kodu 1
overi skutecne stisknuty SPACE (#7FFE, bit 0) i CAPS SHIFT (#FEFE, bit 0).
Pri jinem soubehu pokracuje v cekani na klavesu a zachova obsah i kurzor.

Preklady BSDOS/HGFX/ESXDOS bez chyb a varovani. Vsech 13432 hlavnich BSDOS
kontrol proslo; INPUT sam 429 BSDOS, 417 HGFX, 429 ESXDOS. Testy vykonavaji
i skutecny INKEY s matici klaves (A+S, Q+W, BREAK, SPACE+A, CS+A a SS+Q),
overuji ignorovani soubehu a pokracovani editace/potvrzeni uzivatele i hesla.
Vypnuti nove fyzicke kontroly zamerne zpusobi selhani regresniho testu.
Uzivatel 28. 10. 2026 potvrdil opravu v emulatoru. Realny hardware a Wi-Fi/FTP
nadale cekaji na overeni. Nize je stav pred touto opravou.

## INPUT v a6958e3: predvyplneni hodnot a prazdne heslo

Proti commitu 4603dbd hlavni kod narostl o 143 B. bios_start #A44E,
bios_len 544 B, volno pred #BFE0 nyni 6514 B. Banka 6 stale 1066 B,
CFG limit 15317 B. TAP stale 25841 B (SARA1 ma pevnou velikost 24576 B).

Spolecny editor nabizi aktualni server, uzivatele, heslo, nazev souboru,
desetinnou pocatecni adresu a pri RNTO soucasny nazev polozky. Kurzor zacina
na konci, SS+Q skutecne vycisti radek. Novy adresar, vlastni FTP prikaz
a hledany vyraz nemaji ulozenou vychozi hodnotu a zacinaji prazdne.
Editor ma 63 textovych sloupcu a jeden pro kurzor, limity poli respektuji
CFG (host 45, user/pass 31, file 56, start 5; upload lokalni jmeno 10/12).
ENTER potvrzuje obsah nezavisle na poloze kurzoru. BREAK (CS+SPACE) rusi vstup;
zachovano je take stare ruseni kodem 4 (CS+3), nikoli standardni EDIT (CS+1).

Prazdne heslo potvrzene ENTER se ulozi/odesle jako prazdne; zruseni ponecha
puvodni hodnotu. Maskovani plati pro puvodni i nove znaky a po navratu se
vypne. Automaticky login pripravuje USER a PASS oddelene, vcetne prazdneho
hesla; nehrozi LDIR s BC=0 ani zbytek uzivatelskeho jmena za kratsim heslem.
Posuny jsou ohranicene uvnitr INPBUFF; plne pole pri vlozeni neztraci konec.

BSDOS, HGFX a ESXDOS prelozeny bez chyb/varovani. Nova sada input_editor
prosla: 341 kontrol BSDOS, 329 HGFX, 341 ESXDOS. Spolecne s predchozimi
regresemi 13344 kontrol hlavni BSDOS sestavy. Testy vykonavaji skutecny
editor, maskovani, editaci, mazani, settery, prevod adresy a sestaveni
USER/PASS vcetne celeho automatickeho/manualniho loginu se simulovanou siti.
Ve dvou ZX pripadech bezi i skutecny CHAR; HGFX VRAM a realne Wi-Fi casovani
se netestuji. Uzivatel 28. 10. 2026 potvrdil funkcnost noveho INPUT v emulatoru.
STALE JE POTREBA OVERENI NA REALNEM STROJI, vcetne Wi-Fi/FTP a prazdneho hesla.
Podrobnosti v tests/input-editor-audit.md.

Nize jsou historicke checkpointy pred upravou INPUT.

## Aktualni vyber profilu: posun po jednom radku

Sipky uvnitr okna meni pouze sdileny kurzor a hodnoty vybraneho profilu.
Na dolnim/hornim okraji se obraz posune o jeden textovy radek a vytiskne
se pouze novy nazev. Nadpis se kresli jednou pri vstupu, limit je 32 profilu.
Kopie obrazu respektuje prekryv v obou smerech (LDIR/LDDR); kurzor se pred
posunem odstrani. ZX i HGFX maji vlastni rozlozeni obrazu v bance 6.

Proti predchozi 962B verzi banka 6 +104 B, nyni 1066 B. Hlavni kod beze zmeny.
Proti commitu 19f060d celkem +660 B (banka +622, hlavni +38).
Volno do #BFE0 stale 6657 B, CFG nejvyse 15317 B, SARA_LOADER.tap 25841 B.
BSDOS, HGFX a ESXDOS preklad bez chyb/varovani. Proslo 13003 kontrol:
685 CFG, 10195 vyberu/bitmapoveho posunu, 144 navratu ENTER/BREAK a 1979 ostatnich.
Testy spousteji skutecnou kopii ZX obrazu, kontroluji vsech osm pixelovych
pruhu, pohyb obema smery, krajni polohy, zmenu smeru i absenci prekreslovani
nazvu uvnitr okna. HGFX zatim pouze prelozen, overit vzhled v emulatoru.
Nove low-level Wi-Fi rutiny stale cekaji na realny hardware; upload odlozen.

Kontrola hlaseneho padu po ENTER: v kodu navratu nebyla nalezena chyba.
Novy cfg_exit.test.js spousti skutecny tisk, obnovu dvoupolozkoveho adresare
a celou hlavni klavesovou smycku az po dalsi klavesnicovy dotaz, s prazdnym UART.
ENTER/BREAK overeny s adresarem i bez nej, po rolovani i bez pohybu, vratane
obnovy nastaveni, IX, vyvazeni volani, bank a hlidani pameti pod kodem.
Program/TAP beze zmeny (+0 B). Uzivatel pri opakovani pad nereprodukoval;
nasleduje overeni na realnem stroji, pricina puvodniho padu nepotvrzena.

Nize je historicky stav pred doplnenim posunu obrazu.

## Vyber profilu: sdileny kurzor a CALL G

Seznam ma nadpis Your profiles: a stejny kurzor pres cely radek jako adresar.
Vstup draw_cursor_row sdili skutecny vykreslovaci kod, preskakuje pouze
adresarove mapovani banky. Pri kresleni profilu zustava pripojena banka 6.
Nadpis a zvyrazneni se pri navratu uklizi; pozice adresare se nemeni.
G je obsluhovane CALL Z, navrat RET s A=0. Limit stale 32 profilu.

Banka 6 nyni 962 B, hlavni kod proti 19f060d +38 B: celkem +556 B.
Proti predchozi variante G je to celkem +31 B (banka +35, hlavni kod -4).
SARA_LOADER.tap 25 737 B, SARA2 962 B, CFG nejvyse 15 421 B.
Volno do #BFE0 6 657 B. Preklad bez chyb/varovani. Proslo 3 009 kontrol:
688 CFG, 342 profiloveho vyberu a 1 979 ostatnich regresnich kontrol.
Testy kontroluji i skutecny zapis celeho radku a zasobnik pri CALL klavesy G.
Ukazkovy soubor uzivatel prejmenoval ze sara.cfg.txt na sara.cfg; testy jej
ctou pod novym nazvem. Podrobnosti viz tests/cfg-profiles-audit.md.
Nove low-level Wi-Fi rutiny stale nejsou overene na realnem hardwaru.
Novy vyber a vzhled jeste overit v emulatoru, upload zustava nefunkcni.

Nize je historicky stav prvni varianty vyberu G pred sdilenym kurzorem.

## Vyber CFG profilu za chodu — klavesa G

Implementovan vyber prvnich 32 profilu podle Name=, po 8 na stranku.
G vzdy znovu nacte sara.cfg. Sipky meni hodnoty v kolonkach, Enter ponecha
vybrany profil, BREAK vrati nastaveni pred vstupem. Port je ve vyzve vyberu.
FTP spojeni se samotnym vyberem nemeni. Navrat obnovi cachovany adresar
vcetne puvodni pozice, bez PWD, noveho LISTu nebo zasahu do historie.

Kod je ve 2nd_program_bank.asm, banka 6. Zaloha vyuziva existujici INPBUFF,
neni pridana dalsi zalozni pamet ani tabulka vsech profilu. Opet pouzit CFG
parser a tiskove rutiny. Doplnena kontrola delky CFG pred nactenim tela
souboru a oprava tisku prazdneho maskovaneho hesla.

Proti 19f060d celkem +525 B: banka 6 z 444 na 927 B (+483), hlavni kod +42 B.
Volno do #BFE0 6 653 B. SARA_LOADER.tap 25 702 B; SARA1 24 576 B, SARA2 927 B.
Limit 32 i 64 zabira stejne; zvoleno 32 podle uzivatele. Proti prvni variante
vyberu se 16bitovymi indexy usetreno 9 B v bance 6 a dalsich 6 B v trampoline.
Preklad bez chyb/varovani, 688 CFG a 132 browser kontrol, drivejsi regrese 1979.
Podrobnosti a meze overeni viz tests/cfg-profiles-audit.md. Novy vizualni vyber
jeste vyzkouset v emulatoru. Nove low-level Wi-Fi rutiny nadale cekaji na realny
hardware; upload zustava odlozeny nefunkcni problem. Zatim bez noveho commitu.

Nize jsou historicke checkpointy pred pridanim vyberu G.

## Aktualni checkpoint CFG — 27. 10. 2026

BS-DOS verze umi nacist soubor sara.cfg a prevzit z nej vychozi profil
s Default=1. Zdroj druhe programove banky je 2nd_program_bank.asm;
banka je nyni fyzicky RAM 6 a pozdeji bude obsahovat i dalsi rutiny.
Uzivatel overil aktualni sestaveni v emulatoru a potvrdil funkcnost CFG.
Posledni BSDOS preklad: 0 chyb, 0 varovani. SARA_LOADER.tap obsahuje BASIC,
SARA1 (#6000, 24 576 B) a SARA2 (#C000 v bance 6, 444 B).
Uspora proti predchozi 525B verzi je 81 B.

Nove low-level komunikacni rutiny Wi-Fi (AT/FTP, cekani a prijem odpovedi)
STALE NEJSOU OVERENE NA REALNEM HARDWARU. Emulatorovy test CFG nenahrazuje
realny test Wi-Fi. Ten zustava naplanovan s UART zaznamem a logem FileZilly.
Upload zustava znamy nefunkcni/odlozeny problem.

Aktualni zkraceny CFG loader je rucni uprava uzivatele, pouziva load_init
a load_file+4. Predchozich 709 CFG kontrol overovalo drivejsi 525B loader;
testy loaderu vyzaduji prizpusobeni soucasne variante. Detaily a omezeni
viz tests/cfg-audit.md. Zmeny kodu pri tomto commitovani nebyly provadeny.

Nasledujici oddil popisuje historickou 525B variantu pred rucnim zkracenim.

## CFG v bance 6 — 27. 10. 2026

load_cfg a parser jsou opravene v 2nd_program_bank.asm. Start mapuje banku 6,
nacte sara.cfg, overi cely vybrany Default=1 profil a prevezme hodnoty,
pak vrati banku 0. Chybny/chybejici CFG ponecha nastaveni; IX/IY zustavaji
zachovane. Overena skutecna 32bitova delka tela, meze banky a navraty DOSu.
Pouzit kompletni SARA_LOADER.tap s BASICem, SARA1 a SARA2. Samotny stary
hlavni blok banku 6 neobsahuje. program_page_len je nyni 525 B, po optimalizaci
z 581 B (uspora 56 B). CFG muze mit nejvyse 15 858 B. Volno do #BFE0 6 695 B.
Ukazka sara.cfg.txt; 709 CFG kontrol proslo, take 1 979 dosavadnich regresnich kontrol.
Podrobnosti a meze overeni viz tests/cfg-audit.md.
BS-DOS sestaveni bez chyb/varovani, ESXDOS kontrolni preklad bez CFG take.
Realne nacteni z disku a strankovani zatim cekaji na test.

Nize je historicky mezistav pripravy TAP a Wi-Fi checkpointu.

## Priprava CFG a dvoublokove TAP — 25. 10. 2026

Realne testovani Wi-Fi je na pokyn uzivatele odlozene. Novy BASIC loader je
v sara_loader.asm / SARA_LOADER.tap a automaticky startuje na radku 10.
BSDOS sestaveni doplni do SARA_LOADER.tap za BASIC bloky SARA1 (#6000, #6000
bajtu, tedy #6000..#BFFF) a SARA2 (banka 6, #C000, program_page_len bajtu).
Zdroj baleni je sara_tap.asm. program_page_len je zatim EQU 0, protoze data
banky 6/CFG jeste nejsou definovana; pro tuto hodnotu se obnovi pouze BASIC
loader a assembler vypise, ze CODE bloky cekaji na skutecny obsah. Po doplneni
banky nastavit delku podle skutecneho konce dat. Uplna TAP vyzaduje 1..16384 B.
Puvodni BSDOS raw obraz i jednosouborova SARAH12BSD.tap zustavaji dostupne.
Baleni overeno testovacimi daty odlisnymi v bance 0 a 6, delky 4 a 16384 B,
hlavickami, kontrolnimi soucty a odmitnutim delky 0/16385. Spustitelny obraz
Sary se touto pripravou nezmenil. ESXDOS zustava odlozeny.

## Dosavadni stav oprav Wi-Fi

Aktualizace po checkpointu `5c865b3`: uzivatel povolil opravy sdileneho Wi-Fi
protokolu. Sdileny parser a nasledne opravy inicializace jsou implementovane;
podrobnosti a meze jsou v `tests/wifi-protocol-audit.md`. BSDOS sestaveni bez
chyb/varovani, 1 979 automatickych kontrol proslo. Proti checkpointu +1 398 B,
volno do #BFE0 6 720 B. Etapa inicializace pridala 195 B; nasledne odstraneni
dvou volani prazdneho print_bauds a jeho RET usetrilo 7 B. Dokonceni/preruseni
downloadu bylo prevedeno na spolecny parser (+160 B).
Tento predtestovy checkpoint uchovava zmeny pred overenim na skutecnem stroji.

Po checkpointu 22305ba uzivatel na stroji nacetl adresar, ale nasledovala chyba
39. Simulace celeho dr_end presne reprodukovala chybu pri UNLINK + ERROR:
parser vracel chybu uz na UNLINK a priradil zbyvajici ERROR prepnuti rezimu.
Oprava rozlisuje oznameni UNLINK od skutecneho terminalu a sdili kontrolovane
zavreni datoveho kanalu s abortem downloadu. Oprava usetrila 9 B a zatim neni
commitnuta ani overena na stroji. FTP log potvrzuje LIST/226; UART sled zatim
neni zachycen, proto skutecnou posloupnost odpovedi modulu jeste overit.
Upload zustava nefunkcni a jeho telo/legacy parser nebyly prepsany.
Nize je historicky zaznam checkpointu; puvodni pozastaveni Wi-Fi auditu uz
neplati. Inicializace rychlosti byla proverena a opravena; vyber/pripojeni AP
neni v tomto sestaveni aktivni. Download uz pri abortu nepouziva stary prijem
uploadu; ceka na kompletni ABOR a NOOP, pak zavre data a opusti pasivni rezim.
Zbyva overeni na stroji a odlozeny upload. Neni tvrzeno, ze je kompletni
komunikace overena na hardwaru.

Pri realnych testech zachytit surove UART bajty pokud mozno v obou smerech
vcetne casovych znacek a soucasne log FileZilla Serveru. Overit start/login,
LIST a vnorovani, download, B behem downloadu i tesne pred dokoncenim,
nasledny LIST/dalsi download a Q/RANDOMIZE USR.

## Historicky stav checkpointu 5c865b3

Tento commit je pracovni checkpoint. **Upload neni funkcni a neni pripraven k vydani.**
Na zadost uzivatele je prace nyni zastavena; dalsi zmeny az po domluve.

## Overeno uzivatelem na stroji (BSDOS)

- Navraty z vice urovni adresaru s obnovenim pozice.
- Automaticke nacteni adresare po uspesnem loginu.
- Obnoveni vypisu po Q a novem spusteni pres RANDOMIZE USR.
- Download a navrat na vypis bez pruhu a zatuhnuti.

Prvni 16KB banka adresare se pri Q kontroluje 16bitovym souctem; pri startu se
pri neshode vyzada novy vypis. Nekontroluje dalsi banky ani aktualnost serveru.

## Nefunkcni upload — posledni konkretni pozorovani

Po navratu puvodni komunikace prvni upload souboru kolem 66 KB selhal.
Server prijal 12 288 B (sest bloku po 2 048 B). Hlaseni o prenosu zmizelo a
Sara zustala cekat pri naslednem pokusu o ABOR. Toto neni potvrzeni, ze selhal
prenos sesteho bloku; puvodni duvod vstupu do ful_abort se nezachoval.

NMI adresy plati pro BSDOS binarni sestaveni v tomto checkpointu:

- PC #9EEA: cteni UARTu ve Wi-Fi BIOSu, BC #133B, HL #8C15 (RX_buf).
- Zasobnik od SP: #011C, #0080, #77F8, #9D82, #0080, #8C15, #87C3,
  #7C9C, #01AA, #63D8, #642B, #1000.
- #9D82: puvodni cekani upl_old_check_module_answer.
- #87C3: ocekavany text OK/CR/LF/>/mezera.
- #7C9C: navrat do cipsend_request.
- #01AA = 426; #63D8: navrat ze send_abort do ful_abort.
- #642B: navrat z ftp_upl_send. Ulozena delka bloku uz na zasobniku nebyla;
  odpovida selhani odesilani (5) nebo cekani na SEND OK (8), nikoli vetvi 6.
- Stara cekaci rutina opakuje prazdny prijem bez celkoveho timeoutu.

Drive jiny pokus: prvni upload uspesny, druhy pod 16 KB selhal s chybou 48.
Drive se objevily take chyby 8, 16, 38 a opakovana 39. Ochrana proti rekurzi
chyboveho uklidu a navrat na 3,5 MHz jsou pridane; neresily pricinu uploadu.

## Domluveny dalsi krok

Vratit opravdu puvodni funkcni upload, bez dalsich experimentu a diagnostiky.
Ponechat jen nutne prizpusobeni Sare 128:

- datova banka 4, buffer #C000, velikost bufferu 16 KB;
- upload pri 7 MHz, po skonceni/chybe navrat na 3,5 MHz;
- spravny navrat obrazovky a refresh adresare po uspesnem uploadu;
- neporusit funkcni adresare, download ani historii navratu.

Puvodni referencni zdroj (pouze cteny, nezmeneny):

    D:\zx_original\1zx\projekty\wifi a veci okolo\Sarah-ftp client.ftp\12AI HGFX release_ jako_12 RELEASE, pridavam HGFX 64x24 znaku_verze oprimalozivana od AI co do delky\source\sarah_ftp_client.asm

WifiBios20_MB_EL.cod je v referenci i zde binarne shodny. Aktivni BSDOS diskove
rutiny se od reference lisily jen presunem adresy nacitani na ftp_dir_start.
send_data a send_string zustaly funkcne shodne. Momentalne ftp_upload_legacy.asm
a upload_legacy_mode prepinaji sdilene cekani/prijem na starou cestu behem
uploadu; toto reseni na stroji neproslo. Docasna diagnostika byla odstranena.

Pred kazdou dalsi upravou nejprve vysvetlit navrh uzivateli a domluvit postup.

## Sestaveni a meze overeni

- Aktualni BSDOS: SARAH12BSD.tap, surovy obraz SARAH12BSDhgfx, symboly
  directory-test.sym a listing sarah_ftp_client_bsd1.lst.
- Aktualni obsah programu byl zkopirovan do D:\zx\SARAH12BSD.bin.
  Pri dalsich domluvenych kompilacich kopirovat surovy obraz, nikoli TAP.
- BSDOS se naposledy sestavil bez chyb a varovani. Volno do #BFE0: 8 118 B.
- Posledni automaticke kontroly: 1 247. Sit, disk, kresleni a nektere BIOS/bankove
  cesty jsou simulovane; tyto testy neprokazuji funkcnost uploadu na stroji.
- ESXDOS je na pokyn uzivatele odlozeny, neni pripraven pro Saru 128.
  Jeho pritomne TAP/symboly jsou starsi mezivysledky, ne aktualni overeny build.

## Dalsi znama zavada a pozdejsi prace

Nekdy se adresar nenacte cely. Neni povazovano za vyresene.
Po stabilizaci uploadu je domluvena kontrola komunikace s Wi-Fi: AT odpovedi,
fragmentace, timeouty, +IPD, CLOSED a dokoncovani prenosu (vcetne 226 a zbytku
dat v modulu). Nyni tuto rozsahlejsi praci nezacinat.
## 1. 11. 2026: porovnani velikosti uploadu se starou Sarou

Overeno ze stareho sarah_ftp_client_bsd1.lst, dodaneho uzivatelem:
D:/zx_original/1zx/projekty/wifi a veci okolo/Sarah-ftp client.ftp/
12AI HGFX release_ jako_12 RELEASE, pridavam HGFX 64x24 znaku_verze oprimalozivana od AI co do delky/source/

Stejny rozsah jako predchozi mereni aktualni verze, bez obecnych sluzeb a textu:
- ftp_upload_file CC12 -> ftp_quit_connection CD75: 355 B (vcetne 4 B dat).
- send_data DBA3 -> count_com_len DBBB: 24 B.
- send_abort DF32 -> send_ftp_command DF36: 4 B.
- cipsend_lod E1AF -> display_progress E1EE: 63 B.
Stary upload celkem 446 B (442 B instrukce + 4 B data).
Aktualni samostatne rutiny/data 590 B: narust 144 B.
Aktualni vcetne uploadovych vlozek ve sdilenem kodu 632 B: narust 186 B.
Jde o vymezeny uploadovy kod, nikoli velikost vsech jeho sdilenych zavislosti.
Zdroj ani binarky nezmeneny; zadny novy commit/push. Dalsi prace dle uzivatele.
