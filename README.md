# lampfitting-cad

Een oude lamp met een afgebroken bakelieten houder weer bruikbaar maken met een moderne E27-fitting.
3D-ontwerp in [OpenSCAD](https://openscad.org/) (versie 2026.11-RC1), met alle maten, bouwtekeningen, foto's en stappen.

![De lamp in 3D](models/lampfitting/afbeeldingen/3d-doorsnede.png)

**[Lees het volledige projectarchief](models/lampfitting/README.md)**

> Het ontwerp klopt in het 3D-model, maar is voor zover bekend niet geprint en niet in het echt getest.
> Werk je met 230 V, laat de aansluiting en aarding dan beoordelen door iemand met verstand van elektra.

## Ontwerpen

| Ontwerp | Wat |
|---|---|
| [**Lampfitting**](models/lampfitting/README.md) | Nieuwe houder voor een oude lamp, passend op een moderne E27-fitting. Volledig archief met alle maten, bouwtekeningen, 3D-beelden, stappen en bronnen. |
| [Voorbeeld](models/voorbeeld.scad) | Eenvoudig blok met een eigen module |

## Mappen

| Map | Inhoud |
|---|---|
| `models/` | Ontwerpen |
| `libraries/mylib/` | Eigen herbruikbare modules |
| `libraries/MCAD/` | Bibliotheek van [openscad/MCAD](https://github.com/openscad/MCAD), niet aanpassen |
| `fotos-lampfitting/` | Originele foto's van de lamp |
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
