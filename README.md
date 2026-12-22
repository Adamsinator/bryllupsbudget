# Mie & Adam – bryllupsplanlægning

Én side til hele planlægningen: overblik, budget, gæsteliste, bordplan, tidsplan og noter.
Ren statisk side (én `index.html`), bygget til GitHub Pages.

## Kør den

Lavet til iPad først, dernæst iPhone og Mac. Læg den på hjemmeskærmen (Del → Føj til hjemmeskærm) – så åbner den som en app uden browserlinjer.

Åbn `index.html` i en browser, eller slå GitHub Pages til på repoet (Settings → Pages → Deploy from branch → `main` / root).

Uden opsætning gemmes alt i browserens localStorage – dvs. hver telefon/computer har sit eget budget.

## Del budgettet mellem jer (anbefalet)

Sæt en lille Google Apps Script-server op, så I begge ser og retter det samme budget:

1. Opret et nyt Google Sheet (fx *Bryllupsbudget*). Det behøver ikke deles med nogen.
2. Udvidelser → Apps Script. Slet indholdet, indsæt [`apps-script/Code.gs`](apps-script/Code.gs).
3. Skift `ACCESS_CODE` øverst i scriptet til jeres egen kode.
4. Deploy → New deployment → Web app · *Execute as: Me* · *Who has access: Anyone*. Kopiér web-app-URL'en.
5. Indsæt URL'en i [`config.js`](config.js) som `API_URL` og commit.
6. Åbn siden – den viser kun en låseskærm, indtil adgangskoden er indtastet. Koden huskes på enheden, men efter **1 times inaktivitet** logges man ud og skal indtaste den igen. "Log ud" i bunden låser med det samme og sletter de lokale data.

Herefter:
- Ændringer gemmes på serveren ~1 sekund efter I retter noget, og hentes hver 30. sekund samt hver gang siden får fokus.
- Arket får fanerne **State** (rå JSON), **Poster**, **Gæster**, **Opgaver**, **Noter**, **Praktisk** (læsbare kopier) og **Historik** (budgettotaler over tid).
- Retter du i `Code.gs` senere: Deploy → Manage deployments → ✏️ → *New version* – så beholder URL'en sig.

`localStorage` fungerer stadig som cache, så siden åbner med det samme og virker offline.

**Cache-gotcha:** Pages serverer alt med 10 minutters cache. Script-tagget i `index.html` har derfor `config.js?v=N` – **bump N i samme commit**, hver gang `config.js` ændres. Kør `./build.sh` før hvert commit: det stempler `index.html` og `version.json` med samme build-tid, og siden viser selv "Ny version klar" og henter den nye side uden om cachen.

## Undersider

