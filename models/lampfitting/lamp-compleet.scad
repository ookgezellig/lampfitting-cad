// ============================================================
// Complete lamp: houder + hoge ring + trekontlasting (printen), fitting + trekontlaster (kopen)
// voor de bestaande lampenkap en een moderne E27-fitting
// Versie 12: houder dikker (nagemeten), kraag breder, randje met koepeltje, en zonder ondersteuning binnenin te printen.
// Versie 11: de hoge ring heeft een bredere voet, die de kromming van de kap volgt.
//           Boven in de houder kies je een schakelaar: zie "schakelaar" hieronder.
//           Zonder schakelaar? Zet "schakelaar" op "geen": dan is de houder gelijk aan versie 9.
//           Alle versies: VERSIEGESCHIEDENIS.md
//
// Standaard: fitting met doorlopend draad, zoals Bailey 141122
//  1. Steek het draad van de HOUDER van buiten door het gat in de kap.
//  2. Voer het snoer dat uit de kogel komt door het gat van de houder en door de kap.
//     Schroef de TREKONTLASTING erop en schuif de TREKONTLASTER erover. Sluit de
//     fitting aan, draai de trekontlaster erin en zet het schroefje vast.
//  3. Draai de HOGE RING ver op de fitting.
//  4. Zet de fitting tegen de houder, houd hem stil en draai alleen de ring
//     naar de houder toe, tot hij de kap vastklemt. De kabel draait niet mee.
//  5. Draai de schroefring van de fitting er als contramoer tegenaan.
//
// Fitting met gladde rand (de witte): kies type_fitting "rand". Dan heb je
// een sluitring en een mof nodig in plaats van de hoge ring.
//
// Alle draden hebben de moderne spoed van 2.5 mm.
//   [S] = schuifmaat  [F] = uit foto's  [T] = maattekening E27  [W] = webwinkel
// F5 = voorbeeld, F6 = definitief, F7 = STL opslaan.
// ============================================================

/* [Wat wil je zien?] */
onderdeel = "doorsnede"; // [doorsnede:Doorsnede van de hele lamp, gemonteerd:Hele lamp van buiten, los:Onderdelen uit elkaar, opbouw:Opbouw stap voor stap (animatie - View Animate), beweging:Lamp aan de arm in beweging (animatie - View Animate), klem_detail:Geprinte trekontlasting van dichtbij, trek_detail:Fitting met gekochte trekontlaster, blok_detail:Aansluitblokje met draden, houder:PRINT - houder, hogering:PRINT - hoge ring, trekontlasting:PRINT - trekontlasting, proefset:PRINT - proefstukjes, proeftop:PRINT - proefstukje van alleen de bovenkant met schakelaargat, sluitring:PRINT - sluitring (alleen fitting met rand), mof:PRINT - mof (alleen fitting met rand)]
// Kies hier welke namen en maten je in de doorsnede ziet. Kijk recht van voren: menu View, Front
labels = "onderdelen"; // [geen:Geen labels, onderdelen:Namen van de onderdelen, kap:Maten - lampenkap, hogering:Maten - hoge ring, draad:Maten - E27-fitting en schroefdraad, houder:Maten - houder, veerklem:Maten - veerklem, kabel:Maten - trekontlaster en snoer, rand:Maten - sluitring en mof (fitting met gladde rand)]
label_grootte = 4;   // hoogte van de letters
raster = true;       // ruitjes van 10 x 10 mm met getallen in millimeters; alleen bij F5, nooit in de STL
houder_kleur = "wit"; // [wit:Oud gebroken wit zoals de binnenkant van de kap, bakeliet:Donkerbruin zoals het oude bakeliet]
type_fitting = "doorlopend"; // [doorlopend:Draad loopt door tot boven (Bailey 141122), rand:Gladde rand naast het draad (witte fitting)]

/* [Lampenkap (dummy, niet printen)] */
kap_gat     = 42.5;  // [S] binnenmaat van het gat
kap_rand_d  = 44;    // [S] buitenkant van het opstaande randje
kap_rand_h  = 0;     // extra hoogte als het randje boven de kap uitsteekt
kap_staal   = 2;     // [S] dikte van het metaal bij het gat
kap_hoogte  = 120;   // [S] totale hoogte, ongeveer
kap_onder_d = 135;   // [F] onderkant, ongeveer
kap_schuin  = 5;     // [F] zoveel graden loopt de onderrand schuin, op het oog van foto; NAMETEN (alleen voor het beeld)
kap_draai   = 180;   // [S] kant waar de kap het langst is; 0 = kant van de arm, 180 = van de arm af
kap_lip     = 3.4;   // [F] dikte van de omgevouwen rand onderaan (alleen voor het beeld)
kap_oud     = true;  // deuk, rafels en kale plekken in de verf, zoals op de foto's (alleen voor het beeld)

/* [Hoge ring] */
hoog_d = 50;         // rechte, gladde buitenkant
hoog_h = 30;         // hoogte
hoog_voet_d = 58;    // breedte van de voet tegen de kap; de bovenkant daarvan volgt de kromming van de kap
hoog_voet_dik = 2.5; // dikte van de voet aan de buitenrand

/* [E27-fitting] */
wit_d       = 39.6;  // [T] buitendiameter draad; NAMETEN
wit_kern    = 37.9;  // (T)
wit_rand_d  = 39.6;  // [F] gladde rand naast het draad; NAMETEN
wit_bol_d   = 34.5;  // [F] bolle kabelkant (Bailey ca. 33, witte ca. 34.5); NAMETEN
bailey_bol  = 33.1;  // [F] bolle kabelkant van de Bailey, gaat in de houder; NAMETEN, hoogstens 33.7
wit_kraag_h = 4.8;   // [F] van onderkant rand tot begin draad

/* [Lamp met E27-voet (alleen ter illustratie)] */
lamp_voet_d = 27;    // (W) buitenmaat van de metalen schroefdraad
lamp_voet_h = 27;    // (W) hoogte van de voet, met het contactpunt
lamp_bol_d  = 45;    // diameter van de bol
lamp_l      = 78;    // hele lengte

/* [Schroefdraad] */
spoed     = 2.5;
houder_d  = 39.4;    // draad op de houder, moet door het gat van de kap
houder_h  = 16;      // hoogte van dat draad
diepte    = 0.85;    // diepte E27-draad (tekening)
speling   = 0.5;     // speling in diameter; te strak? maak groter

centreer_h = 1.2;    // randje op de houder dat de kap in het midden houdt
centreer_speling = 1.0;  // het gat is volgens de foto's 42 tot 42.5

/* [Sluitring] */
ring_d    = 54;      // [F] zo breed als de oude sluitring
ring_voet = 4;       // dikte van de voet die tegen de kap drukt
ring_draad_d = 47;   // buitendraad voor de mof
ring_draad_h = 15.5;
ring_diepte  = 1;

/* [Mof] */
mof_d     = 52;      // gladde, rechte buitenkant
mof_onder = 13.5;    // deel over de sluitring en de gladde rand
mof_wit   = 14;      // draadlengte op de witte fitting

/* [Veerklem (heb je al, niet printen)] */
toon_klem  = true;
strip_b    = 5;      // [S] breedte van de strips
strip_dik  = 1;      // (F)
oor_b      = 34;     // [S] breedte van het deel met het kommetje
oor_h      = 22;     // [F] hoogte daarvan
oor_gat_d  = 4.5;    // [F] gaatjes voor de schroefjes
oor_gat_af = 24;     // [F] afstand tussen de gaatjes
kom_d      = 16.5;   // [F] kommetje
kom_diep   = 3;      // [F] diepte van het kommetje (3 tot 4.5)
kogel_d    = 17;     // [S] kogel van de armatuur; moet tussen de schroefjes passen
kogel_gat  = 6;      // [?] gat door de kogel en de arm, waar het snoer doorheen loopt; NAMETEN
klem_hoek  = 0;      // stand van de klem om de houder; 0 = kogel recht voor het kabelgat

/* [Schaararm aan de muur (alleen voor het beeld)] */
toon_arm   = false;  // de uittrekbare arm meetekenen, bij de hele lamp
arm_open   = 50;     // [0:100] hoe ver de arm is uitgetrokken, in procenten
arm_kantel = 0;      // [-15:45] hele arm omlaag of omhoog, met de hendel aan de muur
arm_zwenk  = 0;      // [-60:60] hele arm naar links of rechts, om de pen aan de muur
lamp_kantel = 0;     // [-35:35] lamp kantelen om de kogel
lamp_draai = 0;      // [-90:90] lamp draaien om de hals van de kogel
arm_hoog   = 140;    // [S] hoogte van een ruit, arm uitgetrokken
arm_steek  = 115;    // [S] afstand tussen twee scharnierpunten aan de bovenkant
arm_schroef = 20;    // [S] scharnierpunt, van schroefeind tot schroefeind
arm_oog    = 21;     // [S] holle klinknagel waar het snoer langs loopt, van eind tot eind
arm_breed  = 14;     // [F] hele arm van buiten tot buiten, zonder schroefkoppen; teruggerekend uit twee foto's
arm_ruiten = 4;      // [F] aantal ruiten
arm_strip  = 14;     // [F] breedte van de latten

/* [Schakelaar (concept)] */
// Met een schakelaar wordt de bolle bovenkant van de houder vlakker
schakelaar = "qlink"; // [qlink:Drukschakelaar - Q-Link 54.210.54 (gekocht), conrad:Zwarte drukschakelaar - Conrad interBar 3030-211.02, druk:Drukknop met wit knopje - Lamplord 3-0250, groot:Ouderwetse metalen tuimelschakelaar - Conrad 1587680 (alleen om te bekijken), geen:Geen schakelaar]
schakelaar_waar = "boven"; // [boven:Bovenop de houder, zijkant:In de zijkant - tegenover het snoer (de tuimelschakelaar past daar niet en is alleen om te bekijken)]
top_hoog = 10;       // hoogte van de vlakke bovenkant; met een tuimelschakelaar altijd minstens 11
top_dik  = 3;        // dikte waar de schakelaar in zit
top_koepel   = true; // randje met afgeplat koepeltje, zoals de oude houder; alleen bij de Q-Link, andere schakelaars zijn daar te groot voor
top_koepel_h = 8;    // hoogte daarvan, van het randje tot het platte rondje
// Uitsparing voor de gekochte Q-Link. Blokje en ringdiameter zijn gemeten (23 december 2026); alleen de hoogte van de ring is nog van de productfoto: NAMETEN
q_blok   = [21, 12.5, 8.4]; // [S] blokje: lengte, breedte, hoogte
q_ring   = [11, 1.9];      // [S] diameter van de ring onder het schroefdraad, (F) hoogte daarvan
q_nis    = [23, 13.4];     // rechthoekige nis voor het blokje: 2 mm langer en 0,9 mm breder
q_nis_diep = 2.5;          // zo diep valt het blokje in de nis, dan draait het niet mee
q_ringgat  = [12, 2.6];    // ruimte voor de ring: diameter en diepte

/* [Snoer en geprinte trekontlasting] */
kabel_d   = 4;       // dikte van het snoer; NAMETEN, bepaalt de geprinte trekontlasting
klem_kracht = 1.2;   // zoveel wordt het snoer samengeknepen (in diameter)
toon_print_klem = true;  // geprinte trekontlasting bij het kabelgat laten zien

/* [Trekontlaster M10x1 in de fitting (kopen)] */
trek_d       = 13;   // (W) buitenmaat, volgens de winkel
trek_l       = 21;   // (W) hele lengte, inclusief het draad
trek_draad   = 8;    // (F) lengte van het draad M10x1 dat in de fitting gaat
trek_gat     = 8;    // (W) grootste snoer dat erdoor past
trek_schroef = 7;    // (W) diameter van het kunststof schroefje
trek_schroef_l = 10; // (F) lengte daarvan

/* [Houder - zoals de oude] */
// Zo dik moet de geprinte houder worden. Groeven en middenstuk zijn op 23 december 2026 aan het bakeliet
// gemeten: tot 1,2 mm dikker dan geschat van de foto's. De andere maten zijn daarom ook dikker gemaakt.
kop_maat    = 41.5;  // naast de bovenkant
groef1_maat = 40.0;  // [S] bovenste groef
lijf_maat   = 42.0;  // [S] middenstuk, ter hoogte van het kabelgat
groef2_maat = 40.0;  // [S] onderste groef
hals_maat   = 42.0;
kraag_maat  = 49.2;  // de oude was ongeveer 47; bewust breder, zodat hij verder over de kap valt
print_toeslag = 0.4; // zoveel dikker getekend: het PLA-prototype kwam 0,3 (groef) tot 0,8 mm (midden) te dun uit de printer. Printservice: 0
groef_b   = 6;     // breedte van beide groeven: strip van 5 mm + speling
groef1_z  = 8.65;  // [F] midden van groef 1
groef2_z  = 33.6;  // [F] midden van groef 2
z_hals    = 41.5;  // (F)
z_kraag   = 46.2;  // (F)
koepel_h  = 9.0;   // (F)
koepel_d  = 36;    // (F), 1,2 dikker zoals de rest
boring_dik  = 34.2;  // binnenmaat; de oude was 35.2 (S), nu 1 mm nauwer voor een dikkere wand bij het draad
boring_rand = 35.2;  // binnenmaat voor de witte fitting met gladde rand, die is dikker
z_bodem   = -6.6;
bodem_bol = 10.5;
gat_d     = 10;    // [F] rond kabelgat
gat_trechter = 16;  // zo wijd loopt het kabelgat aan de buitenkant uit, met een ronde rand
gat_z     = 21.4;  // [F] midden van het kabelgat, achter de kogel
sleuf     = false; // langwerpig gat van de oude houder; niet nodig in de nieuwe
sleuf_b   = 8;     // [F] breedte
sleuf_van = 9;     // [F] begin, gemeten vanaf de koepel
sleuf_tot = 26.5;  // [F] einde
sleuf_hoek = 180;  // [F] tegenover het ronde gat

/* [Hidden] */
$fn = 144;
eps = 0.01;

kop_d    = kop_maat + print_toeslag;               // buitenmaten zoals ze getekend worden
groef1_d = groef1_maat + print_toeslag;
lijf_d   = lijf_maat + print_toeslag;
groef2_d = groef2_maat + print_toeslag;
hals_d   = hals_maat + print_toeslag;
kraag_d  = kraag_maat + print_toeslag;

