# CLAUDE.md

Uitleg voor Claude (en voor wie hier voor het eerst werkt). Lees daarna [models/lampfitting/README.md](models/lampfitting/README.md).

## Waar gaat dit over

Een oude wandlamp met een metalen kap krijgt een nieuwe, geprinte houder, zodat er een moderne E27-fitting in past.
Alles wordt getekend in OpenSCAD. De gebruiker is beginner in OpenSCAD, meet met een schuifmaat en houdt van plaatjes.

- Schrijf in het **Nederlands**, in gewone taal. Alle maten zijn in **millimeters**.
- Leg uit wat een wijziging in het echt betekent, niet alleen in code.

**Twee perioden.** Vóór 23 december 2026 is er vooral met OpenSCAD gewerkt (versie 1 tot en met 11). Vanaf 23 december gaat het verder met
Claude Code: versie 12 is het nieuwe prototype, met een gebroken witte houder, een afgeplat koepeltje en de zwarte Q-Link-schakelaar.

## Belangrijkste bestanden

| Bestand | Wat |
|---|---|
| `models/lampfitting/lamp-compleet.scad` | Het hele ontwerp. Maten staan bovenaan, instelbaar in de Customizer |
| `models/lampfitting/lamp-compleet.json` | Voorinstellingen van de Customizer |
| `models/lampfitting/README.md` | Projectarchief: actielijst, maten, monteren, veiligheid |
| `models/lampfitting/VERSIEGESCHIEDENIS.md` | Uitgebreid verhaal per versie |
| `CHANGELOG.md` | Korte lijst van wijzigingen |
| `models/lampfitting/NABEWERKING.md` | Prints glad maken en afwerken |
| `models/lampfitting/afbeeldingen/` en `tekeningen/` | Beelden en bouwtekeningen van de **huidige** versie |
| `models/lampfitting/geschiedenis/` | Beelden van oudere versies, met het versienummer in de naam |
| `models/lampfitting/output/` | Printbestanden (STL) |
| `models/lampfitting/bestaand/` | Losse delen van de muurbeugel, alleen voor het beeld |
| `models/lampfitting/oud/` | Eerdere versies. Niet aanpassen |
| `fotos-lampfitting/` | Originele foto's. Niet bewerken of verkleinen |

## Wat vaststaat

- **De hoge ring is definitief.** Hij is geprint, nagemeten en past. Verander `lamp-hogering.stl` niet.
- **Het schroefdraad van de houder past.** Laat het zo.
- De schakelaar is de gekochte Q-Link 54.210.54. De interBär van Conrad was een eerdere keuze.
- De houder (versie 12) wacht op een tweede proefprint in PLA, met het **schroefdraad onder**.
- Eindkleur: oud gebroken wit (`#e0d5b8`). Eindmateriaal: hittebestendig en vlamvertragend (UL94 V-0). PLA is alleen voor proefprints.
- De kap, de veerklem, de fitting en de schaararm bestaan al. Die staan alleen in het model voor het beeld en worden **niet geprint**.

## Hoe zeker is een maat

`[S]` schuifmaat · `[F]` uit foto's geschat · `[T]` maattekening E27 · `[W]` webwinkel · `[?]` nameten.
Zet zo'n letter bij elke nieuwe maat. Vraag liever om een meting dan dat je gokt.

## Werken met OpenSCAD

Versie 2026.11-RC1. De map `libraries` moet in `OPENSCADPATH` staan. Voorbeelden vanuit `models/lampfitting`:

```powershell
& "C:\Program Files\OpenSCAD\openscad.com" -o test.stl --export-format binstl -D 'onderdeel=\"houder\"' lamp-compleet.scad
```

- De meldingen over Fontconfig zijn onschuldig. Een `WARNING` of `ERROR` is dat niet.
- `onderdeel` = `beweging` is de lamp aan de arm in beweging (*View > Animate*, FPS 20, Steps 240).
- Standen van de arm: `arm_open`, `arm_kantel`, `arm_zwenk`, `lamp_kantel` en `lamp_draai`, met `toon_arm` aan.

**Na elke wijziging:**
1. Exporteer de houder en de hoge ring en vergelijk ze met de bestanden in `output/`. Bij een wijziging die alleen het beeld raakt, moeten ze gelijk blijven.
2. Verandert er wel een printdeel, maak dan alle STL's in `output/` opnieuw.
3. Bekijk een doorsnede: dunne wanden en spleten zie je van buiten niet.
4. Ziet het ontwerp er anders uit, maak dan **alle** beelden, tekeningen en de filmpjes `opbouw` en `rondom` opnieuw. Zet een oud beeld dat bij het verhaal hoort in `geschiedenis/`.
5. Werk de README, de versiegeschiedenis en `CHANGELOG.md` bij.

## Veiligheid

Dit is een lamp op 230 V, met metalen delen en **zonder randaarde**.
- Noem het ontwerp nooit veilig of goedgekeurd. Verwijs naar een elektricien.
- Alleen ledlampen.
- Zeg eerlijk wat alleen in het model is getest en wat in het echt.

## Git

- De repo is openbaar: zet er geen persoonlijke gegevens in.
- Commit en push alleen als de gebruiker erom vraagt. Schrijf commitberichten in het Nederlands.
- `libraries/MCAD` is een submodule van iemand anders. Niet aanpassen.
