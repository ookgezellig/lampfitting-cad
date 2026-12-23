# Nabewerking: de prints glad en mooi maken

Hoe je de houder en de hoge ring afwerkt, zodat ze op oud bakeliet lijken: glad, hard en met een lichte glans.
Uitgezocht op 23 december 2026. Terug naar het [projectarchief](README.md).

> **Kort antwoord**
> - **PLA (het prototype):** aceton werkt niet. Schuur nat, spuit vulprimer en lak af.
> - **Definitief materiaal (vlamvertragend PC of PC-ABS):** ook **geen aceton**. Schuur en polijst het, en laat het liefst ongelakt.
> - **Nylon PA12 van een printservice:** laat de service het gladmaken en kleuren.
> - **Schroefdraad en pasranden** blijven altijd zoals ze uit de printer komen.

## Aceton: wanneer wel en wanneer niet

Aceton lost de buitenste laag van sommige kunststoffen op, waardoor de printlijntjes in elkaar vloeien. Dat werkt dus maar bij een paar materialen.

| Materiaal | Aceton? | Waarom |
|---|---|---|
| **PLA** | Nee | Prusa probeerde het: het werd niet glad, wel wit uitgeslagen, en in een bad ging het stuk [1] |
| **ABS en ASA** | Ja, met damp | Hier werkt het het best [1][2]. Te lang geeft later scheurtjes [2], en maten en scherpe randen kunnen veranderen [1] |
| **PC** (polycarbonaat) | Nee | Aceton en tolueen kunnen snel **spanningsscheurtjes** geven [3] |
| **PC-ABS** | Afgeraden | De fabrikant waarschuwt dat sommige oplosmiddelen in verf al scheurtjes geven [4] |
| **PETG** | Nee | Alleen met dichloormethaan, en dat is gevaarlijk en niet zomaar te koop [1] |
| **Nylon PA12** | Nee | Een printservice kan het wel met een eigen dampproces gladmaken [5] |

Voor deze lamp is aceton dus nergens de beste keuze. De houder draagt de hele lamp; onzichtbare scheurtjes wil je daar niet.

## Wat je wel en niet mag bewerken

| Plek | Doen |
|---|---|
| Buitenkant van de houder: koepel, randje, middenstuk | Schuren en afwerken |
| Zichtbare zijkant van de hoge ring | Schuren en afwerken |
| **Schroefdraad** van houder en ring | Niets. Afplakken bij spuiten. De speling is maar 0,5 mm |
| **Kraag van de houder** en **gekromde voet van de ring** (tegen de kap) | Alleen bramen weghalen |
| **Twee groeven** voor de veerklem (Ø 40) | Hooguit licht schuren. Lak slijt hier toch af |
| **Binnenkant, kabelgat en nis van de schakelaar** | Niet lakken. Wel scherpe randjes weghalen, zodat het snoer niet beschadigt |

Meet voor en na met de schuifmaat. Een laklaag maakt een maat dikker, schuren maakt hem dunner.

## Route A: het PLA-prototype

Een goede oefening voor later. PLA wordt al bij lage warmte zacht, dus schuur rustig en met water.

1. Haal steunmateriaal en bramen weg met een scherp mesje.
2. Schuur nat, met een druppel afwasmiddel: korrel **180**, dan **240**, dan **400**. Droog schuren maakt PLA warm en plakkerig [6].
3. Laat goed drogen en plak schroefdraad en pasranden af met schilderstape.
4. Spuit twee dunne lagen **vulprimer** (*filler primer*) en laat drogen.
5. Schuur nat met korrel **400** tot je geen lijntjes meer ziet. Herhaal stap 4 en 5 waar nodig.
6. Spuit twee of drie dunne lagen **acryllak** in crème. In het model is de kleur `#e0d5b8`; neem een kleurkaart mee naar de binnenkant van de kap.
7. Eindig met **zijdeglans** blanke lak. Dat komt dichter bij oud bakeliet dan hoogglans.

Het gelakte PLA-model blijft een **pasmodel**. Lak maakt PLA niet hittebestendig.

## Route B: vlamvertragend PC of PC-ABS (de eindprint)

Print meteen in **crème of gebroken wit**. Dan hoeft er geen lak op en zie je een krasje later niet.

1. **Ontspannen:** verwarm de print direct na het printen, als de fabrikant dat voorschrijft. Bij PolyMax PC-FR is dat 2 uur op 90 °C [7]. Dat haalt spanning uit het materiaal en maakt scheurtjes minder waarschijnlijk. Meet daarna het schroefdraad opnieuw.
2. **Schuren, nat:** 180, 240, 400, 600, 800 en 1000. Sla geen stap over, anders blijven krassen zichtbaar.
3. **Polijsten:** met de hand, met een zachte doek en een polijstmiddel dat **volgens het etiket geschikt is voor polycarbonaat**. Stop bij een zachte glans.
4. **Schoonmaken:** lauw water met een beetje afwasmiddel. Geen aceton, thinner of wasbenzine. Ook alcohol is niet vanzelf veilig voor PC [3].