doorlopend = type_fitting == "doorlopend";
boring_d = doorlopend ? boring_dik : boring_rand;
met_schakelaar = schakelaar != "geen";
sw_groot = schakelaar == "groot";
sw_conrad = schakelaar == "conrad";
sw_qlink = schakelaar == "qlink";
sw_druk  = schakelaar == "druk" || sw_conrad || sw_qlink;         // kunststof drukknoppen met schroefklemmen
met_koepel = sw_qlink && top_koepel;
top_h = met_koepel ? top_koepel_h : sw_druk ? top_hoog : max(top_hoog, 11);
sw_naam = sw_qlink ? "Drukschakelaar Q-Link (gekocht)" : sw_conrad ? "Drukschakelaar interBar (kopen)" : sw_druk ? "Drukknop van kunststof (kopen)" : "Tuimelschakelaar (kopen)";
// [lengte, breedte, hoogte van het blokje, schroefdraad, gat, lengte van de hals, moer]
sw = sw_qlink ? [q_blok[0], q_blok[1], q_blok[2], 10, 10.3, 20, 14.9] : sw_conrad ? [25, 14, 7.7, 10, 10.3, 17.9, 15] : sw_druk ? [21, 12, 9, 10, 10.3, 24, 14.6] : sw_groot ? [25.5, 13, 12.8, 12, 12.2, 8.8, 15] : [13, 7.9, 10, 6, 6.2, 8.5, 8];   // (W); drukknoppen: 6e maat = van blokje tot bovenkant knop, moer geschat van foto
sw_zij = met_schakelaar && schakelaar_waar == "zijkant";
zij_vol = sw_zij && !sw_druk;                      // tuimelschakelaar: te diep, er blijft geen ruimte over voor de draden
sw_moer = sw_druk || sw_zij ? 0 : 2;                         // binnenste moer, tussen blokje en houder; de drukknop heeft die niet
sw_kraag = sw_qlink ? q_ringgat[1] : sw_conrad ? 1.5 : 0;                    // (W) ronde kraag van 13 mm tussen blokje en schroefdraad
sw_kraag_gat = sw_qlink ? q_ringgat[0] : 13.6;      // diameter van de ruimte voor die kraag
sw_nis_lb = sw_qlink ? q_nis : [sw[0] + 0.6, sw[1] + 0.6];
sw_nis = sw_qlink ? q_nis_diep : 1;                                        // zo diep ligt het blokje van de drukknop in een nis, dan draait het niet mee
sw_z = -top_h + top_dik + sw_moer + sw_kraag + (sw_druk ? 0.1 : 0.2);        // bovenkant van het blokje
sw_top = met_schakelaar && !sw_zij;
top_z = sw_top ? top_h : koepel_h;      // hoogte boven de voet van de koepel
assert(kraag_d <= 54, "Kraag te breed: past dan niet meer op de ronding van de kap");
assert(!sw_top || top_dik <= 4.3, "Bovenkant is te dik voor de schakelaar");
assert(!sw_top || top_h >= top_dik + 5, "Bovenkant is te laag");
assert(!sw_top || norm([sw[0], sw[1]]) / 2 + 1 <= boring_d / 2, "Blokje van de schakelaar past niet in de houder");
assert(!sw_qlink || (q_nis[0] >= q_blok[0] + 0.4 && q_nis[1] >= q_blok[1] + 0.4), "Nis is te klein voor het blokje");
assert(!sw_qlink || (q_ringgat[0] >= q_ring[0] + 0.4 && q_ringgat[1] >= q_ring[1] + 0.3), "Ruimte voor de ring is te klein");
assert(!sw_qlink || top_dik + q_ringgat[1] <= 6, "Bovenkant te dik: de Q-Link mag hoogstens 6 mm klemmen");
z_kop    = groef1_z - groef_b / 2;
z_groef1 = groef1_z + groef_b / 2;
z_lijf   = groef2_z - groef_b / 2;
z_groef2 = groef2_z + groef_b / 2;
// Schakelaar in de zijkant: blokje rechtop tegen de ronde binnenwand, knop naar buiten
zij_z   = (z_groef1 + z_lijf) / 2;                 // midden tussen de twee strips van de veerklem
zij_x   = sqrt(pow(boring_d/2, 2) - pow(sw[1]/2 + 0.3, 2)) - 0.1;   // voorkant van het blokje, gemeten vanaf de as
zij_vlak = lijf_d/2 + 0.1;                         // plat rondje waar de moer tegen komt
sw_paneel = sw_zij ? zij_vlak - zij_x - sw_kraag : top_dik;          // dikte tussen kraag en moer
assert(!sw_zij || (sw[6] + 2 <= z_lijf - z_groef1 && (zij_vol || zij_x - sw[2] >= 6)), "Schakelaar past niet in de zijkant");
if (zij_vol) echo("LET OP: de tuimelschakelaar is te diep voor de zijkant. Er is geen ruimte voor de draden: alleen om te bekijken, niet printen.");
assert(groef_b >= strip_b + 0.4, "Strips van de veerklem passen niet in de groeven");
assert((groef1_d - boring_d) / 2 >= 1.5, "Wand in de groef te dun");
klem     = kap_rand_h + kap_staal;                 // zoveel zit er tussen kraag en sluitring
ring_h   = ring_voet + ring_draad_h;
richel_d = wit_bol_d + 1.1;                        // gat waar de bolle kant door zakt
richel_h = 2;
moer_d   = houder_d + speling;
kern_m   = moer_d - 2 * diepte;
kegel_h  = (moer_d - richel_d) / 2;                // schuin, print zonder ondersteuning
ring_diep = ring_h - richel_h - kegel_h;           // ruimte voor het draad van de houder
mof_moer = ring_draad_d + speling;
mof_h    = mof_onder + mof_wit;
wit_moer = wit_d + speling;
hoog_moer = wit_d + speling;                       // 1 doorlopend draad voor houder en fitting
hoog_in_ring = hoog_h - (houder_h - klem);         // deel van de ring voor de fitting
assert(hoog_in_ring >= 13, "Hoge ring is te laag voor de fitting");
assert(hoog_voet_d >= hoog_d && hoog_voet_d <= 70, "Voet van de hoge ring: tussen hoog_d en 70");

assert(houder_d <= kap_gat - 0.3, "Draad van de houder past niet door het gat van de kap");
assert(klem >= centreer_h + 0.5, "Centreerrandje is hoger dan de kap dik is");
assert(kraag_d >= kap_rand_d + 2, "Kraag van de houder rust niet op de kap");
assert((doorlopend ? bailey_bol : wit_bol_d) + 0.5 <= boring_d, "Bolle kant past niet in de houder");
assert(gat_z - gat_trechter/2 >= z_groef1 + 0.5 && gat_z + gat_trechter/2 <= z_lijf - 0.5, "Trechter van het kabelgat komt in een groef");
assert(mof_moer - 2 * ring_diepte >= wit_rand_d + 0.6, "Mof kan niet over de gladde rand");
assert(houder_h - klem <= ring_diep, "Houder stuit in de sluitring voordat de kap klemt");
assert(houder_h - klem >= 8, "Te weinig draad in de sluitring");
echo(str("Draad in de sluitring: ", houder_h - klem, " mm"));
echo(str("Kap mag (randje + staal) zijn: ", houder_h - ring_diep, " tot ", houder_h - 8, " mm"));
echo(str("Wand houder bij draad: ", (houder_d - 2*diepte - boring_d)/2, "  sluitring: ",
         (ring_draad_d - 2*ring_diepte - moer_d)/2, "  mof: ", (mof_d - mof_moer)/2));

// Rechts schroefdraad. vorm 1 = golf, vorm 2 = smalle ribbel
module draadstaaf(d, h, dp, vorm = 1, spoed = spoed, n = 144) {
    m = ceil(h / spoed * 16);
    punten = [for (j = [0 : m], i = [0 : n - 1])
        let (z = h * j / m, a = 360 * i / n,
             r = d / 2 - dp * (1 - pow((1 + cos(a - 360 * z / spoed)) / 2, vorm)))
        [r * cos(a), r * sin(a), z]];
    polyhedron(punten, concat(
        [[for (i = [0 : n - 1]) i]],
        [[for (i = [n - 1 : -1 : 0]) m * n + i]],
        [for (j = [0 : m - 1], i = [0 : n - 1], t = [0, 1]) let (k = (i + 1) % n)
            t == 0 ? [j*n + i, (j+1)*n + i, (j+1)*n + k]
                   : [j*n + i, (j+1)*n + k, j*n + k]]), convexity = 10);
}

module buitendraad(d, h, dp, vorm = 1) {           // met schuine kop
    s = dp + 0.2;
    intersection() {
        draadstaaf(d, h, dp, vorm);
        union() {
            cylinder(d = d + 1, h = h - s);
            translate([0, 0, h - s - eps]) cylinder(d1 = d + 0.4, d2 = d - 2 * dp, h = s + 2 * eps);
        }
    }
}

module schuin_begin(d, dp) translate([0, 0, -eps]) cylinder(d1 = d + 0.6, d2 = d - 2 * dp, h = dp + 0.3);

module centreerrand() {                            // past in het gat van de kap
    d = kap_gat - centreer_speling;
    cylinder(d = d, h = centreer_h - 0.5);
    translate([0, 0, centreer_h - 0.5 - eps]) cylinder(d1 = d, d2 = d - 1, h = 0.5 + eps);
}

// ---------------- 1. houder ----------------
// Bovenkant voor de schakelaar: plat rondje onder de moer, daarna vloeiend rond naar de zijkant
top_plat = 8.4;                                    // straal van dat platte rondje
module top_bol(ro, hoog, extra = 0.01) rotate_extrude() polygon(let (zv = -1) concat(
    [[0, extra], [0, -hoog]], [for (a = [0 : 3 : 90]) [top_plat + (ro - top_plat) * sin(a), zv - (hoog + zv) * cos(a)]], [[ro, extra]]));
// Randje met koepeltje: een stuk van een bol, van de rand (koepel_d) tot het platte rondje
kb_z = (pow(koepel_d/2, 2) - pow(top_plat, 2) - pow(top_h, 2)) / (2 * top_h);      // middelpunt van de bol
kb_r = norm([koepel_d/2, kb_z]);
module top_rand(ro, extra = 0.01) rotate_extrude() polygon(let (a0 = asin(top_plat / kb_r), a1 = asin(koepel_d/2 / kb_r)) concat(
    [[0, 0.5 + extra], [0, -top_h]], [for (i = [0 : 40]) let (a = a0 + (a1 - a0) * i / 40) [kb_r * sin(a), kb_z - kb_r * cos(a)]],
    [[ro - 0.5, 0], [ro, 0.5], [ro, 0.5 + extra]]));
// kleinste dikte tussen een hoek van de nis en de buitenkant van het koepeltje
kb_wand = kb_r - norm([norm(sw_nis_lb) / 2, kb_z + top_h - top_dik - sw_kraag]);
if (met_koepel) echo(str("Wand tussen nis en koepeltje: ", kb_wand, " mm"));
assert(!met_koepel || (kb_z > 0 && kb_wand >= 2), "Koepeltje te dun bij de nis van de schakelaar");
// Binnenkant onder een drukknop: loopt schuin (55 graden) naar de nis toe: te printen zonder ondersteuning, met ruimte voor de draden
module top_trechter(z) {
    h = 0.7 * (boring_d/2 - sw_nis_lb[1]/2);
    hull() {
        translate([-sw_nis_lb[0]/2, -sw_nis_lb[1]/2, z]) cube([sw_nis_lb[0], sw_nis_lb[1], eps]);
        translate([0, 0, z + h]) cylinder(d = boring_d, h = eps);
    }
    translate([0, 0, z + h]) cylinder(d = boring_d, h = 30);
    // inkepingen naast het blokje, zodat de draden erin kunnen en kunnen buigen
    if (sw_qlink) {
        for (x = [-6.5, 6.5]) translate([x - 3, -12.3, z]) cube([6, 24.6, h]);
        translate([-15, -4, z]) cube([30, 8, h]);
    }
}
// Vlakke bovenkant met ronde schouder, binnenkant bij de tuimelschakelaar
module top_vorm(ro, hoog, extra = 0.01) rotate_extrude() polygon(let (rv = 8.2, zv = -2) concat(
    [[0, extra], [0, -hoog]], [for (a = [0 : 5 : 90]) [rv + (ro - rv) * sin(a), zv - (hoog + zv) * cos(a)]], [[ro, extra]]));
module houder() {
    koepel_r = (pow(koepel_d / 2, 2) + pow(koepel_h, 2)) / (2 * koepel_h);
    bol_r    = (pow(boring_d / 2, 2) + pow(bodem_bol, 2)) / (2 * bodem_bol);
    difference() {
        union() {
            if (sw_top && met_koepel) top_rand(kop_d / 2);
            else if (sw_top) top_bol(kop_d / 2, top_h);
            else intersection() {
                translate([0, 0, koepel_r - koepel_h]) sphere(r = koepel_r);
                translate([0, 0, -koepel_h - 1]) cylinder(d = kop_d, h = koepel_h + 2);
            }
            rotate_extrude() polygon([
                [0, met_koepel ? 0.5 : 0], [kop_d/2, met_koepel ? 0.5 : 0], [kop_d/2, z_kop],
                [groef1_d/2, z_kop], [groef1_d/2, z_groef1],
                [lijf_d/2, z_groef1], [lijf_d/2, z_lijf],
                [groef2_d/2, z_lijf], [groef2_d/2, z_groef2],
                [hals_d/2, z_groef2], [hals_d/2, z_hals],
                for (t = [0.1 : 0.1 : 1]) [hals_d/2 + (kraag_d - hals_d)/2 * sin(90 * t),
                                           z_hals + (z_kraag - z_hals) * t],
                // onderkant volgt de kromming van de kap
                for (q = [kraag_d/2, 24, 23, 22, 21]) [q, z_kraag + lookup(q, kap_schouder)],
                [0, z_kraag]]);
            if (sw_zij) translate([0, 0, zij_z]) rotate([0, -90, 0]) {     // plat rondje voor de moer
                cylinder(d = sw[6] + 2, h = zij_vlak - 0.5);
                translate([0, 0, zij_vlak - 0.5 - eps]) cylinder(d1 = sw[6] + 2, d2 = sw[6] + 1, h = 0.5 + eps);
            }
            translate([0, 0, z_kraag - eps]) buitendraad(houder_d, houder_h + eps, diepte, 2);
            translate([0, 0, z_kraag - eps]) centreerrand();
        }
        translate([0, 0, sw_top && sw_druk ? 15 : z_bodem + bodem_bol]) cylinder(d = boring_d, h = 100);
        if (sw_zij) translate([0, 0, zij_z]) rotate([0, -90, 0]) {
            cylinder(d = sw[4], h = zij_vlak + 5, $fn = 72);
            if (sw_kraag > 0) cylinder(d = sw_kraag_gat, h = zij_x + sw_kraag, $fn = 72);
        }
        if (sw_top) {
            if (sw_druk) top_trechter(-top_h + top_dik + sw_kraag + sw_nis);
            else top_vorm(boring_d / 2, top_h - top_dik, 10);
            if (sw_druk) translate([-sw_nis_lb[0]/2, -sw_nis_lb[1]/2, -top_h + top_dik + sw_kraag]) cube([sw_nis_lb[0], sw_nis_lb[1], sw_nis + eps]);
            if (sw_kraag > 0) translate([0, 0, -top_h + top_dik]) cylinder(d = sw_kraag_gat, h = 5, $fn = 72);
            translate([0, 0, -top_h - 1]) cylinder(d = sw[4], h = top_dik + 2, $fn = 72);
        }
        else intersection() {
            translate([0, 0, z_bodem + bol_r]) sphere(r = bol_r);
            translate([0, 0, z_bodem - 1]) cylinder(d = boring_d, h = bodem_bol + 1 + eps);
        }
        translate([0, 0, gat_z]) rotate([0, 90, 0]) {
            cylinder(d = gat_d, h = lijf_d, $fn = 72);
            // trechter met ronde rand, zodat het snoer niet schuurt als de arm draait of kantelt
            rotate_extrude($fn = 96) polygon(let (a = boring_d/2 + 0.6, b = lijf_d/2, w = (gat_trechter - gat_d) / 2)
                concat([[0, a]], [for (t = [0 : 5 : 90]) [gat_d/2 + w * (1 - cos(t)), a + (b - a) * sin(t)]],
                       [[gat_trechter/2, b + 5], [0, b + 5]]));
            // binnenrand afgeschuind
            translate([0, 0, boring_d/2 - 0.8]) cylinder(d1 = gat_d + 2.4, d2 = gat_d, h = 1.2, $fn = 72);
        }
        if (sleuf) rotate(sleuf_hoek) hull()
            for (z = [sleuf_van + sleuf_b/2, sleuf_tot - sleuf_b/2])
                translate([0, 0, z]) rotate([0, 90, 0]) cylinder(d = sleuf_b, h = lijf_d, $fn = 60);
    }
}

