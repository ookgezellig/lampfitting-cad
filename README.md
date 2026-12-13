# OpenSCAD

Eigen 3D-ontwerpen, gemaakt met [OpenSCAD](https://openscad.org/) (versie 2026.11-RC1).

## Projecten

| Project | Wat |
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

Laat OpenSCAD de map `libraries` vinden en start het programma daarna opnieuw. Pas het pad zo nodig aan:

```powershell
[Environment]::SetEnvironmentVariable('OPENSCADPATH', 'C:\pad\naar\openscad\libraries', 'User')
```
