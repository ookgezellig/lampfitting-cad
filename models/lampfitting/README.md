# Lampfitting: projectarchief

Nieuwe houder voor een oude lamp met metalen kap, zodat er een moderne E27-fitting in past.
Begonnen op 13 december 2026 in OpenSCAD, sinds 23 december verder uitgewerkt met Claude Code. Alle beelden en tekeningen hieronder tonen **versie 12**, tenzij er iets anders bij staat.

![De hele lamp in 3D](afbeeldingen/3d-hele-lamp.png)

> **Status op 23 december 2026 (versie 12): de hoge ring past, de houder is opnieuw ontworpen en klaar voor een tweede prototype.** Zie [Tweede prototype](#tweede-prototype-versie-12).
> Eerst leek een eenvoudiger oplossing te werken: er zat nog een klein randje oud schroefdraad op de houder, en daar
> paste de oude sluitring op. Terug op zijn plek bleek de kap toch te los te zitten. Printen is dus alsnog nodig.
>
> Versie 12 klopt in het 3D-model, maar is **nog niet geprint en niet in het echt getest**.
>
> **Verder waar je gebleven was?** Begin bij de [actielijst](#actielijst) en lees daarna [Veilig aansluiten](#veilig-aansluiten-230-v).

**Inhoud**
[**Actielijst**](#actielijst) ·
[**Veilig aansluiten**](#veilig-aansluiten-230-v) ·
[Het probleem](#het-probleem) ·
[Het eindontwerp](#het-eindontwerp) ·
[Alle maten](#alle-maten) ·
[Bouwtekeningen](#bouwtekeningen) ·
[3D-beelden](#3d-beelden) ·
[Printen en monteren](#printen-en-monteren) ·
[Prints afwerken](NABEWERKING.md) ·
[Nog te controleren](#nog-te-controleren) ·
[Verbeteringen](#verbeteringen-voor-het-printen) ·
[Schakelaar](#een-schakelaar-bovenop) ·
[Film](#film-en-animaties) ·
[Versiegeschiedenis](#versiegeschiedenis-in-het-kort) ·
[Geleerd](#wat-we-geleerd-hebben) ·
[Websites](#websites) ·
[Bestanden](#bestanden) ·
[Verdergaan](#later-verdergaan)

---

## Actielijst

In deze volgorde, want elke stap heeft de vorige nodig. Afgevinkt is al gedaan.

- [x] Ontwerp klaar in het 3D-model, met gekromde ring en drukschakelaar (versie 11, 16 december)
- [x] Houder dikker, kraag breder en bovenop weer een randje met koepeltje (versie 12, 23 december)
- [ ] **Tweede prototype van de houder printen in PLA:** [lamp-houder-qlink-boven.stl](output/met-schakelaar/lamp-houder-qlink-boven.stl), met het **schroefdraad onder**. Zie [Tweede prototype](#tweede-prototype-versie-12)
- [x] Eerste proefprint van de houder en de hoge ring op een Prusa Core One (16 december), zie [Eerste print](#eerste-print-16-december-2026)

**1. Kopen**
- [ ] E27-fitting met doorlopend draad, [Bailey 141122](https://www.elektramat.nl/bailey-lamphouder-e27-buitendraad-met-schroefring-141122/)
- [ ] Trekontlaster M10×1 met kunststof schroefje, [zwart](https://www.lamplord.nl/nl/trekontlaster-zwart.html)
- [ ] 2 boutjes M3 × 14 met moer
- [ ] Ledlamp E27, hoogstens ongeveer 85 mm lang
- [ ] Klein materiaal: adereindhulsjes en isolatiekous

**2. Drukschakelaar**
- [x] Drukschakelaar gekocht: Q-Link, zwart, kunststof. De nis is daarop aangepast (23 december)
- [ ] Print het [proefstukje](output/met-schakelaar/proefstukje-schakelaar-qlink.stl) en kijk of de schakelaar erin past
- [ ] Meet de **hoogte van het ringetje** onder het schroefdraad: er is ruimte voor 2,6 mm
- [ ] Kijk of er een keurmerk op staat, liefst **ENEC of VDE**, en of hij geschikt is voor 250 V
- [ ] Laat de keuze nakijken door iemand met verstand van elektra
- [x] Kleur van de houder gekozen: **oud gebroken wit**, zoals de crème binnenkant van de kap (23 december 2026)

**3. Nameten** (zie [Nog te controleren](#nog-te-controleren))
- [ ] Bolle kant van de fitting: **hoogstens 33,7 mm**
- [ ] Dikte van het snoer: het model rekent met 4 mm
- [ ] Kromming van de kap: print de [kartonnen mal](tekeningen/11-mal-kap-ware-grootte.pdf) op 100%, knip hem uit en pas hem in de kap
- [ ] Afwijkende maten aanpassen in [lamp-compleet.scad](lamp-compleet.scad) en nieuwe printbestanden maken

**4. Printservice zoeken**
- [ ] Vraag naar **nylon PA12, geprint met SLS of MJF**
- [ ] Vraag na: hoe hittebestendig en vlamvertragend is het, hoe nauwkeurig wordt het, en wat kost het
- [ ] Laat **eerst alleen de proefstukjes** printen: [lamp-proefset.stl](output/lamp-proefset.stl)
- [ ] Pas ze: kraagje in het gat van de kap, ringetje op de fitting, bolle kant van de fitting in het kraagje

**5. De echte onderdelen printen**
- [ ] Houder: [zonder schakelaar](output/lamp-houder.stl) **of** [met gat voor de gekochte Q-Link-schakelaar](output/met-schakelaar/lamp-houder-qlink-boven.stl). Print die pas als het tweede prototype past
  - Eindprint in **oud gebroken wit** (crème, niet spierwit; in het model `#e0d5b8`), met dezelfde materiaaleis als de hoge ring hieronder: hittebestendig en vlamvertragend (**UL94 V-0**), massief. Geen PLA of gewoon PETG
- [ ] [Hoge ring](output/lamp-hogering.stl). De vorm is **definitief**: het PLA-prototype is op 23 december 2026 nagemeten en past (30 hoog, Ø 58 en Ø 49,8, schroefdraad en kromming goed)
  - PLA is alleen voor het prototype. De eindprint wordt **crème of gebroken wit**, in een materiaal dat **op bakeliet lijkt** (hard, stijf, lichte glans)
  - Eis: hittebestendig (vervormt pas boven 100 °C, hoe hoger hoe beter) en vlamvertragend (**UL94 V-0**). Zoek bijvoorbeeld bij vlamvertragend PC of PC-ABS, of vraag het de printservice
  - Pas het schroefdraad opnieuw: een ander materiaal krimpt anders dan PLA
- [ ] [Trekontlasting](output/lamp-trekontlasting.stl)
- [ ] Glad maken en afwerken volgens [NABEWERKING.md](NABEWERKING.md). Oefen eerst op het PLA-prototype

**6. Monteren en controleren**
- [ ] Eerst droog passen, zonder snoer
- [ ] [In elkaar zetten](#printen-en-monteren) en aansluiten volgens [Veilig aansluiten](#veilig-aansluiten-230-v)
- [ ] Laten nakijken **voordat** de stekker erin gaat

---

## Veilig aansluiten (230 V)

> **Werk nooit aan de lamp met de stekker in het stopcontact.** Alleen uitzetten is niet genoeg: een stekker kan andersom in het
> stopcontact zitten, en dan staat er ook met de schakelaar uit nog spanning op de fitting. Dat geldt ook bij het wisselen van de lamp.
>
> Dit is een geheugensteun en geen keuring. Laat het eindresultaat nakijken door een elektricien.

**Het uitgangspunt: twee lagen isolatie**

Het stopcontact voor deze lamp heeft **geen randaarde**. Een aardedraad in de lamp heeft dan geen zin, want hij is nergens op aangesloten.
De lamp moet daarom veilig zijn door **dubbele isolatie** (klasse II, het teken met twee vierkantjes in elkaar).

Dat is hier extra belangrijk: de kap, de veerklem en de arm zijn van metaal, en je pakt ze vast. Komt er door een fout spanning op dat
metaal, dan is er geen aarde die dat opvangt. Overal moet er dus meer dan alleen de isolatie van de ader zelf tussen de stroom en het
metaal zitten.

| Plek | Wat er moet gebeuren |
|---|---|
| Snoer door de arm en de kogel | De **buitenmantel** blijft hier heel. Geen losse aders door het metaal. Controleer of er geen scherpe randen zijn |
| Snoer bij het draadgat | De geprinte trekontlasting klemt op de **buitenmantel**, niet op losse aders |
| Fitting | Een gekochte fitting met CE-markering. Die isoleert de stroom; de geprinte delen doen dat **niet** |
| Gekochte trekontlaster | Schroefje op de buitenmantel, of met een schakelaar op de isolatiekous. Nooit op een losse ader |
| Schakelaar | De gekochte **kunststof drukschakelaar** van Q-Link: aan de buitenkant zit geen metaal. Controleer of er 250 V en een keurmerk op staat. In de **bruine** draad, niet in de blauwe |
| Schroefklemmen van de drukknop | Adereindhulsje om elke draad, goed vast, geen losse koperdraadjes. Houd ze vrij van de wand van de houder |

**Welke draad waar**

| Draad | Gaat naar | Raakt in de lamp |
|---|---|---|
| **Bruin** (L) | klem L, eventueel via de schakelaar | het contactpunt in het midden |
| **Blauw** (N) | rechtstreeks naar klem N | het metalen schroefdraad aan de zijkant |
| **Geel/groen** (aarde) | komt niet in deze lamp, want het stopcontact heeft geen randaarde. Zit hij toch in het snoer, sluit hem dan niet aan en isoleer het uiteinde | – |

Heeft het oude snoer andere kleuren, of is de isolatie hard, gebarsten of rafelig? Vervang het dan.

**Nog veiliger: laagspanning.** Met een gekeurde 12 V-adapter bij het stopcontact en een 12 V-ledlamp met E27-voet komt er helemaal geen
230 V in de lamp. Dan vervalt het gevaar van spanning op het metaal. De adapter, lamp en schakelaar moeten wel bij elkaar passen, en
zet er "12 V" op: een gewone lamp brandt er niet op, en een 12 V-lamp mag niet in een gewone fitting.

**Is het met de kunststof drukknop veiliger geworden?**

Ja, vooral tegen een **schok**. Dat is iets anders dan kortsluiting:

| | Metalen tuimelschakelaar (versie 10) | Kunststof drukknop (versie 11 en 12) |
|---|---|---|
| **Schok**: je raakt iets aan waar spanning op staat | Hendel en moer van metaal, zonder aarde die een fout opvangt | Knop, moer en hals van kunststof: **duidelijk beter** |
| **Kortsluiting**: bruin en blauw raken elkaar | Extra lasverbinding in de houder | Geen lasverbinding meer, dus een zwakke plek minder: **iets beter** |

Wat hetzelfde blijft:
- In de houder zitten nog steeds losse aders en metalen klemschroefjes. Netjes aansluiten blijft het belangrijkst.
- De knop onderbreekt maar één draad. Ook met de lamp uit kan er spanning op de fitting staan, dus altijd eerst de **stekker eruit**.
- De kap, veerklem en arm blijven van metaal en zonder aarde.
- Bij een echte kortsluiting grijpt de zekering in, niet de schakelaar.

**Vragen voor de elektricien**
- [ ] Er is geen randaarde. Is de isolatie tussen de stroom en het metaal van kap, klem en arm **overal dubbel genoeg**?
- [ ] Zit deze groep achter een **aardlekschakelaar** van 30 mA?
- [ ] Is de gekozen schakelaar geschikt voor deze plek?
- [ ] Is het gekozen printmateriaal geschikt bij deze warmte?

**Controleren, met de stekker eruit**
- [ ] Trek stevig aan het snoer: er mag niets schuiven in de fitting
- [ ] Draai en kantel de lamp helemaal: het snoer mag nergens klem zitten of schuren
- [ ] Nergens is blank koper te zien, en er steken geen losse draadjes uit de klemmen
- [ ] Meet met een multimeter: **geen verbinding** tussen een van de pennen van de stekker en het metaal van kap, klem, arm of schakelaar. Doe dat met de schakelaar aan én uit
- [ ] Laat het resultaat nakijken

**Bij het eerste gebruik**
- Gebruik alleen een **ledlamp**. Een gloeilamp of halogeenlamp wordt te warm voor geprinte delen.
- Gebruik een stopcontact achter een **aardlekschakelaar** van 30 mA. Die werkt ook zonder randaarde, maar grijpt dan pas in als er stroom weglekt, bijvoorbeeld door iemand die het metaal aanraakt. Het is dus een vangnet en geen vervanging voor goede isolatie.
- Blijf er het eerste uur bij en voel daarna, met de stekker eruit, of de houder niet heet is geworden.
- Ruik je iets, flikkert de lamp of wordt de houder zacht: stekker eruit en niet meer gebruiken.

---

## Het probleem

De bakelieten houder boven op de lamp was afgebroken bij het schroefdraad. Daardoor hielden de houder, de
lampenkap en de sluitring elkaar niet meer vast. Het draad van de oude houder bleek bovendien af te wijken van dat
van moderne E27-fittingen, dus een ring of fitting uit de winkel paste er niet op.

| Oude houder | Breukrand | Oude ring en houder |
|---|---|---|
| ![Oude houder](afbeeldingen/foto-oude-houder.jpg) | ![Breukrand](afbeeldingen/foto-breukrand.jpg) | ![Ring en houder](afbeeldingen/foto-ring-en-houder.jpg) |

| Houder op de kap | Veerklem om de houder | Moderne witte fitting naast de oude houder |
|---|---|---|
| ![Kap met houder](afbeeldingen/foto-kap-met-houder.jpg) | ![Veerklem](afbeeldingen/foto-veerklem-op-houder.jpg) | ![Wit en oud](afbeeldingen/foto-wit-en-oud.jpg) |

**De onderdelen van de lamp**

| Onderdeel | Wat het doet |
|---|---|
| Houder ("topstuk") | Bakeliet, met bolle koepel, twee groeven en kabelgat. Het draad steekt door het gat in de kap. |
| Sluitring | Zat binnen in de kap en klemde die tegen de kraag van de houder. |
| Lampenkap | Metaal, zwart van buiten en crème van binnen, met een gat van 42,5 mm bovenin. |
| Veerklem | Twee strips die in de groeven van de houder vallen. Tussen de twee kommetjes zit de kogel van de armatuur; twee schroefjes met kleine vleugelmoeren klemmen dat vast. Zo hangt de lamp. |
| Kogel en arm | Hol: het snoer loopt door de arm en de kogel, en dan recht het kabelgat van de houder in. |
| E27-fitting | Het elektrische deel, waar de lamp in draait. Hij bestaat uit een kapje en een huls die in elkaar schroeven, met een aansluitblokje ertussen. |
| Aansluitblokje | Hier komen de blauwe (N) en bruine (L) draad in. Een strip raakt het contactpunt van de lamp, een lipje de metalen zijkant. |

---

## Het eindontwerp

Drie delen om te printen, plus een kant-en-klare fitting. De **hoge ring** klemt de kap vast én houdt de fitting vast.

![Doorsnede met legenda](afbeeldingen/3d-doorsnede.png)

Van dichtbij: de twee trekontlastingen, het schroefdraad en de contacten van de lamp.

![Doorsnede van dichtbij](afbeeldingen/3d-doorsnede-dichtbij.png)

### Hoe de stroom loopt

![Fitting van binnen](afbeeldingen/3d-fitting-van-binnen.png)

1. Het snoer gaat door de trekontlaster de fitting in en splitst in een **blauwe** en een **bruine** draad.
2. Elke draad zit met een schroefje vast in een klem van het aansluitblokje: blauw in **N**, bruin in **L**.
3. Van L loopt een strip naar het **contactpunt** onder aan de lamp. Van N gaat een lipje langs de zijkant, tegen het **metalen schroefdraad** van de lamp.
4. Het kapje en de huls van de fitting schroeven in elkaar en houden het blokje vast.

| Kant van de draden (links) en kant van de lamp (rechts) |
|---|
| ![Aansluitblokje](afbeeldingen/3d-aansluitblokje.png) |

Het blokje is in het echt zwart; het is hier turquoise om het goed te kunnen onderscheiden. De opbouw is getekend naar het
[aansluitblokje van Kynda Light](https://www.kyndalight.com/products/binnenwerk-aansluitblokje-2polig-wlb0150), met geschatte maten.
Kijk in de gekochte fitting zelf welke klem naar het middelste contact gaat: daar hoort de bruine draad (L).

| Onderdeel | Herkomst | Bestand |
|---|---|---|
| Houder | printen | [lamp-houder.stl](output/lamp-houder.stl), of [met gat voor de schakelaar](output/met-schakelaar/lamp-houder-qlink-boven.stl) |
| Zwarte drukschakelaar Q-Link 54.210.54 (mag ook weg) | gekocht | zie [Een schakelaar bovenop](#een-schakelaar-bovenop) |
| Hoge ring | printen | [lamp-hogering.stl](output/lamp-hogering.stl) |
| Trekontlasting, 2 helften | printen | [lamp-trekontlasting.stl](output/lamp-trekontlasting.stl) |
| 2 boutjes M3 × 14 met moer (kop max. Ø 6 × 3 mm) | kopen | – |
| Trekontlaster M10×1 met kunststof schroefje, zwart | kopen | [lamplord.nl](https://www.lamplord.nl/nl/trekontlaster-zwart.html) |
| E27-fitting met **doorlopend** draad, Bailey 141122 | kopen | [elektramat.nl](https://www.elektramat.nl/bailey-lamphouder-e27-buitendraad-met-schroefring-141122/) |
| Lampenkap, veerklem | bestaand | – |
| Proefstukjes | eerst printen | [lamp-proefset.stl](output/lamp-proefset.stl) |

---

## Alle maten

Alle maten in millimeters. **Let op de bron**: niet elke maat is even zeker.

| Code | Bron | Nauwkeurigheid |
|---|---|---|
| **S** | Zelf gemeten met schuifmaat | ca. 0,1 mm |
| **F** | Berekend uit foto's met ruitjespapier, gecorrigeerd voor perspectief | ca. 0,5 mm |
| **T** | Maattekening van een E27-fitting | volgens tekening |
| **O** | Ontwerpkeuze | exact in het model |
| **?** | Schatting of onbekende bron | nameten |

### De belangrijkste maten in één oogopslag

| Maat | Waarde | Bron |
|---|---|---|
| Gat in de lampenkap | **Ø 42,5** | S |
| Dikte van het metaal bij dat gat | **2** | S |
| Draad oude houder, buitenmaat | **Ø 39,8** | S |
| Draad oude houder, spoed (4 windingen = 8,4) | **2,1** | S |
| Draad modern E27, buitenmaat | **Ø 39,6** (+0,3 / −0) | T |
| Draad modern E27, kern | **Ø 37,9** (± 0,2) | T |
| Draad modern E27, spoed | **2,5** | T |
| Oude sluitring, kleinste binnenmaat op het draad | **Ø 39,0** | S |
| Binnendiameter oude houder | **Ø 35,2** | S |
| Breedte van de twee groeven | **6** | S |
| Afstand tussen de groeven | **19** | S |
| Strips van de veerklem, breedte | **5** | S |
| Strips van buitenkant tot buitenkant | **29,8** | S |

### Oude houder

Hoogtes zijn gemeten vanaf de voet van de koepel (= 0).

| Maat | Waarde | Bron |
|---|---|---|
| Koepel: hoogte / diameter aan de voet | 9,0 / Ø 34,8 | F |
| Band naast de koepel | Ø 40,3, van 0 tot 5,65 | F |
| Groef 1 | **Ø 40,0** (eerst van foto geschat op 38,8), van 5,65 tot 11,65 | S |
| Middenstuk | **Ø 42,0** (eerst van foto geschat op 40,8), van 11,65 tot 30,6 | S |
| Groef 2 | **Ø 40,0** (eerst van foto geschat op 39,4), van 30,6 tot 36,6 | S |
| Hals | Ø 41,3, van 36,6 tot 41,5 | F |
| Kraag (bol uitlopend, vlakke bovenkant) | Ø 46,0, van 41,5 tot 46,2 | F |
| Schroefdraad | Ø 39,8, spoed 2,1, rechts, 1 gang | S (richting F) |
| Diepte van het draad / kern | ± 0,8 / ± Ø 38,2 | F |
| Binnendiameter | Ø 35,2 | S |
| Diepte tot de bodem, vanaf de breukrand | 62,8 | S |
| Hoogte breukrand boven de kraag | ± 10, hoogste punt ± 15 | F |
| Bodem | massief en bol | S (gezien) |
| Rond kabelgat | Ø 10, midden op 21,4 | F |
| Langwerpig gat (niet in het nieuwe model) | ± 17,5 × 8, van ± 9 tot ± 26,5, tegenover het ronde gat | F |

### Oude sluitring

| Maat | Waarde | Bron |
|---|---|---|
| Grootste buitendiameter | Ø 54 | F |
| Totale hoogte | 16,5 | F |
| Rechte buitenrand: hoogte / breedte | 3,5 / 2,0 | F |
| Geribbelde kraag: diameter in de dalen / hoogte | Ø 44 / 9,5 | F |
| Ribbels | 16, steken ± 0,85 uit | F |
| Gaatjes | 6 × Ø 3,5 op een cirkel van ± Ø 47 | F |
| Kleinste binnendiameter op het draad | Ø 39,0 | S |

### Lampenkap

| Maat | Waarde | Bron |
|---|---|---|
| Gat bovenin | Ø 42,5 | S |
| Metaaldikte bij het gat | 2 | S |
| Buitenkant van de hals / het opstaande randje | Ø 44 | ? (uit `lampenkap-notities.md`) |
| Totale hoogte | ± 120 | opgegeven, ongeveer |
| Opening onderaan | ± Ø 135 | F, grof |
| Gat bovenin, ter controle | binnenkant 42 à 42,5; buitenkant van de rand ± 43,8 | F (liniaal en schuifmaat) |
| Schouder: zakt ten opzichte van het gat | 0,45 bij Ø 50, 1,25 bij Ø 58, 2,5 bij Ø 66, 6,3 bij Ø 80 (± 0,2 bij de ring) | F, uit twee foto's berekend |

**De kromming, uit de foto van 15 december.** De liniaal op de foto geeft de schaal. De groene lijn is de nieuwe vorm in het model,
met correctie voor het perspectief. De rode is de vorm die er eerst in zat. Die kwam van een foto van 13 december die schuin was
genomen, waardoor de kap ronder leek. Met de correctie geven beide foto's dezelfde vorm.

![Kromming van de kap](afbeeldingen/foto-kromming-kap.jpg)

> [lampenkap-notities.md](lampenkap-notities.md) noemt andere schattingen: opening 17–19 cm en lengte 15–17 cm, met
> "nameten" erbij. Hoogte en opening zijn dus **onzeker**. Voor de passing van de houder maken ze niet uit, wel voor de
> maximale lengte van de lamp.

### Veerklem

| Maat | Waarde | Bron |
|---|---|---|
| Breedte van elke strip | 5 | S |
| Strips van buitenkant tot buitenkant | 29,8 (model: 29,95) | S |
| Breedte van het deel met het kommetje | 34 | S |
| Hoogte van dat deel | 22 | F |
| Dikte van het metaal | ± 1 | F |
| Schroefgaatjes | 2 × ± Ø 4,5, hart op hart ± 24 | F |
| Moeren | 2 kleine vleugelmoeren (in het model geschat op ± 18 breed) | opgegeven, maat ? |
| Kommetje | ± Ø 16,5, ± 3 tot 4,5 diep (in het model 3) | F |
| Kogel van de armatuur | Ø 17 | S |
| Gat door kogel en arm, voor het snoer | ± Ø 6 | ? |
| Stand op de houder | kogel recht voor het kabelgat | opgegeven |
| Midden van het kommetje tot de as van de houder | ± 35 | F |
| Ruimte tussen houder en kogel | ± 5,3 | F, hangt af van de kogel |

### Schaararm aan de muur
De lamp hangt aan een uittrekbare arm aan de muur. De arm bestaat al en wordt niet geprint; hij staat in het model voor het beeld.
Kies het voorbeeld **Lamp aan de schaararm** of zet `toon_arm` aan.

![De lamp aan de schaararm](afbeeldingen/3d-schaararm.png)

**De arm kan op vier plekken bewegen**

| Beweging | Waar | Instelling | In het model |
|---|---|---|---|
| In en uit | de schaar zelf | `arm_open` | 0 tot 100% |
| Omhoog en omlaag | klemhendel aan de muur | `arm_kantel` | −15° tot 45° |
| Links en rechts | pen in de muurbeugel, waar het snoer eruit komt | `arm_zwenk` | −60° tot 60° |
| Lamp kantelen en draaien | kogel bij de lamp | `lamp_kantel`, `lamp_draai` | ±35° en ±90° |

Hoe ver de echte arm kan, is nog niet nagemeten. Wil je hem zien bewegen, kies dan `onderdeel` = *Lamp aan de arm in beweging*, zet
*View > Animate* aan en vul bij FPS 20 en bij Steps 240 in. Zie ook de [animatie](#film-en-animaties).

| Wat | Maat | Bron |
|---|---|---|
| Hoogte van een ruit, uitgetrokken | 140 | opgemeten |
| Afstand tussen twee scharnierpunten bovenaan | 115 (met de liniaal erbovenop ± 110) | opgemeten |
| Scharnierpunt, van schroefeind tot schroefeind | 20 | opgemeten |
| Scharnierpunt waar het snoer doorheen loopt | 21 | opgemeten |
| Kogel bij de lamp | 17 | opgemeten |
| Breedte van de hele arm van bovenaf, zonder schroefkoppen | ± 14 | teruggerekend uit twee foto's; **nog nameten**, zie hieronder |
| Aantal ruiten (4), hoogte van de strips (14 tot 16), bocht van de voorarm, muurbeugel en hendel | geschat | foto's |

**7 of 14 mm?** Met de liniaal is van bovenaf 7 mm gemeten. De foto's laten wat anders zien: met de hoogte van 140 en de afstand van 115 mm als maatstaf
komt de arm op twee foto's uit op ongeveer 14 mm. Dat past ook bij de schroeven van 20 mm. Het model gebruikt daarom 14 (`arm_breed`). Meet het nog eens na met de schuifmaat.

**Zo zit de arm in elkaar:** elke lat bestaat uit twee platen. De ene lat zit in de andere, en het snoer loopt ertussen en buigt bij de scharnieren naar buiten.

Foto's van de echte arm: [hele arm](../../fotos-lampfitting/1000074887.jpg), [van onderaf](../../fotos-lampfitting/1000074886.jpg), [voorarm en kogel](../../fotos-lampfitting/1000074889.jpg), [ruiten](../../fotos-lampfitting/1000074890.jpg) en [muurbeugel](../../fotos-lampfitting/1000074888.jpg).

### E27-fittingen

| Maat | Tekening | Witte fitting (in bezit) | Bailey 141122 |
|---|---|---|---|
| Draad, buitenmaat | Ø 39,6 (+0,3 / −0) | ± 38,6 tot 39,6 (F) | niet gemeten |
| Kern van het draad | Ø 37,9 ± 0,2 | – | – |
| Spoed | 2,5 | 2,5 (F) | ± 2,5 (productfoto) |
| Totale lengte | 54 ± 1 | – | ± 53,5 (productfoto) |
| Lengte van de huls | 35 | – | ± 37,5 (productfoto) |
| Bolle kabelkant | ± Ø 35,9 | ± Ø 33 tot 34,5 (F) | ± Ø 33 (productfoto) |
| Gladde rand naast het draad | – | **ja**, even dik als het draad | **nee**, draad loopt door |
| Bijbehorende schroefring | Ø 58,5, 11,6 hoog, voet 3,0 | – | – |

De Bailey heeft bovenin een standaard gat met draad M10×1 (volgens elektramat.nl). Daar draait de trekontlaster in.

### Trekontlaster en lampvoet

| Maat | Waarde | Bron |
|---|---|---|
| Trekontlaster: buitenmaat / hele lengte | Ø 13 / 21 | opgave lamplord.nl |
| Trekontlaster: schroefdraad | M10×1, ± 8 lang | draad lamplord.nl, lengte F |
| Grootste snoer door de trekontlaster | Ø 8 | opgave lamplord.nl |
| Kunststof schroefje | Ø 7, ± 10 lang | Ø lamplord.nl, lengte F |
| Lampvoet E27: diameter en hoogte | 27 en 27 (± 0,5) | tekening ledkia.com |
| Lampvoet E27: spoed | 3,63 (7 windingen per inch) | standaard |

E14, ter vergelijking: draad 28 × 2, lengte ± 53, schroefring ± Ø 35 (leveranciersgegevens en productfoto).

### Nieuwe onderdelen

| Onderdeel | Maten (O) |
|---|---|
| **Houder** | Buitenkant en groeven als de oude: beide groeven Ø 40, middenstuk Ø 42, kraag Ø 49,2 (bewust breder). In het printbestand is dat 0,4 dikker getekend. Draad Ø 39,4 × 2,5, 16 hoog, diepte 0,85. Centreerrandje Ø 41,5 × 1,2. Boring Ø 34,2 (de oude was 35,2), 68,8 diep, bolle bodem van 2,4. Totaal 71,2 hoog, met de Q-Link-schakelaar 70,2: bovenop een randje met een koepeltje van 8 hoog en een plat rondje van Ø 16,8 voor de moer. Eén kabelgat Ø 10, dat naar buiten toe als een trechter uitloopt tot Ø 16. |
| **Hoge ring** | Ø 50 buiten, recht en glad, 30 hoog. Aan de kant van de kap een voet van Ø 58, waarvan de bovenkant de kromming van de kap volgt. De buitenrand van de voet is 2,5 dik en loopt onder 45° terug. Doorlopend binnendraad: kleinste gat Ø 38,4, grootste Ø 40,1, spoed 2,5. Speling 0,5 ten opzichte van Ø 39,6. |
| **Trekontlasting** | 2 helften van 23 × 14,7 × 8, voor een snoer van Ø 4. 2 × M3 × 14, hart op hart 15,6. |

Kleinste wanddiktes van de houder: 1,75 achter het draad (was 1,25) en 3,1 in beide groeven (was 2,3). Tussen de hoeken van de nis en het koepeltje 2,0.

Voor de witte fitting met gladde rand is de boring Ø 35,2 gebleven, want die fitting is dikker. Daarvoor is er een eigen
[lamp-houder.stl](output/fitting-met-rand/lamp-houder.stl) in `fitting-met-rand`.

---

## Bouwtekeningen

De doorsneden komen rechtstreeks uit het 3D-model. Elke tekening is er ook als SVG, om scherp te vergroten of af te drukken.

### 1. Houder
Met koepeltje en plek voor de Q-Link-schakelaar. De schakelaar erin staat in [tekening 9](#een-schakelaar-bovenop).
[SVG](tekeningen/1-houder.svg)

![Tekening houder](tekeningen/1-houder.png)

### 2. Hoge ring
[SVG](tekeningen/2-hoge-ring.svg)

![Tekening hoge ring](tekeningen/2-hoge-ring.png)

Zo sluit hij aan op de kap, oud naast nieuw ([SVG](tekeningen/10-ring-tegen-de-kap.svg)):

![Ring tegen de kap](tekeningen/10-ring-tegen-de-kap.png)

**Vergeleken met de ringen die je vond**

| | [Thingiverse 3140522](https://www.thingiverse.com/thing:3140522) | [Cults3D Schraubring E27](https://cults3d.com/en/3d-model/home/schraubring-e27) | Onze ring |
|---|---|---|---|
| Hoogte | laag | lager dan de onze | **30**, nodig voor houder én fitting |
| Kant tegen de kap | brede, vlakke flens | smalle, vlakke rand | brede voet, **gekromd** |
| Schroefdraad | overal | alleen in de onderste helft (te zien op de foto) | overal, dezelfde spoed van 2,5 als de houder |
| Grip | blokjes | groeven | glad |

Van beide is alleen de foto bekeken; de bestanden zelf zijn niet nagemeten. Van de eerste is het idee van de **brede flens**
overgenomen. Het bestand zelf is niet gebruikt, want voor het aanpassen van de hoogte en het draad is ons eigen model handiger.
Die ring is van ProtoX3D, met licentie CC BY.

### 3. Trekontlasting
[SVG](tekeningen/3-trekontlasting.svg)

![Tekening trekontlasting](tekeningen/3-trekontlasting.png)

### 4. Samenstelling
[SVG](tekeningen/4-samenstelling.svg)

![Tekening samenstelling](tekeningen/4-samenstelling.png)

### 5. Veerklem (bestaand)
[SVG](tekeningen/5-veerklem.svg)

![Tekening veerklem](tekeningen/5-veerklem.png)

### 6. Oud en modern schroefdraad
[SVG](tekeningen/6-schroefdraad.svg)

![Vergelijking schroefdraad](tekeningen/6-schroefdraad.png)

### 7. Gekochte trekontlaster en lampvoet
[SVG](tekeningen/7-trekontlaster-en-lampvoet.svg)

![Trekontlaster en lampvoet](tekeningen/7-trekontlaster-en-lampvoet.png)

### 8. Fitting van binnen
[SVG](tekeningen/8-fitting-van-binnen.svg)

![Fitting van binnen](tekeningen/8-fitting-van-binnen.png)

---

## 3D-beelden

| Onderdelen uit elkaar | De printdelen |
|---|---|
| ![Onderdelen los](afbeeldingen/3d-onderdelen-los.png) | ![Printdelen](afbeeldingen/3d-printdelen.png) |

| Trekontlasting (printen) | Trekontlaster in de fitting (kopen) |
|---|---|
| ![Trekontlasting](afbeeldingen/3d-trekontlasting.png) | ![Trekontlaster](afbeeldingen/3d-trekontlaster.png) |

| Trechtervormig draadgat | Veerklem met kogel |
|---|---|
| ![Draadgat](afbeeldingen/3d-draadgat.png) | ![Veerklem](afbeeldingen/3d-veerklem.png) |

| Hoge ring, met de gekromde voet boven | Maten van de hoge ring |
|---|---|
| ![Hoge ring](afbeeldingen/3d-hoge-ring.png) | ![Maten hoge ring](afbeeldingen/3d-maten-hoge-ring.png) |

### De namen van alle onderdelen

![Namen van de onderdelen](afbeeldingen/3d-namen.png)

### Maten aflezen op het raster

Met `raster` aan staat er ruitjespapier van 10 × 10 mm achter het model, met getallen in **millimeters**. Het raster is
alleen een hulpmiddel op het scherm (F5) en komt nooit in een printbestand.

| Hele lamp, 0 = bovenkant en hartlijn | Eén printdeel, met de buitenmaten erbij |
|---|---|
| ![Raster lamp](afbeeldingen/3d-raster-lamp.png) | ![Raster houder](afbeeldingen/3d-raster-houder.png) |

### Welke maat zit waar?

Voorbeeld van de labels in het model, hier de groep *Maten - houder*. De namen zijn dezelfde als in de Customizer.

![Maten van de houder](afbeeldingen/3d-maten-houder.png)

---

## Printen en monteren

**Materiaal:** voor de houder en de hoge ring een hittebestendig en vlamvertragend materiaal (UL94 V-0), bijvoorbeeld vlamvertragend PC of PC-ABS. **Geen PLA**, dat wordt zacht door warmte; dat is alleen voor een prototype.

**Glad en netjes afwerken:** zie [NABEWERKING.md](NABEWERKING.md). Kort: geen aceton, wel nat schuren, en het schroefdraad met rust laten.

| Bestand | Let op |
|---|---|
| `lamp-proefset.stl` | Als eerste. Het kraagje hoort in het gat van de kap te vallen, het ringetje op de fitting te draaien. De bolle kant van de fitting hoort in het kraagje te passen. |
| `lamp-houder.stl` | **Schroefdraad onder**, zoals het bestand al staat. Ondersteuning onder de kraag. Massief (100%, minstens 4 wandlijnen): de hele lamp hangt eraan. |
| `lamp-hogering.stl` | Geen ondersteuning. De gekromde voet ligt boven; die komt straks tegen de kap. |
| `lamp-trekontlasting.stl` | Geen ondersteuning. Bevat beide helften. |

**In elkaar zetten**
1. Steek het draad van de houder van buiten door het gat in de kap.
2. Steek het snoer dat uit de kogel komt door het ronde gat van de houder en door de kap naar buiten.
3. Schroef de geprinte trekontlasting om de **buitenmantel** en schuif de gekochte trekontlaster over het snoer. Sluit de blauwe draad aan op N en de bruine op L, schroef kapje en huls in elkaar, draai de trekontlaster in de fitting en zet het schroefje vast op de buitenmantel.
4. Draai de hoge ring ver op de fitting, met de **brede, gekromde voet naar de kap**.
5. Zet de fitting tegen de houder, houd hem stil en draai **alleen de ring** naar de houder toe, tot de kap klemt. Zo verdraait de kabel niet.
6. Draai de schroefring van de fitting er als borging tegenaan.
7. Leg de veerklem in de groeven, met de kogel recht voor het kabelgat en tussen de kommetjes, en draai de vleugelmoeren niet harder aan dan nodig. Laat tussen kogel en houder een beetje speling in het snoer, en controleer of het niet klem zit als je de lamp kantelt.

**Veiligheid:** volg bij het aansluiten het hoofdstuk [Veilig aansluiten](#veilig-aansluiten-230-v). In het model past een ledlamp tot ongeveer 85 mm lang binnen de kap.

### Eerste print (16 december 2026)

De houder (links) en de hoge ring (rechts) op het printbed van een Prusa Core One.

| Foto | Film |
|---|---|
| ![Eerste print van houder en hoge ring](afbeeldingen/foto-eerste-print-houder-en-ring.jpg) | ![Printen van houder en hoge ring](film/print-houder-en-ring.gif) |

Originelen: [foto](../../fotos-lampfitting/20261216_144937.jpg) en [film](../../fotos-lampfitting/20261216_144951.mp4) (mp4, 9 seconden).

**Uitkomst:** de hoge ring en het schroefdraad passen goed. De houder was te smal voor de veerklem, en de bovenkant werd ruw doordat die op het printbed lag.

| Plek op de houder | Oud bakeliet | Eerste print | Getekend in versie 11 | Getekend in versie 12 |
|---|---|---|---|---|
| Bovenste groef | 40,0 | ± 38,5 | 38,8 | 40,4 |
| Middenstuk, bij het gat | 42,0 | 40,0 | 40,8 | 42,4 |
| Onderste groef | 40,0 | – | 39,4 | 40,4 |
| Kraag | – | – | 46,0 | 49,6 |

### Tweede prototype (versie 12)

![Houder versie 12, van buiten en doorgesneden](afbeeldingen/3d-houder-versie-12.png)

Print [lamp-houder-qlink-boven.stl](output/met-schakelaar/lamp-houder-qlink-boven.stl) in PLA. De ring hoeft niet opnieuw.

1. **Draai het onderdeel niet om.** Het schroefdraad hoort op het printbed te staan, het koepeltje wijst omhoog.
2. Ondersteuning **alleen vanaf het printbed**: die komt dan onder de kraag, op de kant die straks tegen de kap ligt. Binnenin is geen ondersteuning nodig.
3. Een rand (*brim*) van ongeveer 5 mm, want de houder staat op een smalle ring.
4. Laagdikte 0,1 mm in de bovenste 10 mm (*variabele laaghoogte*), voor een gladde ronding.

**Plek voor de schakelaar**

![Uitsparing voor de schakelaar, van binnenuit gezien](afbeeldingen/3d-schakelaarnis-versie-12.png)

De Q-Link is op 23 december 2026 nagemeten: blokje 21 × 12,5 × 8,4 en een ring van Ø 11. De nis is bewust ruimer: 23 × 13,4, met Ø 12 voor de ring.
Alleen de bovenste 2,5 mm van het blokje zit in de nis. Daaronder zitten aan alle vier de kanten inkepingen, zodat er plek is voor de draden.
Sluit de draden aan **voordat** je de schakelaar in de houder zet. Nog te meten: de hoogte van de ring (hoogstens 2,6).

**Krimp.** Het printbestand is aan de buitenkant 0,4 mm dikker getekend (`print_toeslag`), omdat de eerste print te dun uitkwam. Het schroefdraad is niet aangepast.
Bij een ander materiaal: print eerst een proefstukje, meet het na en vul het verschil als percentage in bij de krimpinstelling van het filament in PrusaSlicer. Dan verandert het schroefdraad mee.
Richtgetallen lopen uiteen: PLA 0,3 tot 0,5%, PC-ABS 0,5 tot 0,7%, PC ongeveer 0,7%. Bij een printservice: zet `print_toeslag` op 0.

---

## Nog te controleren

Meet dit na voordat je iets laat printen.

| Wat | In het model | Grens |
|---|---|---|
| Bolle kant van de Bailey-fitting | ± 33 | **hoogstens 33,7**. Is hij dikker, maak dan `boring_dik` groter vóór je print |
| Draad van de Bailey-fitting | Ø 39,6 × 2,5 | proefringetje moet soepel draaien |
| Dikte van het snoer | 4 | moet door de kogel passen. Met twee trekontlastingen is de bocht krap (straal ± 6): het snoer moet soepel zijn. Meet na en pas `kabel_d` aan vóór je de trekontlasting print |
| Gat door de kogel | ± Ø 6 | alleen voor de tekening; heeft geen invloed op de printdelen |
| Schouder van de kap, aan de binnenkant | berekend uit twee foto's | past de [mal](tekeningen/11-mal-kap-ware-grootte.pdf) niet, pas dan `kap_schouder` aan; de ring verandert vanzelf mee |
| Aarding | geen | het stopcontact heeft geen randaarde; laat de dubbele isolatie beoordelen |

---

## Verbeteringen voor het printen

| Verbetering | Waarom | Stand |
|---|---|---|
| **Dikkere wand achter het schroefdraad**: 1,75 in plaats van 1,25 | Bij het schroefdraad is de oude houder afgebroken. | verwerkt |
| **Gekromde voet aan de hoge ring** | Steunt de kap tot 29 mm van het midden in plaats van 25, en volgt de kromming. Zo kan de kap minder wiebelen. Rammelt hij toch, leg er dan een dun ringetje rubber of vilt tussen. | verwerkt |
| **Trechtervormig draadgat** | De lamp moet vrij kunnen draaien en kantelen. Kantel je de arm 45°, dan komt het snoer 7 mm naast het midden uit de kogel. De ronde trechter voorkomt dat het over een scherpe rand schuurt. | verwerkt |
| **Tweede trekontlasting** in de fitting | De geprinte vangt trekkracht op bij het draadgat, de gekochte bij de fitting. | verwerkt |
| Nokje tegen draaien | Zou voorkomen dat de houder in de klem draait, maar het is een leeslamp die juist veel gedraaid wordt. Het snoer heeft genoeg speling. | bewust niet gedaan |
| **Nylon (PA12) laten printen met poeder (SLS of MJF)** | Ongeveer even sterk in alle richtingen, terwijl gewoon filament juist tussen de laagjes breekt. Ook is er geen ondersteuning nodig. | navragen bij de printservice, ook de hittebestendigheid en nauwkeurigheid |

De geprinte trekontlasting kun je ook weglaten: alleen de gekochte is genoeg om het snoer in de fitting vast te houden,
en de bocht wordt dan ruimer (straal ± 9 in plaats van ± 6). Zet daarvoor `toon_print_klem` uit. Dat kan alleen zonder schakelaar (`schakelaar` op *Geen*).

---

## Een schakelaar bovenop

**Gekozen en gekocht: een zwarte drukschakelaar van Q-Link (54.210.54), van kunststof.** Hij zit in het koepeltje boven op de houder.
Printbestand: [lamp-houder-qlink-boven.stl](output/met-schakelaar/lamp-houder-qlink-boven.stl). Print eerst het
[proefstukje](output/met-schakelaar/proefstukje-schakelaar-qlink.stl) om te kijken of hij past. Een houder [zonder schakelaar](output/lamp-houder.stl) kan ook.

> De nis is op de gekochte schakelaar getekend, maar nog niet geprint en dus nog niet in het echt gepast.

| Van buiten | Doorsnede met de draden |
|---|---|
| ![Schakelaar](afbeeldingen/3d-drukknop.png) | ![Doorsnede](afbeeldingen/3d-drukknop-doorsnede.png) |

![Tekening schakelaar](tekeningen/9-schakelaar.png)

[Tekening 9 als SVG](tekeningen/9-schakelaar.svg)

**Zo zit hij vast.** Het blokje gaat van binnenuit tegen de bovenkant en ligt met zijn bovenste 2,5 mm in een nis, zodat het niet meedraait.
De hals steekt door het gat. Van buiten draai je de zwarte kartelmoer erop, en die klemt de houder ertussen.

| Maat | In het model | Bron |
|---|---|---|
| Blokje | 21 × 12,5 × 8,4 | nagemeten met de schuifmaat |
| Nis voor het blokje | 23 × 13,4, en 2,5 diep | bewust ruimer |
| Ring onder het schroefdraad | Ø 11, 1,9 hoog | Ø nagemeten; hoogte geschat, **nog nameten** (hoogstens 2,6) |
| Ruimte voor die ring | Ø 12 × 2,6 | bewust ruimer |
| Gat in de houder | Ø 10,3 | schroefdraad M10 plus speling |
| Bovenkant van de houder bij het gat | 3 dik | ontwerp |
| Kartelmoer en knop | onder Ø 14,9, 10 hoog; knop Ø 5,2 | geschat van de foto |

**Hoe de draden lopen**
1. Het snoer zit vast in de geprinte trekontlasting. Daarachter houdt de buitenmantel op.
2. De **bruine** draad gaat naar de ene schroefklem van de schakelaar.
3. Een nieuwe **zwarte** draad gaat van de andere schroefklem naar klem L in de fitting.
4. De **blauwe** draad gaat rechtstreeks naar klem N.
5. Om de twee losse aders zit een isolatiekous. Het schroefje van de gekochte trekontlaster mag niet op losse aders drukken.

**Veiligheid.** Zie [Veilig aansluiten](#veilig-aansluiten-230-v).

### De andere mogelijkheden

Vóór 23 december zijn drie andere schakelaars vergeleken, op twee plekken. Die platen tonen nog de oude houder (versie 11) en staan daarom in de
[versiegeschiedenis](VERSIEGESCHIEDENIS.md#versie-11-gekromde-ring-en-drukschakelaar).

| Schakelaar | Bovenop | In de zijkant, tegenover het snoer |
|---|---|---|
| **Q-Link 54.210.54** | **gekozen en gekocht**; past in het koepeltje | niet bekeken |
| [Conrad interBär 3030-211.02](https://www.conrad.nl/nl/p/interbar-3030-211-02-drukschakelaar-250-v-ac-2-a-1x-uit-aan-continu-l-x-b-25-mm-x-14-mm-1-stuk-s-2357601.html) | eerdere keuze; het blokje is te groot voor het koepeltje | past, maar de draden zitten erg krap |
| [Lamplord 3-0250](https://www.lamplord.nl/en/black-and-white-plastic-built-in-switch-for.html) | past; het witte knopje steekt ver uit | past, maar de draden zitten erg krap |
| [Conrad 1587680](https://www.conrad.nl/nl/p/tru-components-1587680-tc-r13-36a1-11-tuimelschakelaar-250-v-ac-3-a-1x-uit-aan-continu-1-stuk-s-1587680.html), metaal | past, maar je raakt metaal aan terwijl de lamp geen aarde heeft | mooi, maar te diep: er is geen ruimte voor de draden |

### Kleur van de houder

De houder kan bakelietbruin of gebroken wit worden. De vorm en het printbestand blijven gelijk; je kiest de kleur bij het printen.
**Gekozen op 23 december 2026: oud gebroken wit**, zoals de binnenkant van de kap, met de zwarte Q-Link-schakelaar. Het witte knopje van Lamplord steekt te hoog uit.

De vergelijking van de kleuren, nog met de oude houder, staat in de [versiegeschiedenis](VERSIEGESCHIEDENIS.md#versie-11-gekromde-ring-en-drukschakelaar).

Vraag bij een witte houder of het materiaal niet vergeelt door licht en warmte.

Zelf bekijken: kies in de Customizer bij `schakelaar` welke je wilt zien, bij `schakelaar_waar` de plek, en bij `houder_kleur` de kleur.
Met *Geen* krijgt de houder een dichte, bolle bovenkant.

---

## Film en animaties

**De lamp in beweging**, aan de schaararm. [Bekijk de film](film/lamp-beweegt.mp4) (mp4, zonder geluid).

![De lamp beweegt](film/lamp-beweegt.gif)

**Hoe het ontwerp ontstond** (13 tot en met 16 december, versie 1 tot en met 11)

[![Bekijk de film](film/evolutie.gif)](film/ontwerp-van-de-lamp.mp4)

**[Bekijk de film](film/ontwerp-van-de-lamp.mp4)** (mp4, met ondertiteling, zonder geluid): het hele ontwerp in stappen, met datum, tijd en de
belangrijkste afwegingen.

| De lamp opgebouwd (versie 12) | De weg van het snoer (versie 6 tot en met 9) | Rondom (versie 12) |
|---|---|---|
| ![Opbouw](film/opbouw.gif) | ![Weg van het snoer](film/weg-van-het-snoer.gif) | ![Rondom](film/rondom.gif) |

De opbouw kun je ook zelf afspelen: kies in OpenSCAD `onderdeel` = *Opbouw stap voor stap*, zet *View > Animate* aan en vul bij
FPS 10 en bij Steps 100 in.

---

## Versiegeschiedenis in het kort

Het ontwerp is in twaalf versies ontstaan, in twee perioden:

| Periode | Hoe er gewerkt is | Versies |
|---|---|---|
| **Vóór 23 december 2026** | Vooral met OpenSCAD: maten zoeken, vormen vergelijken en een eerste proefprint | 1 tot en met 11: de oudere ontwerpen, eerst grijs en later bruin getekend |
| **Vanaf 23 december 2026** | Met Claude Code: nameten van de proefprint, houder aanpassen, arm en kap erbij | 12: gebroken witte houder met koepeltje en Q-Link-schakelaar |

Het volledige verhaal, met beelden en tekeningen per versie, de afwegingen en de
fouten, staat in de **[versiegeschiedenis](VERSIEGESCHIEDENIS.md)**.

![Ontwikkeling van het ontwerp](geschiedenis/ontwikkeling.png)

| Versie | Wat er veranderde | Waarom |
|---|---|---|
| 1 – 2 | Kopie van de oude houder met langer draad, eerst uit foto's, daarna met de schuifmaat | Het oude draad was afgebroken |
| 3 – 4 | Modern E27-draad | Dan passen onderdelen uit de winkel |
| 5 | Eén hoge mof over houder en witte fitting | Viel af: draad te dik voor het gat in de kap |
| 6 | Hele lamp in één model, met één hoge ring | Kan dankzij een fitting met doorlopend draad |
| 7 | Klem een kwartslag gedraaid, ronde schouders, maatlabels | Vergeleken met de echte lamp |
| 8 | Snoer door de kogel, echte kleuren, raster in mm | De kap zat toch te los, dus printen is alsnog nodig |
| 9 | Dikkere wand, trechtergat, tweede trekontlasting, fitting van binnen | Klaarmaken voor het printen |
| 10 (concept) | Tuimelschakelaar boven in een vlakkere houder | De lamp bovenop aan en uit kunnen zetten |
| **11** (concept) | Ring met gekromde voet, kap nagemeten, keuze uit schakelaars en kleuren | De kap mag niet rammelen; geen metaal om aan te raken |
| **12** | Houder dikker, weer een koepeltje, nis voor de Q-Link; arm en kap in beeld | De eerste print was te smal voor de veerklem |

### Tijdlijn in beeld

Alle stadia op volgorde, met tijdstip en versienummer. Een rood label betekent: fout gebleken of verworpen.

![Tijdlijn van het ontwerp](geschiedenis/tijdlijn.png)

### Per onderdeel

**De houder**

![De houder](geschiedenis/collage-houder.png)

**De ring**

![De ring](geschiedenis/collage-ring.png)

**De schakelaar en de kleur**

![De schakelaar](geschiedenis/collage-schakelaar.png)

**De trekontlasting**

![De trekontlasting](geschiedenis/collage-trekontlasting.png)

**De fitting en de lamp**

![De fitting en de lamp](geschiedenis/collage-fitting-en-lamp.png)

**De weg van het snoer**

![De weg van het snoer](geschiedenis/weg-van-het-snoer.png)

**De bouwtekening**

![De bouwtekening](geschiedenis/collage-tekeningen.png)

**Van foto naar maat**

![Van foto naar maat](geschiedenis/collage-meten.png)

Nog meer beelden van onderweg staan in de [werkcollages](geschiedenis/README.md).

Het snoer is het vaakst veranderd: eerst door de kogel, toen eronder, toen erachter, en uiteindelijk toch erdoor.
Zie [de weg van het snoer](VERSIEGESCHIEDENIS.md#de-weg-van-het-snoer-drie-keer-veranderd).

---

## Wat we geleerd hebben

- **Fotografeer een vorm recht van opzij, met een liniaal erbij.** Van een schuine foto leek de kap ronder dan hij is.
- **Zet keuzes naast elkaar in beeld.** Zes plaatjes van de schakelaar gaven sneller antwoord dan een beschrijving.
- **Meet met de schuifmaat wat moet passen.** Foto's zijn goed voor de vorm, maar zitten er al snel 0,5 mm naast.
- **Schroefdraad is meer dan een diameter.** 39,8 en 39,6 lijken gelijk, maar met spoed 2,1 tegen 2,5 past het niet.
- **Meet de spoed over meerdere windingen** en deel door het aantal. Dat is veel nauwkeuriger dan één winding.
- **Let op wat je meet.** De buitenkant van een randje is een andere maat dan het gat zelf.
- **Laat alle onderdelen zien voordat je ontwerpt.** De kap en de veerklem leverden pas laat maten op die het ontwerp veranderden.
- **Een andere fitting kopen was simpeler** dan om de gladde rand heen ontwerpen.
- **Print eerst een proefstukje** van alleen de passing, niet meteen het hele onderdeel.
- **Fotografeer de lamp gemonteerd**, voordat je hem uit elkaar haalt. Dat had de omweg met het snoer voorkomen.
- **Een model dat klopt, is nog geen bewijs.** Bijna elke fout kwam uit door een echt onderdeel of een nieuwe foto.
- **Test een noodoplossing op zijn plek.** Op tafel leek de oude ring stevig genoeg.
- **OpenSCAD:** maten bovenaan als variabelen, F5 voor een snelle blik, F6 en F7 voor de STL, rechtermuisknop om te verschuiven.

Meer lessen, en de fouten waar ze vandaan komen, staan in de [versiegeschiedenis](VERSIEGESCHIEDENIS.md#lessen).

---

## Websites

Schermafbeeldingen van een aantal van deze sites staan in de map [bronnen](bronnen/README.md).

### Door jou aangedragen

| Website | Waarvoor |
|---|---|
| [lampenkapmaterialen.nl: fitting wit met buitendraad E27](https://lampenkapmaterialen.nl/fitting-wit-met-buitendraad-e27/) | Moderne fitting (Arditi) als voorbeeld; noemt zelf geen maten |
| [bol.com: fitting E14 zwart met schroefdraad](https://www.bol.com/nl/nl/p/fitting-e14-zwart-met-schroefdraad/9200000065988144/) | Aanleiding voor het koppelstuk |
| [bol.com: fitting schroefdraad E27 zwart](https://www.bol.com/nl/nl/p/fitting-schroefdraad-e27-zwart/9200000065988154/) | E27-versie van het koppelstuk |
| [amazon.nl: hoge schroefring E27 zwart](https://www.amazon.nl/Hoge-schroefring-E27-kunststof-zwart/dp/B093HCF5DD) | Inspiratie voor de hoge ring (kon Claude niet openen) |
| [thingiverse.com: Lamp Shade Ring E27 40mm](https://www.thingiverse.com/thing:3140522), door ProtoX3D, CC BY | Lage ring met brede flens; idee voor de voet van onze ring |
| [cults3d.com: Schraubring E27](https://cults3d.com/en/3d-model/home/schraubring-e27) | Ring met gripgroeven, als idee bewaard (pagina kon Claude niet openen) |
| [conrad.nl: interBär 3030-211.02](https://www.conrad.nl/nl/p/interbar-3030-211-02-drukschakelaar-250-v-ac-2-a-1x-uit-aan-continu-l-x-b-25-mm-x-14-mm-1-stuk-s-2357601.html) | Eerdere keuze (versie 11); vervangen door de Q-Link |
| [lamplord.nl: kunststof drukknop 3-0250](https://www.lamplord.nl/en/black-and-white-plastic-built-in-switch-for.html) | Bekeken voor versie 11, met wit knopje |
| [elektramat.nl: Bailey lamphouder E27 141122](https://www.elektramat.nl/bailey-lamphouder-e27-buitendraad-met-schroefring-141122/) | **De gekozen fitting in dit ontwerp**, met doorlopend draad |
| [lamplord.nl: trekontlaster zwart M10×1](https://www.lamplord.nl/nl/trekontlaster-zwart.html) en [uitleg met foto's bij de witte](https://www.lamplord.nl/nl/trekontlaster-wit.html) | Gekochte trekontlaster in de fitting |
| [ledkia.com: gids E27-fitting](https://www.ledkia.com/blog/nl/e27-fitting-complete-gids-functies-en-gebruik/) | Maten van de lampvoet E27 |
| [kyndalight.com: aansluitblokje E27](https://www.kyndalight.com/products/binnenwerk-aansluitblokje-2polig-wlb0150) | Hoe de draden en contacten in de fitting zitten |
| Maattekening E27-fitting, met watermerk "Art Deco Emporium" | Bron van 39,6 / 37,9 / 2,5 / 54 / 58,5. Kwam als afbeelding in het gesprek; het webadres is niet bekend. |
| [github.com/andreahaku/openscad_claude_skill](https://github.com/andreahaku/openscad_claude_skill) | OpenSCAD-skill, geïnstalleerd in dit repo |
| [getclaudeskills.com: openscad-mitsuhiko](https://www.getclaudeskills.com/skills/openscad-mitsuhiko) | Andere OpenSCAD-skill, bekeken en niet geïnstalleerd |

### Gevonden tijdens het project

| Website | Waarvoor |
|---|---|
| [firstlight.nl: Arditi schroefring 011905](https://en.firstlight.nl/lighting-components/lamp-holders-and-fittings/lamp-holders-for-led-and-incandescent-light-bulbs/plastic-lamp-holders/arditi-011905-schroefring-voor-lamphouder-e27-diameter-46-4mm-ho/) | Bevestiging van E27-draad 40 × 2,5 |
| [lamplord.nl: witte schroefring E27](https://www.lamplord.nl/nl/witte-schroefring-kunststof-voor-op-e27-fitting.html) | Maten winkelring: 56 buiten, 37 binnen, 13 hoog |
| [circuitsonline.net: schroefdraad E27](https://www.circuitsonline.net/forum/view/143089) | Meting van een forumlid: 39,6 |
| [lampholders.eu: E14](https://www.lampholders.eu/en-us/lampholder-e14-threaded-in-thermosetting-resin/) | Maten E14: 28 × 2, 53 lang |
| [webstore.iec.ch: IEC 60399](https://webstore.iec.ch/publication/2041) | Officiële norm voor dit schroefdraad (betaald, niet geraadpleegd) |
| [openscad.org: downloads](https://openscad.org/downloads.html) | OpenSCAD zelf |
| [github.com/openscad/MCAD](https://github.com/openscad/MCAD) | Bibliotheek in `libraries/MCAD` |
| [github.com/RobertCoop/openscad-mcp](https://github.com/RobertCoop/openscad-mcp) | MCP-server, bekeken; installatie niet afgemaakt |

---

## Bestanden

```text
models/lampfitting/
├── README.md               dit archief
├── VERSIEGESCHIEDENIS.md   alle versies, afwegingen, fouten en lessen
├── NABEWERKING.md          prints glad maken en afwerken
├── bestaand/               delen van de muurbeugel, alleen voor het beeld
├── lamp-compleet.scad      eindversie, alle maten bovenaan instelbaar
├── lampenkap-notities.md   losse notities over de kap
├── tekeningen/             bouwtekeningen met maten (PNG en SVG)
├── afbeeldingen/           3D-beelden en verkleinde foto's
├── bronnen/                schermafbeeldingen van websites, met herkomst
├── film/                   film en gifjes van het ontwerp
├── geschiedenis/           beelden en tekeningen per versie
├── output/                 printbestanden (STL)
│   ├── met-schakelaar/     houder met gat voor de schakelaar
│   ├── fitting-met-rand/   variant voor een fitting met gladde rand
│   └── oud/                eerdere versies, niet meer printen
├── oud/                    eerdere ontwerpen
└── previews/               beelden van onderweg
```

De originele foto's staan in [fotos-lampfitting](../../fotos-lampfitting). De bestandsnaam is datum en tijd.

![Overzicht van alle foto's](afbeeldingen/foto-overzicht.jpg)

---

## Later verdergaan

1. Open [lamp-compleet.scad](lamp-compleet.scad) in OpenSCAD en druk op **F5**.
2. Zet het paneel **Customizer** aan via het menu *Window* en kies bij `onderdeel` wat je wilt zien.
   Kies bij `labels` een groep, bijvoorbeeld *Maten - houder*, om met pijlen te zien welke maat waar zit. Dat werkt in de doorsnede; kijk recht van voren met *View > Front*.
   Alle getallen zijn **millimeters**, ook die op de assen van OpenSCAD.
3. Pas bovenaan een maat aan en druk weer op **F5**. Past iets niet meer bij elkaar, dan geeft het bestand een melding.
4. Kies een van de onderdelen met `PRINT`, druk op **F6** en dan **F7** om een nieuwe STL te maken.

De handigste instellingen:

| Variabele | Betekenis | Nu |
|---|---|---|
| `speling` | Ruimte tussen de draden; te strak = groter | 0,5 |
| `houder_d` | Draad op de houder | 39,4 |
| `wit_d` | Draad van de gekochte fitting | 39,6 |
| `kap_gat`, `kap_staal` | Gat en dikte van de kap | 42,5 en 2 |
| `kap_schuin`, `kap_draai` | Schuine onderrand van de kap in graden, en de kant waar hij het langst is (alleen voor het beeld) | 5 (geschat) en 0 |
| `kap_lip`, `kap_oud` | Omgevouwen rand onderaan de kap, en de deuk en kale plekken (alleen voor het beeld) | 3,4 en aan |
| `toon_arm`, `arm_...`, `lamp_kantel`, `lamp_draai` | Schaararm aan de muur en zijn standen (alleen voor het beeld) | uit |
| `hoog_d`, `hoog_h` | Hoge ring | 50 en 30 |
| `kabel_d` | Dikte van het snoer | 4 |
| `kogel_gat` | Gat door de kogel en de arm | 6 |
| `groef1_maat`, `lijf_maat`, `groef2_maat` | Buitenmaten van de houder: groeven en middenstuk | 40, 42 en 40 |
| `kraag_maat` | Breedte van de kraag op de kap | 49,2 |
| `top_koepel`, `top_koepel_h` | Randje met afgeplat koepeltje (alleen bij de Q-Link) en de hoogte daarvan | aan en 8 |
| `print_toeslag` | Zoveel dikker getekend, omdat de print te dun uitkwam | 0,4 |
| `boring_dik` | Binnenmaat van de houder; kleiner = dikkere wand | 34,2 |
| `gat_trechter` | Wijdte van het draadgat aan de buitenkant | 16 |
| `schakelaar` | Q-Link (gekocht), Conrad interBär, Lamplord, metalen tuimelschakelaar of geen | Q-Link |
| `schakelaar_waar` | Bovenop of in de zijkant | bovenop |
| `houder_kleur` | Bakelietbruin of oud gebroken wit (alleen voor het beeld) | wit |
| `houder_h` | Hoogte van het draad op de houder | 16 |
| `toon_print_klem` | Geprinte trekontlasting laten zien | aan |
| `hoog_voet_d`, `hoog_voet_dik` | Breedte en dikte van de voet van de ring | 58 en 2,5 |
| `kap_schouder` | Kromming van de kap, onderaan in het bestand; de ring volgt die | van foto |
| `labels`, `label_grootte` | Namen en maten in de doorsnede | onderdelen en 4 |
| `raster` | Ruitjes van 10 mm met getallen in millimeters | aan |
| `groef_b` | Breedte van de groeven | 6 |
| `sleuf` | Langwerpig gat terugzetten | uit |
| `type_fitting` | `doorlopend` (Bailey) of `rand` (witte fitting) | `doorlopend` |

---

Licentie: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.nl), © 2026 ookgezellig. Zie de [hoofdpagina](../../README.md#licentie).