// ---------------- 2. sluitring ----------------
// z = 0 drukt tegen de binnenkant van de kap
module sluitring() {
    difference() {
        union() {
            rotate_extrude() polygon([[0, 0], [ring_d/2 - 0.5, 0], [ring_d/2, 0.5],
                [ring_d/2, ring_voet - 0.8], [ring_d/2 - 0.8, ring_voet], [0, ring_voet]]);
            translate([0, 0, ring_voet - eps]) buitendraad(ring_draad_d, ring_draad_h + eps, ring_diepte);
        }
        // binnendraad voor de houder, met schuine overgang naar de richel
        intersection() {
            translate([0, 0, -spoed]) draadstaaf(moer_d, ring_h + spoed, diepte);
            union() {
                translate([0, 0, -1]) cylinder(d = moer_d + 1, h = ring_diep + 1);
                translate([0, 0, ring_diep - eps]) cylinder(d1 = moer_d, d2 = richel_d, h = kegel_h + eps);
            }
        }
        schuin_begin(moer_d, diepte);
        translate([0, 0, -1]) cylinder(d = richel_d, h = ring_h + 2);
        // inkepingen om hem met de vingers vast te draaien
        for (i = [0 : 11]) rotate(i * 30) translate([ring_d/2 + 0.6, 0, -1])
            cylinder(r = 1.6, h = ring_voet + 2, $fn = 24);
    }
}

// ---------------- hoge ring: klemt de kap en houdt de fitting vast ----------------
// z = 0 is de kant tegen de kap: vlak rond het gat, daarna gekromd net als de binnenkant van de kap.
// Andere kap? Pas kap_schouder aan; de voet van de ring verandert vanzelf mee.
module hogering_profiel() {
    zak  = lookup(hoog_voet_d/2, kap_schouder) + hoog_voet_dik;      // onderkant van de buitenrand
    terug = (hoog_voet_d - hoog_d) / 2;                             // 45 graden: print zonder ondersteuning
    intersection() {
        translate([0, -klem]) offset(delta = -kap_staal) kap_vorm();   // binnenkant van de kap
        polygon([[0, -1], [hoog_voet_d/2, -1], [hoog_voet_d/2, zak], [hoog_d/2, zak + terug],
            [hoog_d/2, hoog_h - 0.8], [hoog_d/2 - 0.8, hoog_h], [0, hoog_h]]);
    }
}
module hogering() {
    difference() {
        rotate_extrude() hogering_profiel();
        translate([0, 0, -spoed]) draadstaaf(hoog_moer, hoog_h + 2 * spoed, diepte);
        schuin_begin(hoog_moer, diepte);
        translate([0, 0, hoog_h]) mirror([0, 0, 1]) schuin_begin(hoog_moer, diepte);
    }
}

// ---------------- 3. schroefmof ----------------
// z = 0 is de kant van de sluitring
module mof() {
    difference() {
        rotate_extrude() polygon([[0, 0], [mof_d/2 - 0.8, 0], [mof_d/2, 0.8],
            [mof_d/2, mof_h - 0.8], [mof_d/2 - 0.8, mof_h], [0, mof_h]]);
        translate([0, 0, -spoed]) draadstaaf(mof_moer, mof_onder + spoed, ring_diepte);
        schuin_begin(mof_moer, ring_diepte);
        translate([0, 0, mof_onder - eps]) draadstaaf(wit_moer, mof_wit + 1, diepte);
        translate([0, 0, mof_h]) mirror([0, 0, 1]) schuin_begin(wit_moer, diepte);
    }
}

// ---------------- 4. trekontlasting ----------------
// Twee helften met 2 boutjes M3 x 14 en moeren om de kabelmantel.
// Het blok is groter dan het gat, dus de kabel kan er niet uit.
// x = richting van de kabel, z = 0 is het deelvlak.
klem_b = 23;  klem_dik = 8;  klem_van = 2;  klem_tot = boring_d / 2 - 0.4;
rib_rond = 0.5;                                    // afronding van de ribbels, zodat ze niet in de mantel snijden
module klemhelft(moer) {
    difference() {
        intersection() {
            translate([klem_van, -klem_b/2, 0]) cube([klem_tot - klem_van, klem_b, klem_dik]);
            translate([0, 0, -1]) cylinder(r = klem_tot, h = klem_dik + 2);
        }
        // kabelgoot; ribbels daarin houden de mantel vast
        difference() {
            translate([0, 0, -0.4]) rotate([0, 90, 0]) cylinder(d = kabel_d, h = 40, $fn = 60);
            // ronde top precies op de halve knijpmaat: gemonteerd blijft er kabel_d - klem_kracht over
            for (x = [6.1, 9.6, 13.1]) translate([x, 0, (kabel_d - klem_kracht) / 2 - 0.4]) hull() {
                translate([0, 0, rib_rond]) rotate([90, 0, 0]) cylinder(r = rib_rond, h = 12, center = true, $fn = 32);
                translate([-1.4, -6, 1.6]) cube([2.8, 12, 0.7]);
            }
        }
        // afgeronde uitgangen
        for (x = [klem_van, klem_tot]) translate([x, 0, -0.4]) rotate([0, x == klem_van ? 90 : -90, 0])
            translate([0, 0, -0.5]) cylinder(d1 = kabel_d + 3, d2 = kabel_d, h = 2, $fn = 60);
        for (y = [-1, 1]) translate([8, y * 7.8, 0]) {
            translate([0, 0, -1]) cylinder(d = 3.4, h = 20, $fn = 30);
            translate([0, 0, klem_dik - 3]) if (moer) cylinder(d = 6.6, h = 4, $fn = 6);
                                            else cylinder(d = 6.2, h = 4, $fn = 40);
        }
    }
}
module trekontlasting() {                          // gemonteerd
    translate([0, 0, 0.4]) klemhelft(false);
    mirror([0, 0, 1]) translate([0, 0, 0.4]) klemhelft(true);
}
// Boutje M3 x 14 met moer, alleen ter illustratie. los = afstand uit elkaar
module boutje(los = 0) {
    translate([0, 0, klem_dik + 0.4 - 3 + los]) {
        cylinder(d = 5.5, h = 2.9, $fn = 40);
        translate([0, 0, -14]) cylinder(d = 2.9, h = 14.1, $fn = 30);
    }
    translate([0, 0, -klem_dik - 0.4 + 0.3 - los]) difference() {
        cylinder(d = 6.2, h = 2.4, $fn = 6);
        translate([0, 0, -1]) cylinder(d = 3, h = 5, $fn = 30);
    }
}
module klem_detail(los = 0) {
    color("limegreen") render() translate([0, 0, 0.4 + los]) klemhelft(false);
    color("seagreen") render() mirror([0, 0, 1]) translate([0, 0, 0.4 + los]) klemhelft(true);
    color("silver") for (y = [-1, 1]) translate([8, y * 7.8, 0]) boutje(los * 2.2);
    color("firebrick") translate([-12, 0, 0]) rotate([0, 90, 0])
        cylinder(d = kabel_d - klem_kracht, h = 50, $fn = 40);
}
// ---------------- schakelaar (kopen) ----------------
// z = 0 is de bovenkant van het blokje; de hendel wijst naar -z. Draden (groot) of lipjes (klein) zitten links.
module schakelaar_plek() if (sw_zij) translate([-zij_x, 0, zij_z]) rotate([0, 90, 0]) children();
    else translate([0, 0, sw_z]) children();
// Drukknop: zwart blokje met twee schroefklemmen, hals M10 en kartelmoer; alleen de klemschroefjes zijn van metaal.
druk_x = sw_conrad ? 8.1 : sw_qlink ? 6.5 : 5.5;  druk_kz = sw[2] - (sw_conrad ? 3.7 : 3.6);   // plaats van de klemmen (W / F)
druk_hals = sw_conrad ? sw_kraag + 7.5 : 11.5;                                // bovenkant van het schroefdraad
kleur_sw   = sw_conrad ? "#ece6d8" : "#26262a";  kleur_knop = sw_conrad || sw_qlink ? "#1b1b1e" : "white";
module druk_blok() {
    difference() {
        translate([-sw[0]/2, -sw[1]/2, 0]) cube([sw[0], sw[1], sw[2]]);
        for (k = [-1, 1]) {
            translate([k * druk_x, sw[1]/2 + 1, druk_kz]) rotate([90, 0, 0]) cylinder(d = 3, h = 6, $fn = 30);      // draad erin
            translate([k * (sw[0]/2 + 1), 0, druk_kz]) rotate([0, -k * 90, 0]) cylinder(d = 3.8, h = 2.5, $fn = 30);  // schroefje
        }
    }
    mirror([0, 0, 1]) draadstaaf(sw[3] - 0.2, druk_hals, 0.6, 1, 1, 72);
    if (sw_qlink) translate([0, 0, -q_ring[1]]) cylinder(d = q_ring[0], h = q_ring[1] + eps, $fn = 60);
    else if (sw_kraag > 0) translate([0, 0, -sw_kraag]) cylinder(d = 13, h = sw_kraag + eps, $fn = 60);
}
moer_h = sw_conrad ? 6.5 : sw_qlink ? 10 : 10.3;
module schakelaar_moer() if (sw_druk) translate([0, 0, -sw_paneel - sw_kraag - (sw_zij ? 0.05 : 0.3)]) mirror([0, 0, 1]) difference() {    // kartelmoer, van buiten erop
        cylinder(d1 = sw[6], d2 = 11.5, h = moer_h, $fn = 60);
        // fijne verticale richeltjes; de groefjes volgen de schuine kant
        if (!sw_conrad) for (a = [0 : 9 : 359]) rotate(a) translate([sw[6]/2 + 0.05, 0, 0]) rotate([0, -atan((sw[6] - 11.5) / 2 / moer_h), 0]) translate([0, 0, 0.8]) cylinder(d = 0.7, h = moer_h - 1.6, $fn = 8);
        translate([0, 0, -1]) cylinder(d = sw[3] - 0.1, h = druk_hals - sw_paneel - sw_kraag + 1.2, $fn = 60);
        cylinder(d = sw_conrad ? 6.6 : 5.4, h = 14, $fn = 40);
}
module schakelaar_knop() if (sw_druk) translate([0, 0, -sw[5]]) {
    d = sw_conrad ? 6 : 5.2;
    cylinder(d1 = d - 0.6, d2 = d, h = 0.4, $fn = 40);
    translate([0, 0, 0.4 - eps]) cylinder(d = d, h = sw[5] - druk_hals - 0.5, $fn = 40);
}
module schakelaar_blok() if (sw_druk) druk_blok(); else {
    translate([-sw[0]/2, -sw[1]/2, 0.8]) cube([sw[0], sw[1], sw[2] - 0.8]);
    if (!sw_groot) for (x = [-2.3, 2.3]) translate([x - 0.4, -1, sw[2] - eps]) cube([0.8, 2, 4]);
}
module schakelaar_metaal() if (sw_druk) for (k = [-1, 1])
    translate([k * (sw[0]/2 - 1.4), 0, druk_kz]) rotate([0, k * 90, 0]) cylinder(d = 3.5, h = 0.9, $fn = 30); else {
    translate([-sw[0]/2, -sw[1]/2, 0]) cube([sw[0], sw[1], 0.8]);
    difference() {
        mirror([0, 0, 1]) draadstaaf(sw[3], sw[5], 0.45, 1, 0.75, 72);
        translate([0, 0, -sw[5] - 1]) cylinder(d1 = sw[3] - 2, d2 = sw[3] * 0.4, h = sw[5]);
    }
    if (sw_moer > 0) translate([0, 0, -sw_moer]) cylinder(d = sw[6] * 1.1, h = sw_moer, $fn = 6);                    // moer binnen
    translate([0, 0, -sw_moer - (sw_zij ? 0.05 : 0.4) - sw_paneel - 2]) cylinder(d = sw[6], h = 2, $fn = 40);           // kartelmoer buiten
    translate([0, 0, -sw[5] + 4]) rotate([0, 25, 0]) {                                             // hendel
        translate([0, 0, -13]) cylinder(d1 = 3.2, d2 = 2.6, h = 13, $fn = 30);
        translate([0, 0, -13]) sphere(d = sw_groot ? 6 : 4, $fn = 40);
    }
}
// Loop van de draden met schakelaar. Punten [x, y, z], in de maten van de houder.
las_x = -11.5;  las_y = 5;  las_z = 13;  las_l = 14;   // geisoleerde lasverbinding
sw_uit = sw_z + sw[2] - 3;
module snoer_kort() if (toon_arm || in_film) draad3([[0.3, 0, gat_z], [8, 0, gat_z], [18, 0, gat_z], [kom_x - 6, 0, oor_z], [kom_x, 0, oor_z]], kabel_d);
    else draad3([[0.3, 0, gat_z], [8, 0, gat_z], [18, 0, gat_z], [kom_x - kogel_r, 0, oor_z], [kom_x, 0, oor_z], [kom_x + 55, 0, oor_z]], kabel_d);
module kous() draad3([[0, 0, z_top - 15.5], [0, 0, z_top - 12], [0, 0, z_top], [0, 0, z_top + 8]], kabel_d);        // isolatiekous om twee aders
zx = -zij_x + druk_kz;  zy = sw[1]/2;              // klemmen bij een schakelaar in de zijkant
module ader_blauw() draad3(sw_zij ? [[1, -0.9, gat_z], [-1.5, -0.9, gat_z], [-4.2, -1.8, gat_z + 3], [-4, -1.8, gat_z + 7], [-1.5, -0.6, z_top - 16.5], [-0.8, -0.6, z_top - 14]] : [[1, -0.9, gat_z], [-1.5, -0.9, gat_z], [-5, -1.5, gat_z + 3], [-4.5, -1.2, gat_z + 7], [-1.5, 0.6, z_top - 16.5], [-0.8, 0.6, z_top - 14]], 1.8);
dk = sw_z + druk_kz;                                // hoogte van de klemmen van de drukknop
module ader_bruin() if (!zij_vol) draad3(sw_zij ? [[1, 0.9, gat_z], [-1.8, 1.2, gat_z - 0.2], [-4, 4, gat_z - 3], [-6, 8.5, zij_z - druk_x + 2.5], [zx + 1.5, zy + 3.4, zij_z - druk_x + 0.4], [zx, zy + 1.6, zij_z - druk_x], [zx, zy - 3, zij_z - druk_x]] : sw_druk ? [[1, 0.9, gat_z], [-2, 0.9, gat_z - 0.3], [-6, 1.5, 18], [-8, 5, 12], [-7, 9, 5], [-druk_x, 9.2, dk + 0.8], [-druk_x, 7, dk], [-druk_x, 4, dk]] : [[1, 0.9, gat_z], [-1.5, 0.9, gat_z], [-5.5, 2, gat_z + 4], [-8, 4, las_z + las_l + 3], [las_x + 0.8, las_y, las_z + las_l + 3.4], [las_x, las_y, las_z + las_l], [las_x, las_y, las_z + las_l - 3]], 1.8);
module lasverbinding() if (!sw_druk && !zij_vol) translate([las_x, las_y, las_z]) cylinder(d = 4.5, h = las_l, $fn = 30);
module schakeldraad_in() if (!sw_druk && !zij_vol) draad3(sw_groot
    ? [[-sw[0]/2 + 1, 2.5, sw_uit], [-sw[0]/2 - 1, 2.6, sw_uit], [-15.2, 3.2, sw_uit + 2.2], [-14.2, 4.2, 10], [las_x, las_y, las_z], [las_x, las_y, las_z + 3]]
    : [[-2.3, 0, sw_z + sw[2] + 3], [-3, 1, sw_z + sw[2] + 5], [-7, 3, 11], [las_x + 0.6, las_y, 10.6], [las_x, las_y, las_z], [las_x, las_y, las_z + 3]], sw_groot ? 2.2 : 1.8);
