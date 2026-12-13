# Lampfitting: projectarchief

Nieuwe houder voor een oude lamp met metalen kap, zodat er een moderne E27-fitting in past.
Ontworpen in OpenSCAD op 13 december 2026.

![De hele lamp in 3D](afbeeldingen/3d-hele-lamp.png)

> **Status.** Het probleem is uiteindelijk met een **andere oplossing** verholpen (hieronder nog in te vullen).
> Het ontwerp in deze map is af en klopt in het 3D-model, maar is voor zover hier bekend **niet geprint en niet in
> het echt getest**. Wat nog openstond, staat bij [Nog te controleren](#nog-te-controleren).
>
> *Gekozen oplossing: … (vul hier aan wat het geworden is)*

**Inhoud**
[Het probleem](#het-probleem) ·
[Het eindontwerp](#het-eindontwerp) ·
[Alle maten](#alle-maten) ·
[Bouwtekeningen](#bouwtekeningen) ·
[3D-beelden](#3d-beelden) ·
[Printen en monteren](#printen-en-monteren) ·
[Nog te controleren](#nog-te-controleren) ·
[Verslag](#verslag-van-de-stappen) ·
[Geleerd](#wat-we-geleerd-hebben) ·
[Websites](#websites) ·
[Bestanden](#bestanden) ·
[Verdergaan](#later-verdergaan)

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
| Veerklem | Twee strips die in de groeven van de houder vallen. Tussen de twee kommetjes zit de kogel van de armatuur; twee schroefjes klemmen dat vast. Zo hangt de lamp. |
| E27-fitting | Het elektrische deel, waar de lamp in draait. |

---

## Het eindontwerp

Drie delen om te printen, plus een kant-en-klare fitting. De **hoge ring** klemt de kap vast én houdt de fitting vast.

![Doorsnede met legenda](afbeeldingen/3d-doorsnede.png)

| Onderdeel | Herkomst | Bestand |
|---|---|---|
| Houder | printen | [lamp-houder.stl](output/lamp-houder.stl) |
| Hoge ring | printen | [lamp-hogering.stl](output/lamp-hogering.stl) |
| Trekontlasting, 2 helften | printen | [lamp-trekontlasting.stl](output/lamp-trekontlasting.stl) |
| 2 boutjes M3 × 14 met moer (kop max. Ø 6 × 3 mm) | kopen | – |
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
| Groef 1 | Ø 38,8, van 5,65 tot 11,65 | Ø F, breedte S |
| Middenstuk | Ø 40,8, van 11,65 tot 30,6 | Ø F, breedte S |
| Groef 2 | Ø 39,4, van 30,6 tot 36,6 | Ø F, breedte S |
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
| Vlak deel rond het gat | tot ± Ø 46 | F |
| Schouder: zakt ten opzichte van het gat | ± 0,6 bij Ø 50, ± 2 bij Ø 60, ± 7,5 bij Ø 80 | F |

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
| Kommetje | ± Ø 16,5, ± 3 tot 4,5 diep | F |
| Kogel van de armatuur | ± Ø 20 | ? |
| Stand op de houder | kogel recht voor het kabelgat | opgegeven |
| Midden van het kommetje tot de as van de houder | ± 35 | F |
| Ruimte tussen houder en kogel | ± 4,6 | F, hangt af van de kogel |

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

E14, ter vergelijking: draad 28 × 2, lengte ± 53, schroefring ± Ø 35 (leveranciersgegevens en productfoto).

### Nieuwe onderdelen

| Onderdeel | Maten (O) |
|---|---|
| **Houder** | Buitenkant en groeven als de oude. Draad Ø 39,4 × 2,5, 16 hoog, diepte 0,85. Centreerrandje Ø 41,9 × 1,2. Boring Ø 35,2, 68,8 diep, bolle bodem van 2,4. Totaal 71,2 hoog. Eén kabelgat Ø 10. |
| **Hoge ring** | Ø 50 buiten, recht en glad, 30 hoog. De kant tegen de kap is vlak tot Ø 45 en loopt daarna 0,8 af, mee met de schouder van de kap. Doorlopend binnendraad: kleinste gat Ø 38,4, grootste Ø 40,1, spoed 2,5. Speling 0,5 ten opzichte van Ø 39,6. |
| **Trekontlasting** | 2 helften van 23 × 15,2 × 8, voor een snoer van Ø 4. 2 × M3 × 14, hart op hart 15,6. |

Kleinste wanddiktes van de houder: 1,25 achter het draad, 1,8 in groef 1 en 2,1 in groef 2.

---

## Bouwtekeningen

De doorsneden komen rechtstreeks uit het 3D-model. Elke tekening is er ook als SVG, om scherp te vergroten of af te drukken.

### 1. Houder
[SVG](tekeningen/1-houder.svg)

![Tekening houder](tekeningen/1-houder.png)

### 2. Hoge ring
[SVG](tekeningen/2-hoge-ring.svg)

![Tekening hoge ring](tekeningen/2-hoge-ring.png)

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

---

## 3D-beelden

| Onderdelen uit elkaar | De printdelen |
|---|---|
| ![Onderdelen los](afbeeldingen/3d-onderdelen-los.png) | ![Printdelen](afbeeldingen/3d-printdelen.png) |

| Trekontlasting | Veerklem met kogel |
|---|---|
| ![Trekontlasting](afbeeldingen/3d-trekontlasting.png) | ![Veerklem](afbeeldingen/3d-veerklem.png) |

### Welke maat zit waar?

Voorbeeld van de labels in het model, hier de groep *Maten - houder*. De namen zijn dezelfde als in de Customizer.

![Maten van de houder](afbeeldingen/3d-maten-houder.png)

---

## Printen en monteren

**Materiaal:** PETG of ASA, liever nog een hittebestendig en vlamvertragend materiaal. **Geen PLA**, dat wordt zacht door warmte.

| Bestand | Let op |
|---|---|
| `lamp-proefset.stl` | Als eerste. Het kraagje hoort in het gat van de kap te vallen, het ringetje op de fitting te draaien. |
| `lamp-houder.stl` | Ondersteuning onder de kraag. Massief (100%, minstens 4 wandlijnen): de hele lamp hangt eraan. |
| `lamp-hogering.stl` | Geen ondersteuning. De schuine kant ligt boven; die komt straks tegen de kap. |
| `lamp-trekontlasting.stl` | Geen ondersteuning. Bevat beide helften. |

**In elkaar zetten**
1. Steek het draad van de houder van buiten door het gat in de kap.
2. Steek de kabel door het ronde gat van de houder en door de kap naar buiten.
3. Schroef de trekontlasting om de **buitenmantel** en sluit de fitting aan.
4. Draai de hoge ring ver op de fitting, met de **schuine kant naar de kap**.
5. Zet de fitting tegen de houder, houd hem stil en draai **alleen de ring** naar de houder toe, tot de kap klemt. Zo verdraait de kabel niet.
6. Draai de schroefring van de fitting er als borging tegenaan.
7. Leg de veerklem in de groeven, met de kogel recht voor het kabelgat en tussen de kommetjes, en draai de schroefjes niet harder aan dan nodig. Het snoer loopt slap achter de kogel langs; zorg dat het niet klem zit als je de lamp beweegt.

**Veiligheid (230 V)**
- De fitting met CE-markering moet de stroom isoleren, niet de geprinte delen.
- Kap en veerklem zijn van metaal. Een kunststof fitting heeft meestal geen aardaansluiting: laat aarding en bedrading beoordelen door iemand met verstand van elektra.
- Gebruik een ledlamp. In het model past een lamp tot ongeveer 85 mm lang binnen de kap.

---

## Nog te controleren

Dit stond nog open toen het project stopte.

| Wat | In het model | Grens |
|---|---|---|
| Bolle kant van de Bailey-fitting | ± 33 | hoogstens 34,7 |
| Draad van de Bailey-fitting | Ø 39,6 × 2,5 | proefringetje moet soepel draaien |
| Dikte van het snoer | 4 | hoogstens ± 4,4, anders past het niet achter de kogel. Meet na en pas `kabel_d` aan vóór je de trekontlasting print |
| Schouder van de kap, aan de binnenkant | nagetekend van een foto | loopt hij steiler af, dan komt de ring iets lager uit; maak `hoog_schuin` dan groter |
| Kogel van de armatuur | ± Ø 20 | nameten; bepaalt de ruimte voor het snoer |
| Aarding | – | laten beoordelen |

---

## Verslag van de stappen

Een samenvatting van het gesprek, niet de letterlijke tekst.

### A. Werkomgeving
1. Repo gekoppeld aan OpenSCAD: de omgevingsvariabele `OPENSCADPATH` wijst naar de map `libraries` in dit repo.
2. OpenSCAD bijgewerkt van 2021.01 naar **2026.11-RC1**.
3. Eerste eigen module gemaakt (`libraries/mylib/blok.scad`) met een voorbeeldontwerp, en MCAD toegevoegd.
4. Claude-skill voor OpenSCAD alleen in dit repo gezet (`.claude/skills/openscad`) en aangepast voor Windows.
5. `openscad-mcp` bekeken en goedgekeurd. De installatie is **niet afgemaakt**, omdat PyPI steeds een beschadigd antwoord gaf.

### B. Van foto's naar eerste model
6. Veertien foto's met ruitjespapier en linialen nagemeten. De camera is geijkt op de ruitjes, omdat voorwerpen boven het papier te groot lijken.
7. Versie 1: houder met langer draad plus nieuwe ring.
8. Nagemeten met de schuifmaat: draad 39,8, spoed 2,1, ring 39,0, boring 35,2, diepte 62,8. Versie 2, met dichte bolle bodem.

### C. Zoeken naar een moderne oplossing
9. Wens: moderne standaardmaten. Het moderne E27-draad bleek een spoed van **2,5** te hebben.
10. Koppelstukken bedacht voor E14 en E27, zodat de oude houder kon blijven.
11. Proef met echte ringen: een moderne ring is te krap op de oude houder, de oude ring zit los op modern draad. Dat bewees dat het **twee verschillende draden** zijn.
12. Maattekening van een E27-fitting gevonden. Daaruit bleek dat de kern 37,9 is; tot dan rekende het model met 36,6, wat was vastgelopen.

| Witte ring past niet op de oude houder | Wit draad tegen oud draad |
|---|---|
| ![Te krap](afbeeldingen/foto-witte-ring-te-krap.jpg) | ![Wit op oud](afbeeldingen/foto-wit-op-oud-met-sleuf.jpg) |

### D. Nieuwe houder met schroefmof
13. Idee: nieuwe houder met modern draad, en één hoge rechte ring over houder en fitting.
14. Probleem: de witte fitting heeft een **gladde rand** naast het draad, even dik als het draad. Een doorlopende ring kan daar niet overheen. Tussenoplossing: dikker draad (Ø 42) op de houder.
15. De foto's van de lampenkap erbij. Het gat leek eerst ongeveer 41 mm, en dan had het draad van Ø 42 er niet doorheen gepast. Later bleek het gat 42,5 mm.
16. **Doorbraak:** de Bailey-fitting heeft draad dat helemaal doorloopt. Daarmee kon het terug naar het simpele idee: één hoge ring met overal hetzelfde draad.

| Gat van de kap meten | Kap van binnen met de oude ring |
|---|---|
| ![Schuifmaat op de kap](afbeeldingen/foto-gat-in-kap-schuifmaat.jpg) | ![Binnenkant](afbeeldingen/foto-kap-binnenkant.jpg) |

### E. Afwerking
17. Trekontlasting ontworpen: twee helften met twee boutjes, los in de houder achter het kabelgat.
18. Gat van 42,5 mm en metaaldikte van 2 mm verwerkt. Centreerrandje toegevoegd, zodat de kap niet schuift.
19. Langwerpig gat weggelaten; één kabelgat is genoeg.
20. Veerklem toegevoegd. Groef 2 was in het model 4,2 mm en te smal voor de strips van 5 mm. Beide groeven zijn nu 6 mm, wat klopt met de oude houder.
21. Laatste controle met de schuifmaat: groeven 6, tussenstuk 19, strips 29,8. Alles paste in het model.
22. Het probleem is daarna met een andere oplossing verholpen.
23. Achteraf verbeterd (versie 7):
    - De veerklem stond in het model een kwartslag verkeerd, zoals hij toevallig op de foto lag. De kogel zit in het echt recht voor het kabelgat, op dezelfde hoogte.
    - Het snoer is dun en slap en loopt achter de kogel langs. De kogel bleek op de foto's verder van de houder te zitten dan gedacht (35 in plaats van 31,8 vanaf de as).
    - De kap is alleen rond het gat vlak en heeft daarna ronde schouders. De hoge ring is daarop afgeschuind.
    - Het model kan nu de namen en maten uit de Customizer in de doorsnede tonen.

### Versies

| Bestand | Wat het was | Waarom vervangen |
|---|---|---|
| [oud/lampfitting.scad](oud/lampfitting.scad) | Kopie van de oude houder en ring, later met modern draad | Geen plek voor een complete fitting |
| [oud/koppelstuk.scad](oud/koppelstuk.scad) | Koppelstuk op de oude houder, voor E14 of E27 | De E27-versie loopt vast op de gladde rand |
| [oud/schroefmof.scad](oud/schroefmof.scad) | Houder met draad Ø 42 en schroefmof | Draad te dik voor het gat in de kap |
| [lamp-compleet.scad](lamp-compleet.scad) | **Eindversie (7)** | – |

De bijbehorende beelden staan in [previews/oud](previews/oud).

---

## Wat we geleerd hebben

- **Meet met de schuifmaat wat moet passen.** Foto's zijn goed voor de vorm, maar zitten er al snel 0,5 mm naast.
- **Schroefdraad is meer dan een diameter.** 39,8 en 39,6 lijken gelijk, maar met spoed 2,1 tegen 2,5 past het niet.
- **Meet de spoed over meerdere windingen** en deel door het aantal. Dat is veel nauwkeuriger dan één winding.
- **Let op wat je meet.** De buitenkant van een randje is een andere maat dan het gat zelf.
- **Laat alle onderdelen zien voordat je ontwerpt.** De kap en de veerklem leverden pas laat maten op die het ontwerp veranderden.
- **Een andere fitting kopen was simpeler** dan om de gladde rand heen ontwerpen.
- **Print eerst een proefstukje** van alleen de passing, niet meteen het hele onderdeel.
- **OpenSCAD:** maten bovenaan als variabelen, F5 voor een snelle blik, F6 en F7 voor de STL, rechtermuisknop om te verschuiven.

---

## Websites

### Door jou aangedragen

| Website | Waarvoor |
|---|---|
| [lampenkapmaterialen.nl: fitting wit met buitendraad E27](https://lampenkapmaterialen.nl/fitting-wit-met-buitendraad-e27/) | Moderne fitting (Arditi) als voorbeeld; noemt zelf geen maten |
| [bol.com: fitting E14 zwart met schroefdraad](https://www.bol.com/nl/nl/p/fitting-e14-zwart-met-schroefdraad/9200000065988144/) | Aanleiding voor het koppelstuk |
| [bol.com: fitting schroefdraad E27 zwart](https://www.bol.com/nl/nl/p/fitting-schroefdraad-e27-zwart/9200000065988154/) | E27-versie van het koppelstuk |
| [amazon.nl: hoge schroefring E27 zwart](https://www.amazon.nl/Hoge-schroefring-E27-kunststof-zwart/dp/B093HCF5DD) | Inspiratie voor de hoge ring (kon Claude niet openen) |
| [elektramat.nl: Bailey lamphouder E27 141122](https://www.elektramat.nl/bailey-lamphouder-e27-buitendraad-met-schroefring-141122/) | **De gekozen fitting in dit ontwerp**, met doorlopend draad |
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
├── lamp-compleet.scad      eindversie, alle maten bovenaan instelbaar
├── lampenkap-notities.md   losse notities over de kap
├── tekeningen/             bouwtekeningen met maten (PNG en SVG)
├── afbeeldingen/           3D-beelden en verkleinde foto's
├── output/                 printbestanden (STL)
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
3. Pas bovenaan een maat aan en druk weer op **F5**. Past iets niet meer bij elkaar, dan geeft het bestand een melding.
4. Kies een van de onderdelen met `PRINT`, druk op **F6** en dan **F7** om een nieuwe STL te maken.

De handigste instellingen:

| Variabele | Betekenis | Nu |
|---|---|---|
| `speling` | Ruimte tussen de draden; te strak = groter | 0,5 |
| `houder_d` | Draad op de houder | 39,4 |
| `wit_d` | Draad van de gekochte fitting | 39,6 |
| `kap_gat`, `kap_staal` | Gat en dikte van de kap | 42,5 en 2 |
| `hoog_d`, `hoog_h` | Hoge ring | 50 en 30 |
| `kabel_d` | Dikte van het snoer | 4 |
| `hoog_vlak_d`, `hoog_schuin` | Vlak deel en afschuining van de ring | 45 en 0,8 |
| `labels`, `label_grootte` | Namen en maten in de doorsnede | onderdelen en 4 |
| `groef_b` | Breedte van de groeven | 6 |
| `sleuf` | Langwerpig gat terugzetten | uit |
| `type_fitting` | `doorlopend` (Bailey) of `rand` (witte fitting) | `doorlopend` |

---

Licentie: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.nl), © 2026 ookgezellig. Zie de [hoofdpagina](../../README.md#licentie).