- **Overblik** – nedtælling, kirke → fest med adresser og rute, status på budget/gæster/bordplan/tidsplan, seneste ændringer, næste opgaver og seneste noter
- **Budget** – ramme, hvad det koster, hvad der er betalt, buffer; donut over hvad der fylder mest; poster med forventet pris, endelig pris (bruges når den er udfyldt), ✓ betalt, hvem ordner det, note; pris pr. gæst (👥) følger gæsteantallet – en post kan have et minimum antal (fx min. 60 personer), så den aldrig regnes billigere end minimummet (feltet «min. pers.» under prisen); **tre slags poster** – «Sted & mad» (lokale, mad og drikke), «Resten af festen» (foto, musik, blomster …) og «Udenom» (tøj, ringe, frisør …), gættes ud fra navnet og skiftes med et tryk på mærket. Kun «Sted & mad» ÷ gæsteantal vises som kuvertpris, så den kan sammenlignes med andre steders tilbud; filtrér på kategorierne; gæsteantallet følger automatisk gæstelisten (ja + afventer + jer to – brudeparret har også en kuvert) – kan slås fra og sættes manuelt
- **Bidrag** (nederst på Budget) – penge I får: fra hvem, beløb, note og om de er modtaget. De trækkes fra det, brylluppet koster jer, og øger bufferen; kuvertprisen er uændret, så den stadig kan sammenlignes med andre steder
- **Gæster** – navn, side, køn (gættes ud fra fornavnet, kan rettes), relation, svar (ja/afventer/nej), barn, kost/allergi; filtre (også **Børn**), søgning, "tilføj flere ad gangen"; **Med børn / Uden børn** – én knap slår børnene fra i alle tal (gæsteantal, pris pr. gæst, bordplan, kost-liste), mens I venter på at beslutte det. Ingen gæster slettes eller flyttes: børnene bliver stående på listen og i bordplanen, blot tonet ned og ikke talt med. Valget deles mellem jer som resten af planen
- **Plantegning & bordplan** – tegn festlokalet: rum (med mål i meter, 1 m = 50 px), områder (dansegulv, lounge, bar, DJ, buffet, kagebord…), døre og åbninger i væggene, langborde (pladser på begge sider, evt. bordender) og runde borde (loungeborde kan undtages fra bordplanen); træk alt rundt og træk i hjørnet for at ændre størrelse; zoom; navnene står inde på langbordene ud for hvert sæde og skråt ud fra runde borde; langborde kan lægges vandret; **fortryd/gentag** med knapper oppe i hjørnet af tegningen (og ⌘Z / ⇧⌘Z) – dækker flyt, størrelse, tilføj, slet, ryd og hvem der sidder hvor, så en fejl på iPad uden tastatur kan rulles tilbage; **fokuseret bordplan** (knap øverst) viser kun bordene, pladserne og navnene – rum, områder, døre og loungeborde er skjult, og intet kan flyttes ved et uheld (træk ruller kun); den huskes pr. enhed og printes som den ses; gem bordplanen som navngivne versioner og hent dem igen (prøv flere opstillinger); klik eller træk gæster på plads; **Med børn / Uden børn** virker også her – børn forsvinder fra «Ikke placeret», deres plads tones ned, og alle tællere, bordkort og kost-listen følger med; udskriv plantegning/bordkort (tre størrelser); kost-liste til kokken
- **Opgaver** – opgaver med deadline og ansvarlig grupperet pr. måned ("9 mdr. før")
- **Program** – selve dagen time for time; punkter før kl. 06 regnes som natten efter og ligger sidst
- **Steder** – kirke, fest og overnatning med adresse, tid, kontakt, aftaler, billede; kort- og rutelinks. Hvem der overnatter, ses med filteret *Overnatter* på gæstelisten. Billederne ligger som `odd-fellow-palae.jpg`, `frederiksborg-slot.jpg`, `frederiksborg-slotskirke.jpg` (et sted kan have to billeder). Egne billeder: tryk *Vælg…* ud for *Billede* – de formindskes og gemmes kun i jeres ark. Repoet er offentligt, så læg ikke private adresser eller billeder i det
- **Leverandører** – fotograf, DJ, blomster… med status (ikke kontaktet / i dialog / booket), kontakt, aftalt og mangler
- **Taler & indslag** – toastmasterens køreseddel, fotoliste til fotografen, sange til DJ'en
- **Gaver** – hvem gav hvad, og om takkekortet er sendt – plus ønskeseddel med link, ca. pris og hvem der har reserveret
- **Noter** – fritekstnoter med fastgørelse, forfatter og søgning
- **Hvad er nyt** – efter login vælger man "Hvem er du?"; Overblik viser de seneste ændringer med navn

Siden har 6 faner: **Overblik**, **Opgaver** (opgaver, noter), **Budget** (budget, leverandører), **Gæster** (gæsteliste, gaver og ønsker), **Bordplan** og **Dagen** (program, steder, taler/foto/musik). På telefon ligger fanerne i bunden. De gamle adresser (`#tidsplan`, `#steder` …) virker stadig.

Søg på tværs af alt med ⌘K / luppen øverst. Alt gemmes automatisk; sletning kan fortrydes; JSON-eksport/-import; tre temaer (lyst, rosa og mørkt – knappen øverst til højre skifter, og uden et valg følger siden systemet); fungerer på mobil, hvor gæster, budgetposter og taler vises som én linje, der kan foldes ud.

## Første gang I bruger den rigtigt

Kun uden server (når planen er delt, er de to knapper skjult, så ingen kommer til at slette jeres data): Tryk **Ryd eksempeldata** i bunden: fjerner de opdigtede gæster, bordplaceringer, noter og gaver og nulstiller beløb – men beholder budgetposter, rum/borde, opgaver, program, steder, leverandører, taler og fotoliste som skabelon. (**Nulstil til eksempel** lægger eksemplet tilbage.)

## Samtidige rettelser og backup

Retter I begge på samme tid, flettes rettelserne pr. element (den nyeste rettelse af et element vinder; sletninger huskes, så et slettet element ikke dukker op igen). Før hvert gem hentes den nyeste version, så den andens rettelser flettes ind i stedet for at blive overskrevet. Navne, dato og ramme flettes felt for felt. Gem sker ét ad gangen og prøver selv igen, hvis serveren er optaget. Rettelser uden forbindelse huskes på enheden – også hvis siden lukkes, eller I bliver logget ud efter en time – og sendes næste gang. Logger I selv ud med ugemte rettelser, advarer siden først.

Arket gemmer de seneste 50 versioner i fanen **Backup** (højst én hvert 5. minut). Rul tilbage: åbn Apps Script, kør `restoreBackup(rækkenummer)` – eller saml JSON-bidderne fra rækken (kolonne D, E, …) til én fil og importér den i appen. En import erstatter hele planen, men spørger først og henter en kopi af den nuværende ned. De læsbare faner (Poster, Gæster, …) genskrives højst én gang i minuttet; kør `refreshMirrors()` i editoren, hvis du vil have dem opdateret med det samme.