module schakeldraad_uit() if (!zij_vol) draad3(sw_zij ? [[zx, zy - 3, zij_z + druk_x], [zx, zy + 1.6, zij_z + druk_x], [zx + 1.5, zy + 3.4, zij_z + druk_x + 0.4], [-6, 8, z_top - 17], [-3, 4, z_top - 17], [-1, 0.9, z_top - 15.5], [0, 0.6, z_top - 13.5]] : concat(sw_druk
    ? [[druk_x, 4, dk], [druk_x, 7, dk], [druk_x - 0.3, 9.6, dk + 1.5], [1, 11, 7.5], [-5, 11, 11], [-10.5, 7, 14.5]] : sw_groot
    ? [[-sw[0]/2 + 1, -2.5, sw_uit], [-sw[0]/2 - 1, -2.6, sw_uit], [-15.2, -3.2, sw_uit + 2.2], [-15.2, -3.6, 11]]
    : [[2.3, 0, sw_z + sw[2] + 3], [1, -2, sw_z + sw[2] + 4.4], [-7, -4, 10.8], [-11, -4, 14]],
    [[-12.5, -4, 18], [-11, -4, 24], [-6, -2.5, z_top - 18.5], [-1, -0.6, z_top - 16.5], [0, -0.6, z_top - 14]]), sw_groot ? 2.2 : 1.8);
module draad3(w, d) {
    n = len(w);
    q = [for (i = [0 : n - 2], t = [0 : 0.2 : 0.99])
            bocht(w[max(i - 1, 0)], w[i], w[i + 1], w[min(i + 2, n - 1)], t), w[n - 1]];
    for (i = [0 : len(q) - 2]) hull() for (k = [0, 1]) translate(q[i + k]) sphere(d = d, $fn = 20);
}

// ---------------- trekontlaster (kopen) ----------------
// z = 0 is de bovenkant van de fitting; het draad steekt er in, het huis wijst naar de koepel.
// draai = stand van het draad, zodat het in dat van de fitting grijpt.
m10_spoed = 1;  m10_diepte = 0.6;  schroef_spoed = 1.25;  schroef_diepte = 0.7;
module m10_gat() translate([0, 0, -1]) draadstaaf(10.2, 10, m10_diepte, 1, m10_spoed, 72);      // gat in de fitting, 9 diep
module trekontlaster(draai = 0) difference() {
    union() {
        translate([0, 0, -(trek_l - trek_draad)]) cylinder(d = trek_d, h = trek_l - trek_draad, $fn = 60);
        rotate(draai) translate([0, 0, -1]) draadstaaf(9.9, trek_draad + 1, m10_diepte, 1, m10_spoed, 72);
    }
    translate([0, 0, -trek_l]) cylinder(d = trek_gat, h = 2 * trek_l, $fn = 60);
    translate([-kabel_d/2, 0, trek_z]) rotate([0, -90, 0]) draadstaaf(trek_schroef + 0.2, 10, schroef_diepte, 1, schroef_spoed, 72);
}
module trekschroef() translate([-kabel_d/2, 0, trek_z]) rotate([0, -90, 0]) difference() {   // kunststof, drukt op het snoer
    draadstaaf(trek_schroef, trek_schroef_l, schroef_diepte, 1, schroef_spoed, 72);
    translate([-10, -0.6, trek_schroef_l - 1.4]) cube([20, 1.2, 5]);
}

// ---------------- proefstukjes ----------------
module proefset() {
    difference() {                                        // A: gaat dit door het gat van de kap?
        union() {
            cylinder(d = kraag_d, h = 2);
            translate([0, 0, 2 - eps]) buitendraad(houder_d, 10, diepte, 2);
            translate([0, 0, 2 - eps]) centreerrand();
        }
        translate([0, 0, -1]) cylinder(d = boring_d, h = 20);
    }
    translate([55, 0, 0]) difference() {                  // B: past dit op de witte fitting?
        cylinder(d = 45, h = 8);
        translate([0, 0, -1]) draadstaaf(wit_moer, 10, diepte);
        schuin_begin(wit_moer, diepte);
        translate([0, 0, 8]) mirror([0, 0, 1]) schuin_begin(wit_moer, diepte);
    }
}

// ---------------- dummy's, niet printen ----------------
// Lampenkap: z = 0 is de bovenkant van het opstaande randje
// Schouder: [afstand tot de as, zakking]. Berekend uit twee foto's (13 dec 160631 en 15 dec 235205), met
// correctie voor het perspectief. Los van elkaar geven ze hetzelfde, op ongeveer 0,2 mm na bij de ring.
kap_schouder = [[21, 0], [23, 0.15], [25, 0.45], [27, 0.8], [29, 1.25], [31, 1.8], [33, 2.5], [35, 3.35], [37, 4.35],
    [39, 5.55], [41, 7], [43, 8.8], [45, 11.2], [46.5, 13.5], [47.8, 16.2], [48.9, 19.5], [49.6, 22.5]];
module kap_vorm() {                                // dichte buitenvorm, loopt onderaan door
    b = concat([[0, 0]], kap_schouder, [[kap_onder_d/2 - 2, kap_hoogte - 5],
               [kap_onder_d/2, kap_hoogte], [kap_onder_d/2, kap_hoogte + 10], [0, kap_hoogte + 10]]);
    translate([0, kap_rand_h]) { polygon(b); mirror([1, 0]) polygon(b); }
}
// De onderrand loopt schuin: vanaf de schouder zakt de ene kant steeds verder dan de andere
kap_punten = concat([[kap_gat/2, 0]], [for (q = kap_schouder) if (q[0] > kap_gat/2 + 0.5) q],
                    [[kap_onder_d/2 - 2, kap_hoogte - 5], [kap_onder_d/2, kap_hoogte]]);
function kap_in(i, d) = i == 0 ? [kap_gat/2, d] : i == len(kap_punten) - 1 ? kap_punten[i] - [d, 0]     // d mm naar binnen
    : let (v = kap_punten[i+1] - kap_punten[i-1], n = norm(v)) kap_punten[i] + [-v[1], v[0]] / n * d;
function kap_zak(r, z, a) = tan(kap_schuin) * r * cos(a) * max(0, (z - 20) / (kap_hoogte - 20));
module kap_schil(d1, d2) {                         // laag van de kap tussen d1 en d2 mm diep
    k = len(kap_punten);  m = 2 * k;  n = $fn;
    ring = concat([for (i = [0 : k - 1]) kap_in(i, d1)], [for (i = [k - 1 : -1 : 0]) kap_in(i, d2)]);
    polyhedron([for (j = [0 : n - 1], q = ring) let (a = 360 * j / n) [q[0] * cos(a), q[0] * sin(a), q[1] + kap_zak(q[0], q[1], a)]],
        [for (j = [0 : n - 1], i = [0 : m - 1], t = [0, 1]) let (a = j*m + i, b = j*m + (i+1)%m, c = ((j+1)%n)*m + (i+1)%m, d = ((j+1)%n)*m + i)
            t == 0 ? [a, b, c] : [a, c, d]], convexity = 10);
}
// Omgerolde rand onderaan: rafelig aan de binnenkant en met een deuk
kap_deuk = 63;                                     // plek van de deuk, in graden
kap_ruis = rands(0, 1, 288, 7);
module kap_lip(extra = 0) {
    n = len(kap_ruis);  m = 20;  r0 = kap_onder_d/2 - 0.7;  z0 = kap_hoogte - 1.2;
    polyhedron([for (j = [0 : n - 1], i = [0 : m - 1])
        let (a = 360 * j / n, b = 360 * i / m, deuk = kap_oud ? exp(-pow((a - kap_deuk) / 3.5, 2)) : 0,
             rafel = kap_oud && cos(b) < -0.3 ? 0.6 * kap_ruis[j] : 0,
             q = kap_lip/2 + extra + rafel, r = r0 - 1.8 * deuk + q * cos(b), z = z0 - 1.5 * deuk + 1.3 * q * sin(b))      // iets hoger dan dik
        [r * cos(a), r * sin(a), z + kap_zak(r0, z0, a)]],
        [for (j = [0 : n - 1], i = [0 : m - 1], t = [0, 1]) let (a = j*m + i, b = j*m + (i+1)%m, c = ((j+1)%n)*m + (i+1)%m, d = ((j+1)%n)*m + i)
            t == 0 ? [a, c, b] : [a, d, c]], convexity = 10);
}
// laag: -1 = hele kap, 0 = zwarte buitenkant met rand, 1 = creme binnenkant (alleen voor de kleur)
module lampenkap(laag = -1) {
    lak = kap_staal * 0.7;                         // zo dik is de zwarte laag getekend
    rotate(kap_draai) translate([0, 0, kap_rand_h]) {
        if (laag == 1) difference() { kap_schil(lak, kap_staal); kap_lip(); }
        else union() { kap_schil(0, laag == 0 ? lak : kap_staal); kap_lip(); }
    }
    if (kap_rand_h > 0 && laag != 1) rotate_extrude() translate([kap_gat/2, 0])
        square([(kap_rand_d - kap_gat)/2, kap_rand_h + kap_staal]);
}
// Kale plekken: dunne vlekjes op de verf. [hoek, straal, hoogte, grootte]
function vlekjes(van, tot, aantal, z, g, zaad) = let (h = rands(van, tot, aantal, zaad), d = rands(0.35, 1, aantal, zaad + 1), v = rands(-1, 1, aantal, zaad + 2))
    [for (i = [0 : aantal - 1]) [h[i], 0, z + v[i] * 1.2, g * d[i]]];
module vlek(q, r, z) rotate(q[0]) translate([r, 0, z + kap_zak(r, z, q[0])]) scale([1, 1.7, 1]) rotate([q[0] * 7, q[0] * 13, 0]) sphere(d = q[3], $fn = 7);
module kap_slijtage() if (kap_oud) rotate(kap_draai) translate([0, 0, kap_rand_h]) {
    h = kap_hoogte;
    intersection() {                               // op de rand
        difference() { kap_lip(0.12); kap_lip(); kap_schil(-0.01, kap_staal); }
        union() {
            for (q = concat(vlekjes(0, 360, 46, h, 1.6, 21), vlekjes(20, 75, 14, h, 2, 31))) vlek(q, kap_onder_d/2 - 2.3, h + 0.2);      // binnenrand
            for (q = vlekjes(-78, -52, 16, h, 4.5, 41)) vlek(q, kap_onder_d/2 + 0.2, q[2] + 0.6);                                         // grote kale plek
            for (q = vlekjes(kap_deuk - 4, kap_deuk + 4, 7, h, 2.6, 51)) vlek(q, kap_onder_d/2 - 1.4, q[2]);                             // bij de deuk
            for (q = vlekjes(80, 290, 16, h, 1.5, 61)) vlek(q, kap_onder_d/2 + 1, q[2] - 1);                                              // buitenkant
        }
    }
    intersection() {                               // spikkels op de zwarte buitenkant
        kap_schil(-0.12, 0);
        for (q = [[150, 0, 70, 2.2], [163, 0, 84, 1.2], [166, 0, 90, 1], [171, 0, 88, 1.3], [140, 0, 48, 1.8], [205, 0, 66, 1.1], [-30, 0, 95, 1.4], [-41, 0, 78, 1]])
            vlek(q, lookup(q[2], [[22.5, 49.6], [h - 5, kap_onder_d/2 - 2]]), q[2]);
    }
    intersection() {                               // losgelaten verf binnenin, naast de voet van de ring
        kap_schil(kap_staal, kap_staal + 0.12);
        difference() {
            for (q = [[6, 31, 0, 9], [16, 32, 0, 6], [-4, 30, 0, 6], [-68, 31, 0, 10], [-82, 33, 0, 8], [-94, 31, 0, 7], [-55, 31, 0, 6], [-30, 40, 0, 2.5], [-12, 42, 0, 2]])
                rotate(q[0]) translate([q[1], 0, 0]) rotate(q[0] * 5) cylinder(d = q[3], h = 20, $fn = 7);
            cylinder(r = hoog_voet_d/2 + 0.6, h = 40, center = true);
        }
    }
}

// z = 0 is het vlak dat op de sluitring rust
module witte_fitting(draai = 0) { witte_huls(draai); fitting_kap(wit_bol_d, 18, 7, 14); }
module witte_huls(draai = 0) difference() {
    union() {
        cylinder(d = 38, h = 2 + eps);
        translate([0, 0, 2]) cylinder(d = wit_rand_d, h = wit_kraag_h - 2);
        translate([0, 0, wit_kraag_h - eps]) draadstaaf(wit_d, 29, (wit_d - wit_kern) / 2, 2);
        translate([0, 0, wit_kraag_h + 29 - 2 * eps]) cylinder(d = wit_kern, h = 5);
    }
    huls_holte(draai);
}

// Veerklem met schroefjes en kogel. Oren wijzen in de richting +x.
kogel_r = kogel_d / 2;
kogel_arm = 10;                                             // [?] dikte van de arm
oor_af  = kogel_d - 2 * kom_diep;                           // afstand tussen de oren; de kogel rust op de bodem van de kommetjes
kom_r   = (pow(kom_d / 2, 2) + pow(kom_diep, 2)) / (2 * kom_diep);   // bolling van het kommetje
oor_van = 23;                                               // [F] begin van de oren, vanaf de as
kom_x   = oor_van + 12;
oor_z   = (groef1_z + groef2_z) / 2;
module oor() {                                              // binnenkant op y = 0
    difference() {
        union() {
            rotate([-90, 0, 0]) linear_extrude(strip_dik) difference() {
                intersection() {
                    translate([oor_van, -oor_b/2]) square([oor_h, oor_b]);
                    translate([oor_van + oor_h - 19.5, 0]) circle(r = 19.5);
                }
                for (k = [-1, 1]) translate([oor_van + 10, k * oor_gat_af/2]) circle(d = oor_gat_d, $fn = 40);
                translate([kom_x, 0]) circle(d = kom_d);
            }
            // bol kommetje
            intersection() {
                translate([kom_x, kom_diep - kom_r, 0]) sphere(r = kom_r + strip_dik);
                translate([kom_x, 0, 0]) rotate([-90, 0, 0]) cylinder(d = kom_d + 1, h = kom_diep + 5);
            }
        }
        translate([kom_x, kom_diep - kom_r + 0.02, 0]) sphere(r = kom_r);
        translate([kom_x, -1, 0]) rotate([-90, 0, 0]) cylinder(d = 1.6, h = 20, $fn = 20);
    }
}
module veerklem() {
    for (g = [[groef1_z, groef1_d], [groef2_z, groef2_d]]) translate([0, 0, g[0] - strip_b/2]) {
        ri = g[1] / 2 + 0.05;
        difference() {
            cylinder(r = ri + strip_dik, h = strip_b);
            translate([0, 0, -1]) cylinder(r = ri, h = strip_b + 2);
            translate([0, -oor_af/2, -1]) cube([50, oor_af, strip_b + 2]);
        }
        // overgang van strip naar oor
        for (k = [0, 1]) mirror([0, k, 0]) hull() {
            translate([sqrt(ri*ri - pow(oor_af/2, 2)) + 0.3, oor_af/2, 0]) cube([0.5, strip_dik, strip_b]);
            translate([oor_van, oor_af/2, 0]) cube([0.5, strip_dik, strip_b]);
        }
    }
    for (k = [0, 1]) mirror([0, k, 0]) translate([0, oor_af/2, oor_z]) oor();
}
module klem_schroefjes() for (k = [-1, 1])
    translate([oor_van + 10, oor_af/2 + strip_dik, oor_z + k * oor_gat_af/2]) rotate([90, 0, 0]) {
        translate([0, 0, -2.5]) cylinder(d = 7, h = 2.5, $fn = 40);
        cylinder(d = 3.9, h = oor_af + 2 * strip_dik + 5, $fn = 30);
        translate([0, 0, oor_af + 2 * strip_dik]) vleugelmoer();
    }
