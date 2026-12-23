# lampfitting-cad

Een oude lamp met een afgebroken bakelieten houder weer bruikbaar maken met een moderne E27-fitting.
3D-ontwerp in [OpenSCAD](https://openscad.org/) (versie 2026.11-RC1), sinds 23 december 2026 uitgewerkt met Claude Code. Nu bij **versie 12**. Met alle maten, bouwtekeningen, foto's en stappen.

![De lamp in 3D](models/lampfitting/afbeeldingen/3d-doorsnede.png)

![De lamp aan zijn arm in beweging](models/lampfitting/film/lamp-beweegt.gif)

**[Lees het volledige projectarchief](models/lampfitting/README.md)** · **[Wat is er veranderd](CHANGELOG.md)** · **[Bekijk de versiegeschiedenis](models/lampfitting/VERSIEGESCHIEDENIS.md)** · **[Prints mooi afwerken](models/lampfitting/NABEWERKING.md)** · **[Bekijk de film](models/lampfitting/film/ontwerp-van-de-lamp.mp4)**

![De lamp opgebouwd](models/lampfitting/film/opbouw.gif)

> Op 16 december 2026 zijn de houder en de hoge ring voor het eerst geprint ([foto en film](models/lampfitting/README.md#eerste-print-16-december-2026)). De ring en het schroefdraad passen. De houder is daarna dikker gemaakt (versie 12) en wacht op een tweede proefprint. Als hele lamp is het ontwerp nog niet getest.
> Werk je met 230 V, laat de aansluiting en de dubbele isolatie dan beoordelen door iemand met verstand van elektra. Deze lamp heeft geen aarde.
>
> **Verder waar je gebleven was?** Zie de [actielijst](models/lampfitting/README.md#actielijst) en [Veilig aansluiten](models/lampfitting/README.md#veilig-aansluiten-230-v).

## Ontwerpen

| Ontwerp | Wat |
|---|---|
| [**Lampfitting**](models/lampfitting/README.md) | Nieuwe houder voor een oude lamp, passend op een moderne E27-fitting. Volledig archief met alle maten, bouwtekeningen, 3D-beelden, stappen en bronnen. |

## Mappen

| Map | Inhoud |
|---|---|
| `models/` | Ontwerpen |
| `libraries/mylib/` | Eigen herbruikbare modules |
| `libraries/MCAD/` | Bibliotheek van [openscad/MCAD](https://github.com/openscad/MCAD), niet aanpassen |
| `fotos-lampfitting/` | Originele foto's van de lamp |
| `CHANGELOG.md` | Kort logboek van alle wijzigingen |
| `CLAUDE.md` | Uitleg en afspraken voor werken met Claude |
| `.claude/skills/openscad/` | Claude-skill voor OpenSCAD, alleen voor dit repo |

## Instellen op een andere computer

Haal de repo op, inclusief de bibliotheek MCAD:

```powershell
git clone --recurse-submodules https://github.com/ookgezellig/lampfitting-cad.git
```

Laat OpenSCAD de map `libraries` vinden en start het programma daarna opnieuw. Pas het pad zo nodig aan:

```powershell
[Environment]::SetEnvironmentVariable('OPENSCADPATH', 'C:\pad\naar\lampfitting-cad\libraries', 'User')
```

## Licentie

© 2026 ookgezellig. Ontwerpen, tekeningen, foto's en teksten vallen onder
[Creative Commons Naamsvermelding 4.0 Internationaal (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/deed.nl).
Je mag ze gebruiken, aanpassen en delen, ook commercieel, als je de maker noemt, bijvoorbeeld zo:

> "lampfitting-cad" door ookgezellig, https://github.com/ookgezellig/lampfitting-cad, CC BY 4.0

De volledige tekst staat in [LICENSE](LICENSE). Dit geldt **niet** voor werk van anderen in deze repo:

| Onderdeel | Maker en licentie |
|---|---|
| `models/lampfitting/bronnen/` | Schermafbeeldingen van websites, rechten bij de [genoemde sites](models/lampfitting/bronnen/README.md) |
| `libraries/MCAD/` (submodule) | [openscad/MCAD](https://github.com/openscad/MCAD), zie de licenties daar |
| `.claude/skills/openscad/` | [andreahaku/openscad_claude_skill](https://github.com/andreahaku/openscad_claude_skill), MIT volgens de README, aangepast voor Windows |