**Toch lakken?** Kies een lak waarop staat dat hij geschikt is voor polycarbonaat, probeer hem op een proefstukje en wacht een paar dagen op scheurtjes. Bedenk dat de brandklasse **UL94 V-0** is gemeten aan het kale materiaal. Voor hetzelfde materiaal met lak eroverheen geldt die uitslag niet vanzelf [8]. Houd de laag dun en laat de binnenkant kaal.

## Route C: nylon PA12 van een printservice

Uit de machine is het mat en iets korrelig, zonder printlijntjes. Vraag de service:

- Is dit de **vlamvertragende** soort (PA12 FR, UL94 V-0), en **bij welke wanddikte** geldt dat? De dunste wand van de houder is ongeveer 1,75 mm.
- Kunnen jullie het gladmaken, en blijft de brandklasse dan gelden? Daar vond ik geen meetgegevens over.
- Hoeveel veranderen de maten? Het schroefdraad heeft maar 0,5 mm speling.
- Kan het in crème? Wit nylon kan vergelen; kleuren in een verfbad helpt daartegen [9].

## Warmte van de lamp

| Wat | Houdt vorm tot ongeveer |
|---|---|
| PolyMax PC-FR (voorbeeld van vlamvertragend PC) | 107 tot 110 °C [7] |
| Gewone acryllak uit een spuitbus (Motip) | 110 °C [10] |

Gebruik daarom alleen een **ledlamp**. Hoe warm de houder in deze lamp echt wordt, is **nog niet gemeten**. Doe dat bij het eerste gebruik, zoals beschreven in [Veilig aansluiten](README.md#veilig-aansluiten-230-v).

## Veilig werken

- **Schuur nat** en draag een stofmasker (FFP2 of beter). Spoel het slib niet door de gootsteen, maar veeg het op met papier.
- **Spuit buiten** of met de ramen open, met handschoenen en een masker tegen dampen. Geen vlam of kachel in de buurt.
- **Gebruik geen metaallak of grafietspray.** Daar kunnen metaaldeeltjes in zitten die stroom geleiden.
- Laat lak helemaal uitharden voordat de lamp aangaat.
- Werk alleen aan losse delen, dus nooit met het snoer erin of de stekker in het stopcontact.
- Nabewerking maakt de lamp niet elektrisch veilig. Laat het eindresultaat nakijken door een elektricien.

## Eerst proberen

- [ ] Print de [proefstukjes](output/lamp-proefset.stl) in het definitieve materiaal
- [ ] Werk er een af volgens de route hierboven
- [ ] Pas hem op de fitting en in het gat van de kap
- [ ] Wacht een paar dagen en zoek met een loep naar scheurtjes
- [ ] Werk daarna pas de houder en de ring af

## Bronnen

De korrelvolgorde, het aantal lagen en de keuze voor zijdeglans zijn gewone vuistregels en komen niet uit een van deze bronnen.

1. [Prusa: chemisch gladmaken van prints](https://blog.prusa3d.com/improve-your-3d-prints-with-chemical-smoothing_36268/)
2. [Polymaker: gladmaken van ABS en ASA](https://wiki.polymaker.com/printing-tips/post-processing/smoothing)
3. [Covestro: chemische bestendigheid van polycarbonaat (Makrolon)](https://solutions.covestro.com/-/media/covestro/solution-center/whitepapers/makrolon---the-chemical-resistance.pdf) en een overzicht van [oplosmiddelen en polycarbonaat](https://eureka.patsnap.com/report-how-to-increase-polycarbonate-solvent-resistance) (samenvatting gelezen, niet het hele stuk)
4. [Polymaker: productinformatie PC-ABS](https://cdn.shopify.com/s/files/1/1339/4265/files/Polymaker_Polymaker_PC-ABS_PIS_EN_V2.pdf) (samenvatting gelezen)
5. [Unionfab: HP PA 12 FR](https://www.unionfab.com/materials/mjf/hp-3d-hr-pa-12-fr) (samenvatting gelezen)
6. [Snapmaker: nabewerken van 3D-prints](https://www.snapmaker.com/blog/3d-printing-post-processing/) (samenvatting gelezen)
7. [Polymaker: datablad PolyMax PC-FR](https://polymaker.com/wp-content/uploads/TDS_Polymaker_PolyMax-PC-FR_V5.5_2026-01-06_EN.pdf): UL94 V-0, vervormt vanaf 107 °C (1,8 MPa) of 110 °C (0,45 MPa)
8. [HZO: UL94 bij coatings](https://www.hzo.com/?p=18360) (samenvatting gelezen)
9. [Universiteit Basel: PA12](https://dbe.unibas.ch/en/services/core-facility-3d-print-lab/home/materials/pa12-mater/) (samenvatting gelezen)
10. [Motip: datablad acryllak 04005](https://documents.klium.nl/bdc534ab-90a5-4ac5-848c-d6db4b873873/en/technical-data-sheet-motip-4005-04005-en.pdf) (samenvatting gelezen)