module vleugelmoer() {                             // [?] vorm en maat geschat; vleugels langs de x-as
    cylinder(d1 = 7.5, d2 = 5.5, h = 4, $fn = 40);
    for (k = [0, 1]) mirror([k, 0, 0]) rotate([90, 0, 0]) translate([0, 0, -0.8]) linear_extrude(1.6) hull() {
        translate([2, 0.6]) square([0.5, 3]);
        translate([6.6, 5.6]) circle(d = 4.6, $fn = 40);
    }
}
module kogel() translate([kom_x, 0, oor_z]) difference() {
    union() {
        sphere(d = kogel_d);
        rotate([0, 90, 0]) cylinder(d = kogel_arm, h = 40);                     // arm van de armatuur
    }
    rotate([0, 90, 0]) translate([0, 0, -kogel_d]) cylinder(d = kogel_gat, h = 100, $fn = 60);   // hier loopt het snoer door
}

// Schaararm: uittrekbare arm aan de muur. Vorm van foto, maten opgemeten bij uitgetrokken arm.
// De latten liggen in het vlak x-z; een lat is getekend langs de x-as, met de klinknagel in de oorsprong.
arm_py  = arm_hoog/2 - arm_strip/2;                // hoogte van de schroeven boven het midden, bij het opmeten
arm_l   = norm([arm_steek/2, arm_py]);             // van klinknagel tot schroef
arm_h0  = atan2(arm_py, arm_steek/2);              // hoek van de latten bij het opmeten
arm_hmin = 25;  arm_hmax = 70;                     // helemaal uit en helemaal in
function arm_hoek(open) = arm_hmax - (arm_hmax - arm_hmin) * open / 100;
// Bij onderdeel "beweging" komen de standen uit de tijd: elke beweging gaat heen, terug naar het midden, naar de andere kant en weer terug
in_film = onderdeel == "beweging";
function film_slag(k, een, twee) = let (u = min(1, max(0, $t * 6 - k))) (u < 0.5 ? een : twee) * pow(sin(360 * u), 2);
st_open   = in_film ? 50 + film_slag(0, 48, -48) + film_slag(5, 30, -40) : arm_open;
st_kantel = in_film ? film_slag(1, 38, -15) + film_slag(5, 25, -10) : arm_kantel;
st_zwenk  = in_film ? film_slag(2, 55, -55) + film_slag(5, -35, 40) : arm_zwenk;
st_lk     = in_film ? film_slag(3, 33, -33) + film_slag(5, 20, -20) : lamp_kantel;
st_ld     = in_film ? film_slag(4, 85, -85) + film_slag(5, 40, -40) : lamp_draai;
arm_h   = arm_hoek(st_open);
arm_n   = [31.9, 14.3];                            // [F] van de kogel tot het scharnier van de voorarm
arm_neus = [[-130.4, -53.4], [-122.7, -40], [-113.1, -28.3], [-103.2, -18.4], [-91.2, -10.6], [-75, -5.7], [-55, -1.4], [-42, 0]];   // [F] bocht van de voorarm
arm_drd = [28.3, 8.5];                             // [F] van de laatste klinknagel tot het hart van de trommel
function arm_dr(q, a) = [q[0]*cos(a) - q[1]*sin(a), q[0]*sin(a) + q[1]*cos(a)];
module arm_kant(a) rotate([0, -a, 0]) children();                                // draait in het vlak x-z
module arm_plat(van, tot) for (k = [0, 1]) mirror([0, k, 0]) translate([0, tot, 0]) rotate([90, 0, 0]) linear_extrude(tot - van) children();
module arm_streep(w, d = arm_strip) for (i = [0 : len(w) - 2]) hull() for (k = [0, 1]) translate(w[i + k]) circle(d = d, $fn = 40);
module arm_gat(w, d) for (q = w) translate([q[0], 0, q[1]]) rotate([90, 0, 0]) cylinder(d = d, h = 40, center = true, $fn = 40);
module arm_rug(a, b, y, onder = false) translate([a, -y, onder ? -arm_strip/2 : arm_strip/2 - 1.2]) cube([b - a, 2 * y, 1.2]);     // verbindt de twee platen van een lat
// Een lat is een gootje van twee platen. De ene lat zit in de andere: de buitenste om de binnenste, met het snoer ertussen
arm_yo  = [arm_breed/2 - 1, arm_breed/2];          // buitenste latten, platen van 1 mm
arm_yi  = [arm_breed/2 - 2.3, arm_breed/2 - 1.3];  // binnenste latten
arm_yb  = [7.8, 9];                                // [F] bij de muur buigen de platen om de trommel heen
arm_dra = atan2(arm_drd[1], arm_drd[0]);           // richting van de laatste klinknagel naar de trommel
arm_rv = 32;                                       // zo ver blijft de rug van de scharnieren af
module arm_lat(y, van = -1, tot = 1, onder = false) difference() {
    union() {
        arm_plat(y[0], y[1]) arm_streep([[van * arm_l, 0], [tot * arm_l, 0]]);
        for (k = [van, tot]) if (k != 0) arm_rug(k < 0 ? -arm_l + arm_rv - 4 : arm_rv, k < 0 ? -arm_rv : arm_l - arm_rv + 4, y[1], onder);
    }
    arm_gat([[0, 0]], 6.4);  arm_gat([for (k = [van, tot]) if (k != 0) [k * arm_l, 0]], 4.4);
}
module arm_lat_buiten() arm_lat(arm_yo);
module arm_lat_binnen() arm_lat(arm_yi, onder = true);          // goot, open aan de bovenkant
module arm_lat_kort_voor() arm_lat(arm_yi, 0, 1, true);  // eerste halve lat, bij de voorarm
module arm_lat_kort_muur() arm_lat(arm_yi, -1, 0, true); // laatste halve lat, bij de muur
module arm_lat_muur() difference() {               // zit met een oog om de trommel
    union() {
        arm_plat(arm_yo[0], arm_yo[1]) arm_streep([[-arm_l, 0], [0, 0]]);
        arm_plat(arm_yo[0], arm_yo[1]) rotate(arm_dra) translate([0, -arm_strip/2]) square([8.6, arm_strip]);
        arm_plat(arm_yb[0], arm_yb[1]) rotate(arm_dra) { translate([11, -arm_strip/2]) square([norm(arm_drd) - 11, arm_strip]); translate([norm(arm_drd), 0]) circle(d = arm_strip, $fn = 40); }
        for (k = [0, 1]) mirror([0, k, 0]) arm_kant(arm_dra) hull() {                  // knik in de platen
            translate([7.8, arm_yo[0], -arm_strip/2]) cube([0.8, 1, arm_strip]);  translate([11, arm_yb[0], -arm_strip/2]) cube([0.8, 1.2, arm_strip]); }
        arm_rug(-arm_l + arm_rv - 4, -arm_rv, arm_yo[1]);
    }
    arm_gat([[0, 0], arm_drd], 6.6);  arm_gat([[-arm_l, 0]], 4.4);
}
arm_neus_w = [for (i = [0 : len(arm_neus) - 2], t = [0 : 0.25 : 0.99])
    bocht(arm_neus[max(i - 1, 0)], arm_neus[i], arm_neus[i + 1], arm_neus[min(i + 2, len(arm_neus) - 1)], t)];
module arm_voor() difference() {
    union() {
        arm_plat(arm_yo[0], arm_yo[1]) arm_streep(concat(arm_neus_w, [[-42, 0], [0, 0], [arm_l, 0]]));
        arm_plat(0, arm_yo[1]) intersection() {    // dichte onderkant; van boven is hij open
            difference() { arm_streep(concat(arm_neus_w, [[-42, 0], [-arm_rv, 0]])); translate([0.4, 1.2]) arm_streep(concat(arm_neus_w, [[-42, 0], [0, 0]])); }
            translate([-120, -60]) square([120 - arm_rv, 75]);
        }
        arm_rug(arm_rv, arm_l - arm_rv + 4, arm_yo[1], true);
    }
    arm_gat([[0, 0]], 6.4);  arm_gat([[arm_l, 0], arm_neus[0]], 4.4);
}
arm_kop = arm_breed/2 + 0.05;                      // hier beginnen de koppen: tegen de buitenste platen
module arm_klink() rotate([90, 0, 0]) difference() {                             // holle klinknagel
    union() { cylinder(d = 6, h = arm_oog, center = true, $fn = 40);
        for (k = [0, 1]) mirror([0, 0, k]) translate([0, 0, arm_kop]) cylinder(d1 = 9.5, d2 = 8, h = arm_oog/2 - arm_kop, $fn = 40); }
    cylinder(d = 4, h = 40, center = true, $fn = 40);
}
module arm_bout() rotate([90, 0, 0]) difference() {                              // scharnierschroef met gleuf
    union() { cylinder(d = 4, h = arm_schroef - 1, center = true, $fn = 30);
        for (k = [0, 1]) mirror([0, 0, k]) translate([0, 0, arm_kop]) { cylinder(d1 = 7.5, d2 = 6.5, h = arm_schroef/2 - arm_kop, $fn = 40); } }
    translate([-6, -0.6, arm_schroef/2 - 0.5]) cube([12, 1.2, 2]);
}
arm_na = atan2(arm_n[1], arm_n[0]);  arm_nl = norm(arm_n);       // richting en lengte van de hals
module arm_bol() difference() {                    // kogel; oorsprong in het hart
    sphere(d = kogel_d);
    arm_kant(arm_na) rotate([0, 90, 0]) translate([0, 0, -3]) difference() { cylinder(d = kogel_d + 2, h = 1.2, center = true, $fn = 60); cylinder(d = kogel_d - 3, h = 3, center = true, $fn = 60); }   // [F] groef
    rotate([0, -90, 0]) cylinder(d1 = kogel_gat, d2 = 10, h = kogel_r + 0.1, $fn = 60);          // kant van de houder
    sphere(d = kogel_gat, $fn = 60);
    arm_kant(arm_na) rotate([0, 90, 0]) cylinder(d = kogel_gat, h = 20, $fn = 60);
}
module arm_hals() {                                // hals met het scharnier van de voorarm
    difference() {
        union() {
            arm_kant(arm_na) rotate([0, 90, 0]) cylinder(d = 9, h = arm_nl, $fn = 60);
            translate([arm_n[0], 0, arm_n[1]]) rotate([90, 0, 0]) cylinder(d = 11, h = 2 * arm_yo[0] - 0.4, center = true, $fn = 60);
            arm_kant(arm_na) rotate([0, 90, 0]) translate([0, 0, arm_nl - 9.5]) cylinder(d = 14, h = 2, $fn = 60);     // [F] kraagje
        }
        sphere(d = kogel_d + 0.1);
        arm_kant(arm_na) rotate([0, 90, 0]) cylinder(d = kogel_gat, h = arm_nl + 20, $fn = 60);
    }
    for (k = [0, 1]) mirror([0, k, 0]) translate([arm_n[0], 0, arm_n[1]]) rotate([90, 0, 0]) {
        translate([0, 0, arm_yo[0] - 1]) cylinder(d = 4, h = 2.5, $fn = 30);  translate([0, 0, arm_kop]) cylinder(d = 7, h = 0.95, $fn = 40); }
}
module arm_snoer_hals() arm_kant(arm_na) draad3([[4.2, 0, 0], [arm_nl/2, 0, 0], [arm_nl - 1, 0, 0]], kabel_d);
// Alles bij elkaar in de stand arm_h; het hart van de kogel is de oorsprong en z wijst omhoog
function arm_r(k, h = arm_h) = arm_n - arm_dr(arm_neus[0], -h) + [k * 2 * arm_l * cos(h), 0];   // klinknagels
function arm_hart(h) = arm_r(arm_ruiten, h) + arm_dr(arm_drd, -h);
arm_d  = arm_hart(arm_h);                          // hart van de trommel
arm_dm = arm_hart(arm_hoek(50));                   // plek van de trommel aan de muur: vast
module arm_op(q) translate([q[0], 0, q[1]]) children();
module arm_plek() translate([kom_x, 0, oor_z]) mirror([0, 0, 1]) children();
// De kleur zit om elk los deel: dan hoeft OpenSCAD een deel maar een keer uit te rekenen, ook in de animatie
kleur_arm = "#303236";  kleur_snoer = "#3a3a40";
module arm_latten() arm_schaart() {
    arm_op(arm_r(0)) arm_kant(arm_h) deel(kleur_arm) arm_lat_kort_voor();
    for (k = [1 : arm_ruiten - 1]) arm_op(arm_r(k)) { arm_kant(arm_h) deel(kleur_arm) arm_lat_binnen(); arm_kant(-arm_h) deel(kleur_arm) arm_lat_buiten(); }
    arm_op(arm_r(arm_ruiten)) { arm_kant(arm_h) deel(kleur_arm) arm_lat_kort_muur(); arm_kant(-arm_h) deel(kleur_arm) arm_lat_muur(); }
}
module arm_voorarm() arm_schaart() arm_op(arm_r(0)) arm_kant(-arm_h) deel("#c4c4c8") arm_voor();
module arm_klinknagels() arm_schaart() for (k = [0 : arm_ruiten]) arm_op(arm_r(k)) deel("#b09a62") arm_klink();
module arm_bouten() arm_schaart() for (k = [0 : arm_ruiten - 1], h = [-1, 1]) arm_op(arm_r(k) + arm_l * [cos(arm_h), h * sin(arm_h)]) deel("#8d8f94") arm_bout();
// De vier bewegingen, van de muur naar de lamp. Elke stap staat in de vorige
module arm_muur()    arm_plek() arm_op(arm_dm) children();                       // vast aan de muur
module arm_zwenkt()  arm_muur() rotate([0, 0, -st_zwenk]) children();            // links en rechts
module arm_kantelt() arm_zwenkt() arm_kant(-st_kantel) children();               // omhoog en omlaag
module arm_schaart() arm_kantelt() arm_op(-arm_d) children();                    // in en uit
module arm_bol_draait() arm_schaart() arm_kant(arm_na) rotate([st_ld, 0, 0]) arm_kant(-arm_na) children();   // lamp om de hals
module aan_arm() if (toon_arm || in_film)                                         // de hele lamp hangt aan de kogel
    arm_bol_draait() arm_kant(-st_lk) mirror([0, 0, 1]) translate([-kom_x, 0, -oor_z]) children();
    else children();
