# Versiegeschiedenis

Hoe het ontwerp in een paar dagen van een kopie van de oude houder groeide naar wat het nu is: per versie wat er veranderde,
waarom, wat er misging en wat we ervan leerden. Terug naar het [projectarchief](README.md).

![Ontwikkeling van het ontwerp](geschiedenis/ontwikkeling.png)

De [tijdlijn in beeld](#tijdlijn-in-beeld) laat alle stadia zien, en [per onderdeel](#per-onderdeel) zie je hoe de houder, ring en de rest veranderden.

**Twee perioden.** Vóór 23 december 2026 is er vooral met OpenSCAD gewerkt: versie 1 tot en met 11, met de proefprint van 16 december.
Vanaf 23 december ging het verder met Claude Code: [versie 12](#vanaf-23-december-2026-met-claude-code), het nieuwe prototype.
De beelden bij versie 1 tot en met 11 zijn van toen en laten dus oude ontwerpen zien.

*In versie 1 tot en met 5 ligt de houder op zijn kop: de bolle kant zit daar onder. Vanaf versie 6 staat de lamp zoals hij hangt.*

**Inhoud**
[Tijdlijn](#tijdlijn) ·
[In beeld](#tijdlijn-in-beeld) ·
[Per onderdeel](#per-onderdeel) ·
[Fase 1](#fase-1-de-oude-houder-nabouwen) ·
[Fase 2](#fase-2-naar-modern-schroefdraad) ·
[Fase 3](#fase-3-houder-en-fitting-aan-elkaar) ·
[Fase 4](#fase-4-de-hele-lamp) ·
[Fase 5](#fase-5-klopt-het-met-de-echte-lamp) ·
[Fase 6](#fase-6-klaarmaken-voor-het-printen) ·
[Fase 7](#fase-7-een-schakelaar-erbij) ·
[Fase 8](#fase-8-veiliger-en-steviger) ·
[**Vanaf 23 december**](#vanaf-23-december-2026-met-claude-code) ·
[Weg van het snoer](#de-weg-van-het-snoer-drie-keer-veranderd) ·
[Bewust weggelaten](#bewust-weggelaten) ·
[Fouten](#fouten-en-hoe-ze-aan-het-licht-kwamen) ·
[Lessen](#lessen)

---

## Tijdlijn

| Versie | Wanneer | In één zin | Wat je moest printen |
|---|---|---|---|
| [1](#versie-1-maten-uit-fotos) | 13 dec, 14:55 | Houder met langer draad en een ring, gemeten uit foto's | houder, ring |
| [2](#versie-2-nagemeten-met-de-schuifmaat) | 13 dec, 15:19 | Nagemeten met de schuifmaat, dichte bolle bodem | houder, ring |
| [3](#versie-3-modern-draad) | 13 dec, 15:23 | Modern E27-draad in plaats van het oude | houder, ring |
| [zijspoor](#zijspoor-een-koppelstuk) | 13 dec, 15:30 | Koppelstuk op de oude houder, voor E14 of E27 | alleen een koppelstuk |
| [4](#versie-4-het-juiste-e27-draad) | 13 dec, 15:54 | Draad verbeterd met een echte maattekening | alleen de houder |
| [5](#versie-5-een-hoge-schroefmof) | 13 dec, 16:03 | Eén hoge mof over houder en witte fitting | houder, mof |
| [6](#versie-6-de-hele-lamp-met-één-hoge-ring) | 13 dec, 16:19 – 16:50 | De hele lamp, met één hoge ring en een andere fitting | houder, ring, trekontlasting |
| – | 13 dec, 17:20 | Project gestopt: andere oplossing leek te werken | – |
| [7](#versie-7-klem-kap-en-labels) | 14 dec, 00:05 – 00:26 | Klem gedraaid, ronde schouders, maatlabels | houder, ring, trekontlasting |
| – | 14 dec, 10:19 | Project heropend: de kap zat toch te los | – |
| [8](#versie-8-het-snoer-door-de-kogel) | 14 dec, 10:28 | Snoer door de kogel, echte kleuren, raster in mm | gelijk aan 7 |
| [9](#versie-9-sterker-en-de-fitting-van-binnen) | 14 dec, ca. 11:00 | Dikkere wand, trechtergat, tweede trekontlasting, fitting van binnen | nieuwe houder en trekontlasting |
| [10](#versie-10-tuimelschakelaar-bovenop-concept) | 14 dec, ca. 11:30 | Schakelaar boven in een vlakkere houder (concept) | houder met gat, als de schakelaar gekozen is |
| [11](#versie-11-gekromde-ring-en-drukschakelaar) | 15 en 16 dec, rond middernacht | Ring volgt de nagemeten kap, keuze uit schakelaars en kleuren (concept) | nieuwe ring, en houder met gat van 10,3 |
| [12](#versie-12-dikkere-houder-met-koepeltje) | 23 dec | Houder dikker na de eerste print, koepeltje terug, nis voor de Q-Link; schaararm in beeld | nieuwe houder |

Over de nummers: tijdens het werk telde elk bestand zijn eigen versies. Hier is dat één doorlopende reeks geworden.
Versie 1 tot en met 4 is `lampfitting.scad`, versie 5 is `schroefmof.scad` en vanaf versie 6 is het `lamp-compleet.scad`.
De tussenstappen met een letter (6a, 7b) zijn niet apart bewaard, behalve als beeld.

**Geprint:** alleen de houder en de hoge ring van versie 11, als proef in PLA (16 december). De ring past, de houder moest dikker en werd versie 12.
Al het andere is getest in het 3D-model, niet in het echt.

### Film

[![Bekijk de film](film/evolutie.gif)](film/ontwerp-van-de-lamp.mp4)

[Bekijk de hele film](film/ontwerp-van-de-lamp.mp4) (mp4, met ondertiteling, zonder geluid).

### Tijdlijn in beeld

Een rood label betekent: fout gebleken of verworpen. 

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

**De bouwtekening**

![De bouwtekening](geschiedenis/collage-tekeningen.png)

**Van foto naar maat**

![Van foto naar maat](geschiedenis/collage-meten.png)

Het snoer heeft een [eigen hoofdstuk](#de-weg-van-het-snoer-drie-keer-veranderd). Alle andere beelden van onderweg staan bij de [werkcollages](geschiedenis/README.md).

---

## Fase 1: de oude houder nabouwen

**Idee:** een kopie van de bakelieten houder, met langer draad waar het oude was afgebroken, en een nieuwe ring erbij.

### Versie 1: maten uit foto's

![Versie 1](geschiedenis/v1.png)

- **Gedaan:** veertien foto's op ruitjespapier nagemeten. De camera is geijkt op de ruitjes, zodat de vertekening eruit kon.
- **Resultaat:** lijf Ø 40,8, draad Ø 39,8 met een spoed van ongeveer 2,1. Nauwkeurig tot zo'n 0,5 mm.
- **Open:** de binnenkant, de diepte en de bodem waren op de foto's niet te meten.

### Versie 2: nagemeten met de schuifmaat

![Versie 2](geschiedenis/v2.png)

- **Nieuw:** draad 39,8, vier windingen op 8,4 (dus spoed 2,1), ring 39,0, binnenmaat 35,2 en diepte 62,8.
- **Veranderd:** de bodem is dicht en bol. Het draad werd 12 windingen hoog.
- **Inzicht:** de foto's zaten voor de buitenkant verrassend dicht bij de schuifmaat. Voor een passing is dat nog steeds niet goed genoeg.

---

## Fase 2: naar modern schroefdraad

**Idee:** als er toch een nieuwe houder komt, dan liever met een maat die je in de winkel kunt kopen.

### Versie 3: modern draad

![Versie 3](geschiedenis/v3.png)

- **Veranderd:** draad 40 × 2,5 in plaats van 39,8 × 2,1.
- **Gevolg:** de oude ring past niet meer. Door het diepere draad werd de opening bij het draad ook krapper: 33,6.

### Zijspoor: een koppelstuk

| Voor E14, twee varianten | Voor E27 |
|---|---|
| ![E14](geschiedenis/zijspoor-koppelstuk-e14.png) | ![E27](geschiedenis/zijspoor-koppelstuk-e27.png) |

- **Idee:** de oude houder houden en alleen een overgangsring printen naar een moderne fitting.
- **Twijfel:** de oude ring bleek op een moderne fitting te draaien. Hadden ze dan hetzelfde draad?
- **Proef met echte ringen:** een moderne ring is te krap op de oude houder, en de oude ring zit los op modern draad. Het zijn dus **twee verschillende draden** (2,1 tegen 2,5).

  | Witte ring past niet op de oude houder | Wit draad tegen oud draad |
  |---|---|
  | ![Te krap](afbeeldingen/foto-witte-ring-te-krap.jpg) | ![Wit op oud](afbeeldingen/foto-wit-op-oud-met-sleuf.jpg) |

- **Afgevallen:** de E27-variant zou vastlopen op de gladde rand van de witte fitting. Daarna ging de voorkeur naar een nieuwe houder.

### Versie 4: het juiste E27-draad

![Versie 4](geschiedenis/v4.png)

- **Fout hersteld:** een maattekening van een E27-fitting liet zien dat de kern Ø 37,9 is. Het model rekende met 36,6. Daarmee waren de ring en het koppelstuk op een echte fitting vastgelopen.
- **Vereenvoudigd:** met dit draad past een ring uit de winkel. Alleen de houder hoeft nog geprint te worden.

---

## Fase 3: houder en fitting aan elkaar

### Versie 5: een hoge schroefmof

![Versie 5](geschiedenis/v5.png)

- **Idee:** één hoge, rechte ring die over de houder én de witte fitting schroeft.
- **Probleem:** de witte fitting heeft naast het draad een **gladde rand**, even dik als het draad. Een ring met overal hetzelfde draad kan daar niet overheen.
- **Tussenoplossing:** dikker draad (Ø 42) op de houder.
- **Waarom het afviel:** toen de foto's van de lampenkap erbij kwamen, bleek het gat in de kap maar 42,5 groot. Dat dikke draad had er niet of nauwelijks doorheen gepast. De kap was tot dan toe niet in beeld geweest.

| Gat van de kap meten | Kap van binnen met de oude ring |
|---|---|
| ![Schuifmaat op de kap](afbeeldingen/foto-gat-in-kap-schuifmaat.jpg) | ![Binnenkant](afbeeldingen/foto-kap-binnenkant.jpg) |

---

## Fase 4: de hele lamp

### Versie 6: de hele lamp met één hoge ring

Vanaf hier staat alles in één model: houder, kap, fitting, lamp, snoer en later de veerklem.

| 6a: met sluitring en mof | 6b: met één hoge ring |
|---|---|
| ![6a](geschiedenis/v6a.png) | ![6b](geschiedenis/v6b.png) |

**De doorbraak** was een andere fitting. Bij de Bailey 141122 loopt het draad helemaal door tot bovenaan, zonder gladde rand.
Daardoor kon het toch met één simpele ring, die de kap vastklemt én de fitting vasthoudt.

| Stap | Wat erbij kwam of afging | Waarom |
|---|---|---|
| 6a | Dummy van de kap, sluitring plus mof, trekontlasting met twee boutjes | De houder moest door het gat van de kap passen |
| 6b | Sluitring en mof vervangen door één **hoge ring** | Kan dankzij de Bailey-fitting |
| 6b | Draad op de houder van 25 naar **16 mm** | De hoge ring van 30 mm deelt zich: 14 mm op de houder, 16 mm op de fitting. Langer draad zou de fitting en de lamp omlaag duwen |
| 6c | **Centreerrandje** van Ø 41,9 | Het gat in de kap is zelf 42,5, niet 41. Zonder randje kon de kap 3 mm schuiven |
| 6d | Metaaldikte van de kap: 2 mm | Nagemeten |
| 6e | **Langwerpig gat weggelaten** | Eén draadgat is genoeg, en de houder wordt er sterker van |
| 6f | **Veerklem** met kogel erbij, beide groeven 6 mm | De strips zijn 5 mm, maar één groef was in het model maar 4,2 |

Aan het eind zijn de groeven (6), het stuk ertussen (19) en de strips van de klem (29,8) nog eens nagemeten. Dat klopte met het model.

| Trekontlasting met twee boutjes | Veerklem toegevoegd (6f) |
|---|---|
| ![Trekontlasting](geschiedenis/v6-trekontlasting.png) | ![Veerklem](geschiedenis/v6f.png) |

**6e: zonder langwerpig gat, van twee kanten**

![6e](geschiedenis/v6e.png)

Ook de tekening zelf werd duidelijker: elk onderdeel kreeg een eigen kleur, ook op het snijvlak. Een raar uitlopend stuk
onder de fitting bleek een slordig getekende ledlamp te zijn.

![Versie 6 met kleuren](geschiedenis/v6-kleuren.png)

<details>
<summary>Bouwtekening van versie 6</summary>

![Tekening versie 6](geschiedenis/v6-tekening.png)

</details>

**Daarna stopte het project.** De oude sluitring paste nog op een klein randje oud schroefdraad, en dat leek stevig genoeg.

---

## Fase 5: klopt het met de echte lamp?

### Versie 7: klem, kap en labels

![Versie 7](geschiedenis/v7.png)

- **Fout hersteld:** de veerklem stond een kwartslag verkeerd, zoals hij toevallig op een foto lag. De kogel hoort recht voor het draadgat.
- **Verfijnd:** de kap is alleen rond het gat vlak en heeft daarna ronde schouders. Een vlakke ring zou daar te vroeg tegenaan komen. De hoge ring is daarom schuin afgewerkt.
- **Nieuw:** labels met namen en maten in de doorsnede.
- **Geprobeerd en verworpen:** het snoer door de kogel (7a), en het snoer eronderdoor met een lager gat (7b). Zie [de weg van het snoer](#de-weg-van-het-snoer-drie-keer-veranderd).

**7a: snoer door de kogel, toen verworpen**

![7a](geschiedenis/v7a.png)

| 7b: gat te laag, verworpen | Ronde schouder en schuine ring |
|---|---|
| ![7b](geschiedenis/v7b.png) | ![Schouder](geschiedenis/v7-schouder.png) |

<details>
<summary>Bouwtekening van versie 7</summary>

![Tekening versie 7](geschiedenis/v7-tekening.png)

</details>

### Versie 8: het snoer door de kogel

![Versie 8](geschiedenis/v8.png)

**Het project ging weer open.** Terug op zijn plek zat de kap met de oude ring toch te los. Printen is dus alsnog nodig.

- **Teruggedraaid:** het snoer loopt wél door de holle arm en de kogel. Daarmee klopte het verworpen idee van 7a alsnog.
- **Echte kleuren:** kap zwart en van binnen crème, houder bakelietbruin. De ring bleef oranje, als accent.
- **Nieuw:** vleugelmoeren op de klem, en een raster om maten in millimeters af te lezen.
- **Printdelen:** niets veranderd.

<details>
<summary>Bouwtekening van versie 8</summary>

![Tekening versie 8](geschiedenis/v8-tekening.png)

</details>

---

## Fase 6: klaarmaken voor het printen

### Versie 9: sterker en de fitting van binnen

![Versie 9](geschiedenis/v9.png)

| Wat | Waarom |
|---|---|
| **Wand achter het draad 1,75** in plaats van 1,25 | Daar is de oude houder afgebroken |
| **Trechtervormig draadgat** | Het is een leeslamp die veel gedraaid en gekanteld wordt; het snoer mag niet over een scherpe rand schuren |
| **Tweede trekontlasting**, gekocht (M10×1) | Draait in de fitting. Eerst zou hij de geprinte vervangen, daarna bleven ze allebei |
| **Schroefdraad** op trekontlaster, schroefje, fitting en lamp | Om te zien hoe alles in elkaar draait |
| **Aansluitblokje** met blauwe en bruine draad | Om te zien hoe de stroom van het snoer naar de lamp loopt |

**Onderweg verbeterd:** in de eerste opzet (9a) zat de lamp in een metalen schroefhuls. De foto's van een echt aansluitblokje
lieten zien dat het anders werkt: de huls heeft kunststof draad, en een veerlipje drukt tegen de zijkant van de lampvoet.

| 9a: metalen schroefhuls, klopte niet | 9: lipje en strip van het aansluitblokje |
|---|---|
| ![9a](geschiedenis/v9a.png) | ![9](geschiedenis/v9-fitting-van-binnen.png) |

De actuele bouwtekeningen staan in het [projectarchief](README.md#bouwtekeningen).

---

<details>
<summary>Bouwtekening van versie 9</summary>

![Tekening versie 9](geschiedenis/v9-tekening.png)

</details>

---

## Fase 7: een schakelaar erbij

### Versie 10: tuimelschakelaar bovenop (concept)

| Van buiten | Doorsnede |
|---|---|
| ![Schakelaar](geschiedenis/v10-schakelaar.png) | ![Schakelaar doorsnede](geschiedenis/v10-schakelaar-doorsnede.png) |

- **Idee:** de lamp bovenop aan en uit kunnen zetten.
- **Veranderd:** de bolle bovenkant van de houder is vlakker en 2 mm hoger, met een gat van 12,2.
- **Twijfel vooraf:** past het blokje van 25,5 × 13 × 12,8 wel in de houder? In het model wel, met ongeveer 4 mm over voor de draden.
- **Gevolg voor de draden:** de bruine draad loopt via de schakelaar, met een lasverbinding. De blauwe gaat rechtstreeks naar de fitting.
- **Open:** het precieze type. Een geïsoleerde hendel en een Europese keuring hebben de voorkeur, want je raakt hem aan en er staat 230 V op.
- **Afloop:** in versie 11 vervangen door een kunststof drukschakelaar.

---

## Fase 8: veiliger en steviger

### Versie 11: gekromde ring en drukschakelaar

| Drukknop | Draden in de houder |
|---|---|
| ![Drukknop](geschiedenis/v11-drukschakelaar.png) | ![Doorsnede](geschiedenis/v11-drukschakelaar-doorsnede.png) |

**Zo ging het, stap voor stap**

| Stap | Tijd | Wat | Uitkomst |
|---|---|---|---|
| 11 | 15 dec, 23:37 | Ring met brede, gekromde voet | gebleven |
| 11a | 23:45 | Kunststof drukknop van Lamplord | past, maar steekt te ver uit |
| meten | 23:52 | Twee nieuwe foto's met een liniaal op de kap | gat klopt, kromming niet |
| 11 | 16 dec, 00:05 | Kap en ring aangepast aan de foto's | gebleven |
| 11 | 00:08 | Zwarte drukschakelaar van Conrad, bovenop | **gekozen** |
| 11b | 00:11 | Schakelaars in de zijkant | te krap voor de draden |
| 11c | 00:20 | Houder in gebroken wit | favoriete kleur |

**De ring**

![Ring tegen de kap](geschiedenis/v11-tekening-ring-tegen-de-kap.png)

- **Aanleiding:** een ring op Thingiverse met een brede, vlakke flens. De vraag was of zo'n vlakke rand wel aansluit op de ronde kap.
- **Veranderd:** onze hoge ring kreeg een bredere voet van Ø 58, waarvan de bovenkant de binnenkant van de kap volgt. Eerst was dat een smal, recht schuin randje.
- **Afweging:** de gevonden ring is niet als basis gebruikt. Hij is te laag, en ons model had het juiste draad en de juiste hoogte al. Het idee van de brede flens is wel overgenomen.
- **Nagemeten:** met een nieuwe foto, waarop een liniaal op de kap ligt, bleek de kap vlakker te lopen dan in het model: 1,25 mm zakking bij de rand van de ring in plaats van 1,8. De eerste foto was schuin genomen. Na correctie voor het perspectief geven beide foto's dezelfde vorm.
- **Centreerrandje:** iets kleiner, van 41,9 naar 41,5. Het gat meet op de foto 42 à 42,5, dus zo past het zeker.
- **Zekerheid:** op ongeveer 0,2 mm na. Ter controle is er een [kartonnen mal op ware grootte](tekeningen/11-mal-kap-ware-grootte.pdf) om hem eerst te controleren.

![Kromming van de kap](afbeeldingen/foto-kromming-kap.jpg)

**De schakelaar**

- **Aanleiding:** de metalen schakelaar van versie 10 was niet veilig genoeg, omdat het stopcontact geen aarde heeft.
- **Eerst:** een kunststof drukknop van Lamplord, met wit knopje. Die paste, maar stak te ver uit en leek niet retro genoeg.
- **Daarna vergeleken:** drie schakelaars, bovenop en in de zijkant waar vroeger het langwerpige gat zat.
- **De zijkant viel af.** Dat was het mooist, zeker met de metalen schakelaar, maar de draden zitten er te krap.
- **Gekozen:** de zwarte drukschakelaar interBär van Conrad, bovenop. 250 V, 2 A, en genoeg ruimte voor de draden.
- **Meevaller:** hij heeft schroefklemmen, dus de losse lasverbinding van versie 10 vervalt. De bovenkant kon weer 2 mm lager.

![Schakelaars bovenop](geschiedenis/v11-schakelaars-boven.png)

![Schakelaars in de zijkant](geschiedenis/v11-schakelaars-zijkant.png)

![Hele lamp met alle schakelaars](geschiedenis/v11-schakelaars-hele-lamp.png)

**De kleur**

- Naast bakelietbruin is er nu een gebroken witte houder om te bekijken. Wit met de zwarte Conrad-knop is tot nu toe favoriet.

![Kleuren](geschiedenis/v11-houder-kleuren.png)

Later is de schakelaar van Conrad vervangen door de Q-Link, zie versie 12.

Meer in het [projectarchief](README.md#een-schakelaar-bovenop).

---

## Vanaf 23 december 2026: met Claude Code

### Versie 12: dikkere houder met koepeltje

![Houder versie 12](afbeeldingen/3d-houder-versie-12.png)

- **Aanleiding:** de eerste PLA-print (23 december 2026 nagemeten). De oren van de veerklem raakten elkaar bij het dichtknijpen, en de bovenkant was ruw.
- **Oorzaak:** de buitenmaten van de oude houder waren van foto's geschat en vielen tot 1,2 mm te klein uit. De print kwam daarbovenop nog 0,3 tot 0,8 mm te dun uit. De ruwe bovenkant had op het printbed gelegen.
- **Veranderd:** groeven naar 40, middenstuk naar 42, kraag breder en met de kromming van de kap mee. Bovenop zit weer een randje met een koepeltje, zoals bij de oude houder, met een plat rondje voor de moer. De binnenkant loopt schuin naar de schakelaar toe, zodat de houder met het schroefdraad onder geprint kan worden zonder ondersteuning binnenin.
- **Alleen bij de Q-Link:** de blokjes van de andere schakelaars zijn te groot voor het koepeltje. Daar is de bovenkant glad afgerond.
- **Fout onderweg:** tussen koepeltje en houder zat in het model eerst een spleet van minder dan 0,5 mm. Zichtbaar in de doorsnede, en hersteld voor het printen.
- **Gebleven:** het schroefdraad en de hoge ring; die passen.

![Samenstelling van versie 12](tekeningen/4-samenstelling.png)

**Beelden bijgewerkt op 24 december:** in het projectarchief stonden nog platen en tekeningen met de bruine houder, de vlakke bovenkant en de
schakelaar van Conrad. Die zijn opnieuw gemaakt uit het model van versie 12. De oude vergelijkingen staan hierboven, bij versie 11.

Alleen voor het beeld, de printdelen veranderen niet: de kap heeft een schuine, omgevouwen onderrand met een deuk en kale plekken in de verf, de kogel is 17 mm (gemeten) en de lamp kan aan de schaararm getekend worden (`toon_arm`).
De langste kant van de kap zit van de arm af.

**De arm in beweging:** eerst was de arm een vaste tekening met twee ruiten. Naar de foto's werden dat er vier, met een gebogen voorarm. Daarna kreeg
hij vier bewegingen: in en uit, omhoog en omlaag, links en rechts, en de lamp om de kogel. In de uiterste standen is gekeken of er iets botst;
daardoor gaat de schaar in het model niet helemaal dicht.

**Naar de echte foto's:** eerst was de arm 18 mm breed getekend. Van bovenaf was 7 mm gemeten, en even lagen de latten daarom naast elkaar. Op de
[foto's](../../fotos-lampfitting/1000074890.jpg) bleek dat niet te kloppen: de latten schuiven in elkaar. Uit twee foto's is de breedte teruggerekend: ongeveer 14 mm. Ook nieuw:
zwarte latten, open goten waar het snoer uit buigt, een kraagje achter de kogel en een groef in de kogel.

![De lamp beweegt](film/lamp-beweegt.gif)

## De weg van het snoer, drie keer veranderd

![Weg van het snoer als animatie](film/weg-van-het-snoer.gif)

![Weg van het snoer](geschiedenis/weg-van-het-snoer.png)

| Versie | Hoe het snoer liep | Wat eraan mankeerde |
|---|---|---|
| 6 | Recht naar buiten, met de kogel een kwartslag ernaast | De klem was verkeerd om getekend |
| 7a | Door een holle kogel | Was een aanname in het model, en werd afgewezen: het snoer zou eronderdoor gaan |
| 7b | Onder de kogel door, met het gat lager in de houder | Het gat zat te laag; in het echt zit het op de hoogte van de kogel |
| 7 | Slap achter de kogel langs, gat weer op de oude hoogte | Klopte bij nader inzien ook niet |
| 8 | Door de arm en de kogel, recht het gat in | Zo zit het echt |
| 9 | Gelijk aan 8, met een tweede trekontlasting in de fitting | – |

**Wat dit leert:** één foto van de gemonteerde lamp, met snoer en kogel in beeld, had deze omweg voorkomen. Gelukkig
kostte het alleen tekenwerk: de houder zelf bleef van versie 6 tot en met 8 gelijk, op het verworpen 7b na.

---

## Bewust weggelaten

| Wat | Waarom niet |
|---|---|
| Langwerpig gat in de houder | Niet nodig; één draadgat is genoeg en de houder blijft sterker |
| Het oude schroefdraad (39,8 × 2,1) | Niet te koop; modern E27-draad wel |
| Koppelstuk op de oude houder | De oude houder is zelf de zwakke plek |
| Sluitring plus mof | Alleen nodig bij een fitting met gladde rand. Staat nog in [fitting-met-rand](output/fitting-met-rand) |
| Schakelaar in de zijkant | Het mooist, maar te krap voor de draden |
| Metalen tuimelschakelaar | Je raakt metaal aan terwijl de lamp geen aarde heeft |
| Nokje tegen draaien | De lamp moet juist vrij kunnen draaien, en het snoer heeft genoeg speling |

---

## Fouten en hoe ze aan het licht kwamen

| Fout | Ontdekt door | Gevolg als het niet was gezien |
|---|---|---|
| Kern van het E27-draad 36,6 in plaats van 37,9 | Maattekening van een fitting | Ring en koppelstuk lopen vast |
| Oud en modern draad leken hetzelfde | Proef met echte ringen | Ring past niet op de houder |
| Gladde rand naast het draad over het hoofd gezien | Foto van dichtbij | Ring kan niet over de fitting |
| Draad van Ø 42 te dik voor het gat in de kap | Foto's van de kap | Houder gaat niet door de kap |
| Gat in de kap eerst op 41 geschat, het is 42,5 | Opnieuw gemeten | Kap kan schuiven |
| Groef van 4,2 voor strips van 5 | Foto's van de veerklem | Klem valt niet in de groef |
| Veerklem een kwartslag verkeerd | Vergelijken met de echte lamp | Verkeerd beeld van de ophanging |
| Kap als vlak getekend | Vergelijken met de echte lamp | Ring drukt op de schouder in plaats van rond het gat |
| Weg van het snoer verkeerd begrepen | Lamp weer gemonteerd | Alleen verkeerde tekeningen |
| Metalen schroefhuls in de fitting | Foto's van een aansluitblokje | Alleen een verkeerde tekening |
| Kap te rond getekend, door een schuin genomen foto | Nieuwe foto met liniaal op de kap | Ring drukt alleen bij het gat |
| Oude ring op het restje draad leek genoeg | Lamp weer gemonteerd | Kap te los |

Opvallend: bijna elke fout kwam uit door **een echt onderdeel of een nieuwe foto**, niet door langer te rekenen.

---

## Lessen

**Meten**
- Foto's zijn goed voor de vorm, een schuifmaat voor alles wat moet passen.
- Meet de spoed over meerdere windingen en deel door het aantal.
- Meet je een vorm van een foto, neem die dan recht van opzij, met een liniaal in beeld. Schuin genomen lijkt een kap ronder.
- Schrijf bij elke maat waar hij vandaan komt. Dan weet je later welke je nog moet controleren.

**Ontwerpen**
- Leg eerst álle onderdelen op tafel: kap, klem, kogel, snoer en fitting. De kap en de klem kwamen laat en veranderden het ontwerp.
- Fotografeer de lamp ook **gemonteerd**, voordat je hem uit elkaar haalt.
- Een ander onderdeel kopen kan slimmer zijn dan eromheen ontwerpen. Dat gold voor de fitting én voor de trekontlaster.
- Vraag hoe iets gebruikt wordt. Het nokje tegen draaien leek handig, tot bleek dat de lamp juist moet draaien.

**Werken met een 3D-model**
- Een model dat klopt, is nog geen bewijs. Het rekent foutloos door met een verkeerde aanname.
- Laat alle onderdelen tegelijk zien. Botsingen vallen dan op vóór het printen.
- Geef elk onderdeel een eigen kleur. Twee zwarte delen naast elkaar zijn niet te onderscheiden.
- Bewaar ook wat je verwerpt. Het afgewezen idee van 7a bleek later het juiste.

**Afronden**
- Test een noodoplossing op de plek waar hij moet werken. Op tafel leek de oude ring stevig genoeg.
- Print eerst een proefstukje van alleen de passing.

---

## De werkomgeving

- OpenSCAD bijgewerkt van 2021.01 naar **2026.11-RC1** en gekoppeld aan de map `libraries` in deze repo, met `OPENSCADPATH`.
- Een eerste eigen module gemaakt (`libraries/mylib/blok.scad`) en de bibliotheek MCAD toegevoegd.
- Een OpenSCAD-skill voor Claude in deze repo gezet en aangepast voor Windows.
- `openscad-mcp` bekeken en goedgekeurd, maar niet geïnstalleerd: de download gaf steeds een beschadigd antwoord.
- Het project op 13 december openbaar op GitHub gezet, met licentie CC BY 4.0.

---

## Oude bestanden

| Bestand | Versie |
|---|---|
| [oud/lampfitting.scad](oud/lampfitting.scad) | 4 (met het oude draad nog als keuze) |
| [oud/koppelstuk.scad](oud/koppelstuk.scad) | zijspoor koppelstuk |
| [oud/schroefmof.scad](oud/schroefmof.scad) | 5 |
| [oud/lamp-compleet-v6.scad](oud/lamp-compleet-v6.scad) | 6 |
| [oud/lamp-compleet-v7.scad](oud/lamp-compleet-v7.scad) | 7 |
| [oud/lamp-compleet-v8.scad](oud/lamp-compleet-v8.scad) | 8 |
| [oud/lamp-compleet-v9.scad](oud/lamp-compleet-v9.scad) | 9 |
| [oud/lamp-compleet-v10.scad](oud/lamp-compleet-v10.scad) | 10 |
| [oud/lamp-compleet-v11.scad](oud/lamp-compleet-v11.scad) | 11 |
| [lamp-compleet.scad](lamp-compleet.scad) | **12, de huidige** |

De printbestanden van versie 4, het koppelstuk voor E14 en versie 5 staan in [output/oud](output/oud). Print die niet meer.