module arm_bestaand(naam) mirror([0, 1, 0]) import(str("bestaand/arm-", naam, ".stl"));
arm_sn = 8.2;                                      // het snoer in de latten blijft zo ver van de scharnieren af
module arm_snoer_lat() draad3([[arm_sn, 0, -4], [18, 0, -7.5], [30, 0, -3], [arm_l/2 + 4, 0, 1.5], [arm_l - 24, 0, 5.5], [arm_l - arm_sn, 0, 6]], kabel_d);     // buigt uit zoals op de foto
module arm_snoer_voor() draad3([for (q = concat([for (i = [3 : 3 : len(arm_neus_w) - 1]) arm_neus_w[i]], [[-42, 0], [-25, 0], [-arm_sn, 0]])) [q[0], 0, q[1]]], kabel_d);
module arm_snoeren() arm_schaart() {               // door de hals en de voorarm, dan zigzag door de latten
    deel(kleur_snoer) arm_snoer_hals();
    arm_op(arm_r(0)) arm_kant(-arm_h) deel(kleur_snoer) arm_snoer_voor();
    for (k = [0 : arm_ruiten - 1]) {
        arm_op(arm_r(k)) arm_kant(arm_h) deel(kleur_snoer) arm_snoer_lat();
        arm_op(arm_r(k + 1)) arm_kant(180 - arm_h) deel(kleur_snoer) arm_snoer_lat();
    }
}
module arm_snoer() arm_muur() deel(kleur_snoer) draad3([[0, 0, -45], [0, 0, -70], [0.5, 0, -100], [4, 0, -140], [14, 0, -200]], kabel_d);

// Snoer: door de kogel en het kabelgat naar de fitting. Alleen ter illustratie; kabel_weg staat bij de plaatsing.
function bocht(a, b, c, d, t) = 0.5 * (2*b + (c - a)*t + (2*a - 5*b + 4*c - d)*t*t + (3*b - a - 3*c + d)*t*t*t);
module kabel() draad(kabel_weg, kabel_d);          // dummy

// Fitting met doorlopend draad; z = 0 rust op de houder
bk = 3.4;                                          // [F] van de rand tot het draad
module bailey(draai = 0) { bailey_huls(draai); fitting_kap(bailey_bol, 16, 9.5, 12); }
module bailey_huls(draai = 0) difference() {
    union() {
        cylinder(d = wit_kern, h = 37.5);
        translate([0, 0, bk]) draadstaaf(wit_d, 33, (wit_d - wit_kern) / 2, 2);
    }
    huls_holte(draai);
}

// ---------------- binnenkant van de fitting (schematisch, maten geschat van foto's) ----------------
// De fitting bestaat uit een kapje en een huls die in elkaar schroeven; het aansluitblokje zit ertussen.
// z = 0 is de rand van de huls die op de houder rust; de lamp begint op z = lamp_z.
lamp_z = 10;  kap_spoed = 1.5;
module fitting_kap(bol, hoog, r0, boog) translate([0, 0, -hoog]) difference() {
    union() {
        difference() {
            rotate_extrude() polygon([[0, 0], [r0, 0],
                for (a = [0 : 10 : 90]) [r0 + (bol/2 - r0) * sin(a), boog * (1 - cos(a))],
                [bol/2, hoog], [0, hoog]]);
            rotate_extrude() polygon([[0, 2], [r0 - 2, 2],
                for (a = [0 : 10 : 90]) [r0 - 2 + (bol/2 - r0) * sin(a), 2 + (boog - 1) * (1 - cos(a))],
                [bol/2 - 2, hoog - 1.5], [13.6, hoog - 0.5], [13.6, hoog + 1], [0, hoog + 1]]);
        }
        cylinder(d = 14.5, h = 9);                                             // hier zit het draad M10x1 in
        translate([0, 0, hoog - eps]) difference() {                          // schroeft in de huls, drukt op het blokje
            draadstaaf(31.2, 4, 0.6, 1, kap_spoed, 96);
            translate([0, 0, -1]) cylinder(r = 13.6, h = 6);
        }
    }
    m10_gat();
}
module huls_holte(draai) {
    translate([0, 0, -kap_spoed]) draadstaaf(31.5, 9 + kap_spoed, 0.6, 1, kap_spoed, 96);      // ruimte voor kapje en blokje
    translate([0, 0, 5]) cylinder(d = 31, h = 4);
    rotate(-draai) {
        translate([0, 0, 8]) cylinder(d = 28, h = 8);
        translate([0, 0, lamp_z - e27_spoed]) intersection() {                // kunststof draad voor de lamp
            draadstaaf(lamp_voet_d + 0.4, 45, e27_diepte, 1, e27_spoed, 96);
            translate([0, 0, 8]) cylinder(d = 40, h = 40);
        }
        translate([-15.2, -2.8, 8]) cube([4, 5.6, 18]);                       // sleuf voor het lipje
        translate([0, 0, 34]) cylinder(d = 31, h = 10);                       // wijde rand voor de hals van de lamp
    }
}
// Aansluitblokje: klem L (bruin) rechts, klem N (blauw) links
klem_x = 10;
module klemblok(gr = 0) translate([-2.2 - gr, -2.2 - gr, -0.5 - gr]) cube([4.4 + 2*gr, 4.4 + 2*gr, 6 + 2*gr]);
module aansluitblok() difference() {
    union() {
        intersection() {
            translate([0, 0, 4.05]) cylinder(d = 30, h = 4.9);
            translate([-20, -8.7, 0]) cube([40, 17.4, 20]);
        }
        translate([-6.8, -4, 2]) cube([13.6, 8, 3]);
        for (k = [0, 1]) mirror([0, k, 0]) translate([-1.7, 8, 5.5]) difference() {
            cube([3.4, 5, 2.5]);
            translate([0.9, 1, -1]) cube([1.6, 3.2, 5]);
        }
    }
    for (k = [-1, 1]) translate([k * klem_x, 0, 0]) {
        klemblok(0.02);
        translate([-1.02, -2.42, 4]) cube([2.04, 4.84, 10]);
        translate([0, 0, 2.2]) rotate([-90, 0, 0]) cylinder(d = 4.2, h = 20, $fn = 30);
    }
}
module aansluit_messing() {
    for (k = [-1, 1]) translate([k * klem_x, 0, 0]) {
        difference() { klemblok(); translate([0, 0, -2]) cylinder(d = 2.6, h = 6, $fn = 30); }
        translate([-1, -2.4, 5]) cube([2, 4.8, 4.9]);                         // pootje door het blokje heen
    }
    translate([-2.5, -2.4, 9.1]) cube([klem_x + 2.5, 4.8, 0.8]);              // L: strip naar het midden
    translate([0, 0, 9.5]) cylinder(d = 2.5, h = 0.5, $fn = 30);
    translate([-14.3, -2.4, 9.1]) cube([14.3 - klem_x, 4.8, 0.8]);            // N: lipje langs de zijkant van de lampvoet
    translate([-14.3, -2.4, 9.1]) cube([0.7, 4.8, 15]);
    translate([-13.8, -2.4, 21]) cube([0.45, 4.8, 2.5]);
}
module aansluit_schroefjes() for (k = [-1, 1]) translate([k * klem_x, 1.3, 2.2]) rotate([-90, 0, 0]) {
    cylinder(d = 2.8, h = 4, $fn = 30);
    translate([0, 0, 3.4]) cylinder(d = 3.8, h = 1.5, $fn = 30);
}
module draad(w, d) {                               // vloeiende lijn door de punten [x, z]
    n = len(w);
    q = [for (i = [0 : n - 2], t = [0 : 0.2 : 0.99])
            bocht(w[max(i - 1, 0)], w[i], w[i + 1], w[min(i + 2, n - 1)], t), w[n - 1]];
    for (i = [0 : len(q) - 2]) hull() for (k = [0, 1]) translate([q[i + k][0], 0, q[i + k][1]]) sphere(d = d, $fn = 24);
}
module ader(k, hoog) draad([[k * 0.9, -hoog + 7], [k * 0.9, -hoog + 9], [k * 2.6, -4.4], [k * 7, -3.6], [k * klem_x, -2], [k * klem_x, 0.5], [k * klem_x, 3]], 1.8);

// Ledlamp met E27-voet, alleen ter illustratie. z = 0 is de punt van het contactpunt.
e27_spoed = 25.4 / 7;  e27_diepte = 1.1;           // 7 windingen per inch
voet_iso = 6;                                      // contactpunt en zwarte isolatie samen
module lamp_voet() difference() {                  // dun metaal, ook van binnen gegolfd: contact aan de zijkant
    union() {
        intersection() {
            draadstaaf(lamp_voet_d - 0.4, lamp_voet_h - 2.5, e27_diepte, 1, e27_spoed, 96);
            translate([0, 0, voet_iso]) union() {
                cylinder(d1 = 19, d2 = lamp_voet_d + 1, h = 4);
                translate([0, 0, 4 - eps]) cylinder(d = lamp_voet_d + 1, h = 40);
            }
        }
        translate([0, 0, lamp_voet_h - 2.5 - eps]) cylinder(d = lamp_voet_d - 0.4, h = 2.5);
    }
    lamp_vulling();
}
module lamp_vulling() intersection() {             // binnenkant van de voet
    draadstaaf(lamp_voet_d - 2.2, lamp_voet_h + 1, e27_diepte, 1, e27_spoed, 96);
    translate([0, 0, voet_iso - eps]) union() {
        cylinder(d1 = 17.2, d2 = lamp_voet_d - 0.8, h = 4);
        translate([0, 0, 4 - eps]) cylinder(d = lamp_voet_d, h = 40);
    }
}
module lamp_isolatie() translate([0, 0, 1.5]) cylinder(d1 = 11, d2 = 19, h = voet_iso - 1.5, $fn = 60);   // zwart
module lamp_contact() intersection() {             // metalen contactpunt in het midden
    cylinder(d = 9.5, h = 1.5 + eps, $fn = 60);
    translate([0, 0, 9]) sphere(r = 9, $fn = 60);
}
module lamp_bol() rotate_extrude() intersection() {    // bol die vloeiend naar de voet loopt
    hull() {
        translate([0, lamp_l - lamp_bol_d/2]) circle(d = lamp_bol_d);
        translate([0, lamp_voet_h]) square([lamp_voet_d/2 + 0.4, 3]);
    }
    translate([0, lamp_voet_h]) square([50, 100]);
}
// ---------------- plaatsing ----------------
ring_zak = doorlopend ? 0 : 1.3;                   // de brede vlakke sluitring raakt de ronde schouder eerder
z_ring = z_kraag + klem + ring_zak;
z_wit  = doorlopend ? z_kraag + houder_h : z_ring + ring_h;
z_mof  = z_wit + wit_kraag_h - mof_onder;
z_top  = z_wit - (doorlopend ? 16 : 18);           // bovenkant van de fitting, daar zit de trekontlaster in
trek_z = -(trek_l - trek_draad) * 0.6;             // plaats van het schroefje
// Punten [x, z] van het snoer; daartussen een vloeiende lijn
kabel_weg = concat([[0, z_top + 8], [0, z_top], [0, z_top - 5], [0, z_top - 10.5]],
    toon_print_klem ? [[-1.8, z_top - 14.8], [-2.4, gat_z + 5.6], [-0.9, gat_z + 2.1], [2.5, gat_z], [8, gat_z]]
                    : [[2.6, gat_z + 5.8], [7.1, gat_z + 1.5], [12.1, gat_z]],
    [[18, gat_z], [kom_x - kogel_r, oor_z], [kom_x, oor_z], [kom_x + 25, oor_z], [kom_x + 55, oor_z]]);
// draaihoeken, zodat de draden netjes in elkaar grijpen
h_ring = 360 * (z_ring - spoed - z_kraag) / spoed;
h_mof  = h_ring + 360 * (z_mof - spoed - (z_ring + ring_voet)) / spoed;

assert(gat_d >= kabel_d + 1, "Kabelgat is te klein voor het snoer");
assert(kogel_gat >= kabel_d + 0.5, "Snoer past niet door de kogel");
assert(kogel_gat <= kogel_arm - 1, "Gat door de kogel is te groot voor de arm");
assert(abs(oor_z - gat_z) <= (gat_d - kabel_d) / 2, "Kogel en kabelgat zitten niet op dezelfde hoogte");
assert(kom_x - kogel_r - lijf_d/2 >= 1, "Kogel raakt de houder");
assert(!met_schakelaar || toon_print_klem, "Met een schakelaar is de geprinte trekontlasting nodig: die klemt de buitenmantel. Zet schakelaar op geen of toon_print_klem aan");
assert(!sw_top || sw_z + sw[2] + (sw_groot ? 0 : 4) + 2 <= gat_z - klem_dik - 0.4, "Schakelaar raakt de trekontlasting");
assert(kabel_d <= trek_gat, "Snoer past niet door de trekontlaster");
assert(z_top - (trek_l - trek_draad) >= gat_z + gat_d/2, "Trekontlaster zit voor het kabelgat");
assert(!toon_print_klem || gat_z + klem_dik + 0.4 + 2 <= z_top - (trek_l - trek_draad), "De twee trekontlastingen raken elkaar");
assert(kabel_d/2 + trek_schroef_l + 0.5 <= boring_d/2, "Trekontlaster past niet in de houder");

module p_ring() translate([0, 0, z_ring]) rotate(h_ring) sluitring();
module p_mof()  translate([0, 0, z_mof])  rotate(h_mof)  mof();
module p_wit()  translate([0, 0, z_wit])  rotate(h_mof)  witte_fitting(h_mof);
module p_huls() translate([0, 0, z_wit]) rotate(h_fit) if (doorlopend) bailey_huls(h_fit); else witte_huls(h_fit);
module p_fitkap() translate([0, 0, z_wit]) rotate(h_fit) if (doorlopend) fitting_kap(bailey_bol, 16, 9.5, 12); else fitting_kap(wit_bol_d, 18, 7, 14);
module p_blok() translate([0, 0, z_wit]) children();
h_bailey = h_ring + 360 * (z_wit + bk - z_ring + spoed) / spoed;
h_fit = doorlopend ? h_bailey : h_mof;
module p_hoog()   translate([0, 0, z_ring]) rotate(h_ring) hogering();
module p_bailey() translate([0, 0, z_wit]) rotate(h_bailey) bailey(h_bailey);
module p_klem() translate([0, 0, gat_z]) trekontlasting();
module p_trek() translate([0, 0, z_top]) trekontlaster(h_fit);
module p_trekschroef() translate([0, 0, z_top]) trekschroef();
module p_lamp() translate([0, 0, z_wit + lamp_z]) children();
module p_kap()  translate([0, 0, z_kraag]) lampenkap();

// Elk onderdeel zijn eigen kleur, ook op het snijvlak
// (render() zorgt dat de kleuren ook bij F5 kloppen)
kleur_houder = houder_kleur == "wit" ? "#e0d5b8" : "#5a2c18";
kleur_kap    = "#232326";                          // zwart van buiten
kleur_kap_in = "#e9dfc3";                          // creme van binnen
kleur_messing = "#d9a520";                         // contacten
kleur_trek   = "#3b3b40";                          // zwart kunststof
kleur_blok   = "#45b3ab";                          // aansluitblokje; in het echt zwart, zo is het beter te zien
module deel(kleur, snede = false) color(kleur) render(convexity = 10) difference() {
    children();
    if (snede) translate([-200, 0, -100]) cube([400, 200, 400]);
}

module alles(snede = false) {
    aan_arm() if (in_film) lamp_buitenkant(); else lamp_delen(snede);
    if (toon_klem && !(snede && labels == "houder")) rotate(toon_arm || in_film ? 0 : klem_hoek) arm_delen(snede);
}

module lamp_delen(snede) {
    deel(kleur_houder, snede) houder();
    if (!(snede && labels == "houder")) {          // trekontlasting, schroefje en snoer blijven heel in de doorsnede
        if (toon_print_klem) {
            deel("limegreen", false) p_klem();
            deel("silver", false) translate([0, 0, gat_z])
                for (y = [-1, 1]) translate([8, y * 7.8, 0]) boutje();
        }
        deel(kleur_trek, snede) p_trek();
        deel("#77777d", false) p_trekschroef();
    }
    if (!(snede && labels == "houder")) {
        if (!met_schakelaar) deel("firebrick", false) kabel();
        else {                                     // de bruine draad gaat via de schakelaar
            deel(kleur_sw, false) schakelaar_plek() schakelaar_blok();
            deel("#26262a", false) schakelaar_plek() schakelaar_moer();
            deel("silver", false) schakelaar_plek() schakelaar_metaal();
            deel(kleur_knop, false) schakelaar_plek() schakelaar_knop();
            deel("firebrick", false) snoer_kort();
            deel("#8f8f96", false) kous();
            deel("#1f6fb5", false) ader_blauw();
            deel("#8a5428", false) ader_bruin();
            deel("#e8c21c", false) lasverbinding();
            deel("#26262a", false) { schakeldraad_in(); schakeldraad_uit(); }
        }
    }
    if (doorlopend) {
        deel("orange", snede) p_hoog();
    } else {
        deel("orange", snede) p_ring();
        deel("gold", snede) p_mof();
    }
    deel(doorlopend ? "mediumpurple" : "white", snede) p_huls();
    deel(doorlopend ? "#b39ae6" : "#e4e4e4", snede) p_fitkap();
    deel(kleur_blok, snede) p_blok() aansluitblok();
    deel(kleur_messing, snede) p_blok() aansluit_messing();
    deel("silver", false) p_blok() aansluit_schroefjes();
    deel("#1f6fb5", false) p_blok() ader(-1, z_wit - z_top);      // N, blauw
    deel(met_schakelaar ? "#26262a" : "#8a5428", false) p_blok() ader(1, z_wit - z_top);       // L, bruin
    deel("#c3c7cc", snede) p_lamp() lamp_voet();
    deel("#1d1d1f", snede) p_lamp() lamp_isolatie();
    deel(kleur_messing, snede) p_lamp() lamp_contact();
    deel("lemonchiffon", snede) p_lamp() { lamp_vulling(); lamp_bol(); }
    deel(kleur_kap, snede) translate([0, 0, z_kraag]) lampenkap(0);
    deel(kleur_kap_in, snede) translate([0, 0, z_kraag]) lampenkap(1);
    deel("#cfc6ba", snede) translate([0, 0, z_kraag]) kap_slijtage();
    if (toon_klem && !(snede && labels == "houder")) rotate(toon_arm || in_film ? 0 : klem_hoek) {
        deel("lightsteelblue", snede) veerklem();
        deel("silver", snede) klem_schroefjes();
    }
}

// Alleen wat je van buiten ziet; zo blijft de animatie snel
module lamp_buitenkant() {
    deel(kleur_houder) houder();
    if (doorlopend) deel("orange") p_hoog(); else { deel("orange") p_ring(); deel("gold") p_mof(); }
    if (met_schakelaar) { deel("#26262a") schakelaar_plek() schakelaar_moer(); deel(kleur_knop) schakelaar_plek() schakelaar_knop(); }
    deel("#c3c7cc") p_lamp() lamp_voet();
    deel("lemonchiffon") p_lamp() lamp_bol();
    deel(kleur_kap) translate([0, 0, z_kraag]) lampenkap(0);
    deel(kleur_kap_in) translate([0, 0, z_kraag]) lampenkap(1);
    deel("#cfc6ba") translate([0, 0, z_kraag]) kap_slijtage();
    if (toon_klem) { deel("lightsteelblue") veerklem(); deel("silver") klem_schroefjes(); }
}

module arm_delen(snede) if (toon_arm || in_film) {
    arm_bol_draait() deel("#b9bcc2") arm_bol();
    arm_schaart() deel("#b9bcc2") arm_hals();
    arm_latten();  arm_voorarm();  arm_klinknagels();  arm_bouten();  arm_snoeren();  arm_snoer();
    arm_muur() { deel(kleur_arm) arm_bestaand("muurplaat"); deel("#9a9ca1") arm_bestaand("muurschroeven"); }
    arm_zwenkt() { deel(kleur_arm) arm_bestaand("trommel"); deel("#9a9ca1") arm_bestaand("draaipen"); }
    arm_kantelt() { deel(kleur_arm) arm_bestaand("schijf"); deel("#6a5f4c") arm_bestaand("hendel"); }
} else deel("darkgoldenrod", snede) kogel();

// ---------------- labels in de doorsnede ----------------
// Punten zijn [x, z] in de maten van het model; z loopt van de koepel naar de lamp.
function lp(q) = [q[0], -q[1]];
module lijn(a, b, d = 0.5) hull() { translate(lp(a)) circle(d = d, $fn = 8); translate(lp(b)) circle(d = d, $fn = 8); }
module pijlpunt(a, b) {                            // punt in a, komt uit de richting van b
    v = lp(a) - lp(b); m = min(2.2, norm(v) / 2.2);
    translate(lp(a)) rotate(atan2(v[1], v[0])) polygon([[0, 0], [-m, m * 0.35], [-m, -m * 0.35]]);
}
module label_vlak(kleur, y) {                      // met een lichte rand, zodat het ook op donkere delen leesbaar is
    color(kleur) translate([0, y, 0]) rotate([90, 0, 0]) linear_extrude(0.2) children();
    color("white") translate([0, y + 0.2, 0]) rotate([90, 0, 0]) linear_extrude(0.1) offset(r = 0.35, $fn = 8) children();
}
module tekst(t, w, links) translate(lp(t) + [links ? -1 : 1, 0])
    text(w, size = label_grootte, halign = links ? "right" : "left", valign = "center", font = "Liberation Sans:style=Bold");
// maat van a naar b, met een lijntje naar de naam op plek t
module maat(naam, waarde, a, b, t, y = -0.8) {
    c = (a + b) / 2;
    label_vlak("crimson", y) { lijn(a, b, 0.6); pijlpunt(a, b); pijlpunt(b, a); }
    label_vlak("black", y) { lijn(c, t); tekst(t, str(naam, " = ", waarde), t[0] < c[0]); }
}
module wijs(naam, a, t, y = -0.8) label_vlak("black", y) {       // alleen een pijl naar plek a
    lijn(a, t); pijlpunt(a, t); tekst(t, naam, t[0] < a[0]);
}
module melding(w) label_vlak("black", -0.8) translate(lp([0, 182])) text(w, size = label_grootte, halign = "center", font = "Liberation Sans:style=Bold");
module alle_labels() {
    L = -78; R = 78;                               // kolommen links en rechts
    if (zij_vol) melding("Tuimelschakelaar is te diep voor de zijkant: alleen om te bekijken");
    if (labels == "onderdelen") {
        wijs("Houder (printen)", [-19, 14], [L, 4]);
        if (met_schakelaar) {
            if (sw_zij) wijs(sw_naam, [-zij_vlak - 4, zij_z], [L - 4, -8]); else wijs(sw_naam, [-3, -top_h - 4], [L, -22]);
            if (!sw_druk) wijs("Lasverbinding in de bruine draad", [las_x - 1, las_z + 5], [L, 44], -12);
        }
        if (toon_print_klem) wijs("Trekontlasting (printen)", [4, 16], [L, 16], -12);
        wijs("Trekontlaster M10x1 (kopen)", [-5.5, z_top - 2], [L, 30]);
        wijs("Veerklem (bestaand)", [38, 8], [R, -4]);
        wijs("Kogel en arm (bestaand)", [60, 17.5], [R + 4, 8]);
        wijs("Snoer, door de kogel", [84, oor_z + kabel_d/2], [R + 10, 34]);
        wijs("Lampenkap (bestaand)", [48, 69], [R, 60]);
        wijs(doorlopend ? "Hoge ring (printen)" : "Sluitring en mof (printen)", [-23, 70], [L, 62]);
        wijs("E27-fitting (kopen)", [-18, 90], [L, 86]);
        wijs("Ledlamp", [15, 125], [R, 122]);
        wijs("Aansluitblokje in de fitting", [13, z_wit + 6.5], [R, 76]);
        wijs("Contact in het midden (bruin, L)", [2, z_wit + 9.5], [R, 89]);
        wijs("Lipje tegen de zijkant (blauw, N)", [-13.9, z_wit + 18], [L, 102]);
    }
    if (labels == "kap") {
        k = z_kraag;
        maat("kap gat", kap_gat, [-kap_gat/2, k + 1], [kap_gat/2, k + 1], [L, 24]);
        maat("kap rand d", kap_rand_d, [-kap_rand_d/2, k - 1], [kap_rand_d/2, k - 1], [L, 34]);
        wijs(str("kap rand h = ", kap_rand_h), [kap_rand_d/2, k], [R, 40]);
        maat("kap staal", kap_staal, [22.6, k + kap_rand_h], [22.6, k + kap_rand_h + kap_staal], [R, 52]);
        maat("kap hoogte", kap_hoogte, [-72, k], [-72, k + kap_hoogte], [L, k + 60]);
        maat("kap onder d", kap_onder_d, [-kap_onder_d/2, k + kap_hoogte + 4], [kap_onder_d/2, k + kap_hoogte + 4], [12, k + kap_hoogte + 14]);
    }
    if (labels == "hogering") {
        maat("hoog d", hoog_d, [-hoog_d/2, z_ring + hoog_h + 2], [hoog_d/2, z_ring + hoog_h + 2], [L, 90]);
        maat("hoog h", hoog_h, [-hoog_d/2 - 2, z_ring], [-hoog_d/2 - 2, z_ring + hoog_h], [L, 66]);
        maat("hoog voet d", hoog_voet_d, [-hoog_voet_d/2, z_ring + 3.5], [hoog_voet_d/2, z_ring + 3.5], [L, 34]);
        maat("hoog voet dik", hoog_voet_dik, [hoog_voet_d/2, z_ring + lookup(hoog_voet_d/2, kap_schouder)], [hoog_voet_d/2, z_ring + lookup(hoog_voet_d/2, kap_schouder) + hoog_voet_dik], [R, 42]);
    }
    if (labels == "draad") {
        maat("houder h", houder_h, [-27, z_kraag], [-27, z_kraag + houder_h], [L, 42]);
        maat("houder d", houder_d, [-houder_d/2, 58], [houder_d/2, 58], [L, 58]);
        if (doorlopend) maat("bailey bol", bailey_bol, [-bailey_bol/2, z_wit - 1], [bailey_bol/2, z_wit - 1], [L, 72]);
        maat("wit d", wit_d, [-wit_d/2, 90], [wit_d/2, 90], [L, 88]);
        maat("wit kern", wit_kern, [-wit_kern/2, z_wit + 38.5], [wit_kern/2, z_wit + 38.5], [L, 104]);
        maat("centreer h", centreer_h, [20.6, z_kraag], [20.6, z_kraag + centreer_h], [R, 24]);
        wijs(str("centreer speling = ", centreer_speling), [(kap_gat - 0.3)/2, z_kraag + 0.8], [R, 36]);
        maat("diepte", diepte, [houder_d/2 - diepte, 53.5], [houder_d/2, 53.5], [R, 50]);
        wijs(str("speling = ", speling), [houder_d/2 + speling/4, 60], [R, 62]);
        maat("spoed", spoed, [21, 84], [21, 84 + spoed], [R, 82]);
        maat("lamp voet d", lamp_voet_d, [-lamp_voet_d/2, z_wit + 37.5], [lamp_voet_d/2, z_wit + 37.5], [R, 104]);
        maat("lamp voet h", lamp_voet_h, [0, z_wit + 10], [0, z_wit + 10 + lamp_voet_h], [R, 94]);
        if (doorlopend) melding("wit rand d, wit bol d en wit kraag h: zie Maten - sluitring en mof");
    }
    if (labels == "houder") {
        if (sw_top) {
            maat("top hoog", top_h, [12, -top_h], [12, 0], [R, -24]);
            maat("top dik", top_dik, [-8, -top_h], [-8, -top_h + top_dik], [L, -28]);
            maat("gat voor schakelaar", sw[4], [-sw[4]/2, -top_h + 1.5], [sw[4]/2, -top_h + 1.5], [L, -18]);
        } else maat("koepel d", koepel_d, [-koepel_d/2, 0], [koepel_d/2, 0], [L, -18]);
        maat("kop d", kop_d, [-kop_d/2, 3], [kop_d/2, 3], [L, -8]);
        maat("groef1 d", groef1_d, [-groef1_d/2, groef1_z], [groef1_d/2, groef1_z], [L, 2]);
        maat("lijf d", lijf_d, [-lijf_d/2, 14], [lijf_d/2, 14], [L, 12]);
        maat("boring d", boring_d, [-boring_d/2, 27], [boring_d/2, 27], [L, 22], -12);
        maat("groef2 d", groef2_d, [-groef2_d/2, groef2_z], [groef2_d/2, groef2_z], [L, 32]);
        maat("hals d", hals_d, [-hals_d/2, 39.5], [hals_d/2, 39.5], [L, 42]);
        maat("kraag d", kraag_d, [-kraag_d/2, z_kraag - 0.4], [kraag_d/2, z_kraag - 0.4], [L, 52]);
        if (!sw_top) maat("z bodem", z_bodem, [4, 0], [4, z_bodem], [R, -28]);
        if (!sw_top) maat("koepel h", koepel_h, [12, -koepel_h], [12, 0], [R, -19]);
        if (!sw_top) maat("bodem bol", bodem_bol, [-4, z_bodem], [-4, z_bodem + bodem_bol], [R, -10]);
        maat("groef1 z", groef1_z, [25, 0], [25, groef1_z], [R, -1]);
        maat("groef b", groef_b, [21.5, z_kop], [21.5, z_groef1], [R, 8]);
        maat("gat d", gat_d, [19, gat_z - gat_d/2], [19, gat_z + gat_d/2], [R, 17], -2.6);
        wijs(str("gat trechter = ", gat_trechter), [lijf_d/2, gat_z + gat_trechter/2], [R + 8, 48]);
        maat("gat z", gat_z, [29, 0], [29, gat_z], [R + 8, 26]);
        maat("groef2 z", groef2_z, [34, 0], [34, groef2_z], [R + 8, 37]);
        maat("z hals", z_hals, [39, 0], [39, z_hals], [R, 58]);
        maat("z kraag", z_kraag, [44, 0], [44, z_kraag], [R, 67]);
        label_vlak("gray", -0.8) lijn([17, 0], [46, 0], 0.25);      // nulpunt van de hoogtes
    }
    if (labels == "veerklem") {
        g = oor_van + 10;
        maat("oor h", oor_h, [oor_van, oor_z - oor_b/2 - 3], [oor_van + oor_h, oor_z - oor_b/2 - 3], [R, -18]);
        maat("oor gat d", oor_gat_d, [g - oor_gat_d/2, oor_z - oor_gat_af/2], [g + oor_gat_d/2, oor_z - oor_gat_af/2], [R, -8]);
        maat("kom d", kom_d, [kom_x - kom_d/2, oor_z - 4], [kom_x + kom_d/2, oor_z - 4], [R, 3]);
        maat("kogel d", kogel_d, [kom_x, oor_z - kogel_r], [kom_x, oor_z + kogel_r], [R + 4, 14]);
        maat("kogel gat", kogel_gat, [60, oor_z - kogel_gat/2], [60, oor_z + kogel_gat/2], [R + 4, 29], -3.2);
        maat("oor b", oor_b, [48, oor_z - oor_b/2], [48, oor_z + oor_b/2], [R, 40]);
        maat("oor gat af", oor_gat_af, [g - 4, oor_z - oor_gat_af/2], [g - 4, oor_z + oor_gat_af/2], [R, 50]);
        wijs(str("kom diep = ", kom_diep, " (diepte van het kommetje)"), [kom_x - 5, oor_z + 5], [R, 60]);
        maat("strip b", strip_b, [-22, groef1_z - strip_b/2], [-22, groef1_z + strip_b/2], [L, 4]);
        maat("strip dik", strip_dik, [-groef2_d/2 - strip_dik, groef2_z], [-groef2_d/2, groef2_z], [L, 34]);
        wijs(str("klem hoek = ", klem_hoek, " (draait de klem om de houder)"), [-20, groef1_z - 2], [-60, -16]);
    }
    if (labels == "kabel") {
        maat("kabel d", kabel_d, [82, oor_z - kabel_d/2], [82, oor_z + kabel_d/2], [R + 8, 36], -2.6);
        if (toon_print_klem) wijs(str("klem kracht = ", klem_kracht, " (knijpt het snoer samen)"), [8.5, gat_z - 1], [-60, 6], -12);
        maat("trek d", trek_d, [-trek_d/2, z_top - trek_l + trek_draad - 2], [trek_d/2, z_top - trek_l + trek_draad - 2], [L, 18], -2.6);
        maat("trek l", trek_l, [-11, z_top - trek_l + trek_draad], [-11, z_top + trek_draad], [L, 30], -2.6);
        maat("trek draad", trek_draad, [7.5, z_top], [7.5, z_top + trek_draad], [R, 60], -2.6);
        maat("trek gat", trek_gat, [-trek_gat/2, z_top + 3], [trek_gat/2, z_top + 3], [L, 56], -2.6);
        wijs(str("trek schroef = ", trek_schroef, " (schroefje)"), [-6, z_top + trek_z], [L, 42], -4);
    }
    if (labels == "rand") {
        if (doorlopend) melding("Kies bij type fitting: Gladde rand naast het draad");
        else {
            m = z_mof;
            maat("ring d", ring_d, [-ring_d/2, z_ring + 2], [ring_d/2, z_ring + 2], [L, 30]);
            maat("ring voet", ring_voet, [-ring_d/2 - 1, z_ring], [-ring_d/2 - 1, z_ring + ring_voet], [L, 42]);
            maat("ring draad d", ring_draad_d, [-ring_draad_d/2, 60], [ring_draad_d/2, 60], [L, 58]);
            maat("wit bol d", wit_bol_d, [-wit_bol_d/2, z_wit - 2], [wit_bol_d/2, z_wit - 2], [L, 70]);
            maat("wit rand d", wit_rand_d, [-wit_rand_d/2, z_wit + 3], [wit_rand_d/2, z_wit + 3], [L, 82]);
            maat("mof d", mof_d, [-mof_d/2, m + mof_h + 2], [mof_d/2, m + mof_h + 2], [L, 96]);
            maat("ring draad h", ring_draad_h, [22, z_ring + ring_voet], [22, z_ring + ring_h], [R, 44]);
            maat("ring diepte", ring_diepte, [ring_draad_d/2 - ring_diepte, 64], [ring_draad_d/2, 64], [R, 56]);
            maat("mof onder", mof_onder, [27.5, m], [27.5, m + mof_onder], [R, 68]);
            maat("wit kraag h", wit_kraag_h, [18, z_wit], [18, z_wit + wit_kraag_h], [R, 80]);
            maat("mof wit", mof_wit, [27.5, m + mof_onder], [27.5, m + mof_h], [R, 92]);
        }
    }
}

// ---------------- raster in millimeters (alleen bij F5) ----------------
// Ruitjes van 10 mm, dikke lijn per 50 mm. x0..y1 = omvang; het nulpunt ligt op [0, 0].
module ruitjes(x0, x1, y0, y1) for (dik = [false, true])
    color(dik ? "gray" : "silver") linear_extrude(0.05) {
        for (x = [x0 : 10 : x1]) if ((x % 50 == 0) == dik) translate([x - (dik ? 0.2 : 0.1), y0]) square([dik ? 0.4 : 0.2, y1 - y0]);
        for (y = [y0 : 10 : y1]) if ((y % 50 == 0) == dik) translate([x0, y - (dik ? 0.2 : 0.1)]) square([x1 - x0, dik ? 0.4 : 0.2]);
    }
module getal(w, p, h = "center", v = "center", g = 3) color("dimgray") translate([p[0], p[1], 0]) linear_extrude(0.05)
    text(str(w), size = g, halign = h, valign = v, font = "Liberation Sans");
module raster_lamp() {                             // in het vlak van de doorsnede; 0 = top van de koepel en de as
    translate([0, 0.3, top_z]) rotate([90, 0, 0]) {
        ruitjes(-80, 100, -180, 0);
        for (x = [-80 : 10 : 100]) getal(x, [x, 2], v = "bottom");
        for (y = [0 : 10 : 180]) getal(y, [-82, -y], h = "right");
        getal("mm", [-82, 7], h = "right", v = "bottom");
    }
}
module raster_deel(x0, y0, x1, y1, h) {            // hoekje ruitjespapier; 0 = linker- en voorkant van het deel
    X = 10 * ceil((x1 - x0) / 10 - 0.001); Y = 10 * ceil((y1 - y0) / 10 - 0.001); H = 10 * ceil(h / 10 - 0.001);
    translate([x0, y0, -0.1]) {
        ruitjes(0, X, 0, Y);
        for (x = [0 : 10 : X]) getal(x, [x, -2], v = "top");
        for (y = [10 : 10 : Y]) getal(y, [X + 2, y], h = "left");
        color("black") translate([0, -11, 0]) linear_extrude(0.05) text(str("breed ", round((x1 - x0) * 10) / 10,
            "  diep ", round((y1 - y0) * 10) / 10, "  hoog ", round(h * 10) / 10, " mm"), size = 4, font = "Liberation Sans:style=Bold");
        translate([0, Y, 0]) rotate([90, 0, 0]) {
            ruitjes(0, X, 0, H);
            for (y = [10 : 10 : H]) getal(y, [-2, y], h = "right");
        }
    }
}
if (raster && $preview) {
    if (onderdeel == "gemonteerd" || onderdeel == "doorsnede") raster_lamp();
    if (onderdeel == "houder") raster_deel(-kraag_d/2, -kraag_d/2, kraag_d/2, kraag_d/2, z_kraag + houder_h + top_z);
    if (onderdeel == "hogering") raster_deel(-hoog_voet_d/2, -hoog_voet_d/2, hoog_voet_d/2, hoog_voet_d/2, hoog_h);
    if (onderdeel == "trekontlasting") raster_deel(klem_van, -klem_b/2, 22 + klem_tot, klem_b/2, klem_dik);
    if (onderdeel == "proefset") raster_deel(-kraag_d/2, -kraag_d/2, 77.5, kraag_d/2, 12);
    if (onderdeel == "sluitring") raster_deel(-ring_d/2, -ring_d/2, ring_d/2, ring_d/2, ring_h);
    if (onderdeel == "mof") raster_deel(-mof_d/2, -mof_d/2, mof_d/2, mof_d/2, mof_h);
}

if (onderdeel == "gemonteerd" || in_film) rotate([180, 0, 0]) alles();
if (onderdeel == "doorsnede") { rotate([180, 0, 0]) alles(snede = true); alle_labels(); }
// Animatie: FPS 10, Steps 100. Elk deel schuift op zijn beurt naar zijn plek.
module stap(van, tot, weg) {
    f = min(1, max(0, ($t - van) / (tot - van)));  g = f * f * (3 - 2 * f);
    if ($t >= van) translate(weg * (1 - g)) children();
}
module opbouw() {
    deel(kleur_houder, true) houder();
    if (met_schakelaar) stap(0.06, 0.15, [0, 0, 78]) {   // van binnenuit door het gat in de bovenkant
        deel(kleur_sw, false) schakelaar_plek() schakelaar_blok();
        deel("#26262a", false) { schakeldraad_in(); schakeldraad_uit(); }
        deel("silver", false) schakelaar_plek() schakelaar_metaal();
            deel(kleur_knop, false) schakelaar_plek() schakelaar_knop();
        deel("#e8c21c", false) lasverbinding();
    }
    if (sw_druk) stap(0.15, 0.18, sw_zij ? [-30, 0, 0] : [0, 0, -30]) deel("#26262a", false) schakelaar_plek() schakelaar_moer();
    stap(0.18, 0.27, [75, 0, 0]) {
        deel("lightsteelblue", true) veerklem();
        deel("silver", true) klem_schroefjes();
        deel("darkgoldenrod", true) kogel();
    }
    stap(0.30, 0.39, [0, 0, 70]) {
        deel("limegreen", false) p_klem();
        deel("silver", false) translate([0, 0, gat_z]) for (y = [-1, 1]) translate([8, y * 7.8, 0]) boutje();
    }
    stap(0.30, 0.39, [90, 0, 0]) if (!met_schakelaar) deel("firebrick", false) kabel(); else {
        deel("firebrick", false) snoer_kort();
        deel("#1f6fb5", false) ader_blauw();
        deel("#8a5428", false) ader_bruin();
    }
    stap(0.42, 0.51, [0, 0, 130]) {
        deel(kleur_kap, true) translate([0, 0, z_kraag]) lampenkap(0);
        deel(kleur_kap_in, true) translate([0, 0, z_kraag]) lampenkap(1);
    }
    stap(0.54, 0.64, [0, 0, 130]) {
        deel(kleur_trek, true) p_trek();
        deel("#77777d", false) p_trekschroef();
        deel("mediumpurple", true) p_huls();
        deel("#b39ae6", true) p_fitkap();
        deel(kleur_blok, true) p_blok() aansluitblok();
        deel(kleur_messing, true) p_blok() aansluit_messing();
        deel("silver", false) p_blok() aansluit_schroefjes();
        deel("#1f6fb5", false) p_blok() ader(-1, z_wit - z_top);
        if (met_schakelaar) deel("#8f8f96", false) kous();
        deel(met_schakelaar ? "#26262a" : "#8a5428", false) p_blok() ader(1, z_wit - z_top);
    }
    stap(0.68, 0.77, [0, 0, 100]) deel("orange", true) p_hoog();
    stap(0.81, 0.92, [0, 0, 110]) {
        deel("#c3c7cc", true) p_lamp() lamp_voet();
        deel("#1d1d1f", true) p_lamp() lamp_isolatie();
        deel(kleur_messing, true) p_lamp() lamp_contact();
        deel("lemonchiffon", true) p_lamp() { lamp_vulling(); lamp_bol(); }
    }
}
if (onderdeel == "opbouw") rotate([180, 0, 0]) opbouw();
if (onderdeel == "los") rotate([180, 0, 0]) {
    color(kleur_houder) houder();
    if (met_schakelaar) translate(sw_zij ? [-45, 0, 0] : [0, 0, -38]) {
        color(kleur_sw) schakelaar_plek() schakelaar_blok();
        color("#26262a") schakelaar_plek() schakelaar_moer();
        color("silver") schakelaar_plek() schakelaar_metaal();
        color(kleur_knop) schakelaar_plek() schakelaar_knop();
    }
    if (toon_klem) rotate(klem_hoek) {             // schuift recht voor het kabelgat op de houder
        color("lightsteelblue") translate([55, 0, 0]) veerklem();
        color("darkgoldenrod") translate([85, 0, 0]) kogel();
    }
    for (laag = [0, 1]) color([kleur_kap, kleur_kap_in][laag]) render() translate([0, 0, 85])
        difference() { lampenkap(laag); translate([-100, 0, -1]) cube([200, 100, 200]); }
    if (doorlopend) {
        color("orange") translate([0, 0, 225]) hogering();
        color("mediumpurple") translate([0, 0, 285]) bailey();
    } else {
        color("orange") translate([0, 0, 225]) sluitring();
        color("gold") translate([0, 0, 262]) mof();
        color("white") translate([0, 0, 325]) witte_fitting();
    }
    translate([0, 0, doorlopend ? 345 : 385]) {
        color("#c3c7cc") render() lamp_voet();
        color("#1d1d1f") lamp_isolatie();
        color(kleur_messing) lamp_contact();
        color("lemonchiffon") render() { lamp_vulling(); lamp_bol(); }
    }
}
if (onderdeel == "klem_detail") {                  // links uit elkaar, rechts gemonteerd
    klem_detail(los = 8);
    translate([0, 45, 0]) klem_detail();
}
module trek_detail(los = 0) {                      // fitting op zijn kop, zoals hij hangt
    color("mediumpurple") render() bailey();
    translate([0, 0, -16 - los]) {
        color(kleur_trek) render() trekontlaster();
        color("#77777d") render() translate([-los * 0.6, 0, 0]) trekschroef();
    }
    color("firebrick") translate([0, 0, -62]) cylinder(d = kabel_d, h = 50, $fn = 40);
}
if (onderdeel == "blok_detail") for (k = [0, 1])   // links de draadkant, rechts de lampkant
    translate([k * 45, 0, 0]) rotate([k * 180, 0, 0]) rotate([180, 0, 0]) {
        color(kleur_blok) render() aansluitblok();
        color(kleur_messing) render() aansluit_messing();
        color("silver") aansluit_schroefjes();
        for (j = [-1, 1]) color(j < 0 ? "#1f6fb5" : "#8a5428") translate([j * klem_x, 0, -14]) cylinder(d = 1.8, h = 17, $fn = 24);
    }
if (onderdeel == "trek_detail") rotate([180, 0, 0]) {   // links uit elkaar, rechts gemonteerd
    trek_detail(los = 16);
    translate([60, 0, 0]) trek_detail();
}
if (onderdeel == "houder") color(kleur_houder) translate([0, 0, z_kraag + houder_h]) rotate([180, 0, 0]) houder();
if (onderdeel == "hogering") color("orange") translate([0, 0, hoog_h]) rotate([180, 0, 0]) hogering();   // schuine kant boven
if (onderdeel == "sluitring") color("orange") sluitring();
if (onderdeel == "mof") color("gold") translate([0, 0, mof_h]) rotate([180, 0, 0]) mof();
if (onderdeel == "trekontlasting") color("limegreen") {                // buitenkant op het bed
    translate([0, 0, klem_dik]) rotate([180, 0, 0]) klemhelft(false);
    translate([22, 0, klem_dik]) rotate([180, 0, 0]) klemhelft(true);
}
if (onderdeel == "proefset") proefset();
if (onderdeel == "proeftop") translate([0, 0, 1]) rotate([180, 0, 0]) intersection() {   // zelfde stand als de houder
    houder();
    translate([-50, -50, -30]) cube([100, 100, 31]);
}
