// ============================================================
// Koppelstuk: oude lamphouder -> moderne fitting (E27 of E14)
// Versie 4
//
// LET OP: gebruik voor E27 het bestand schroefmof.scad. Het model "e27" hier past
// niet op een fitting met een gladde rand tussen het draad en de bolle kant.
//
// De ring schroeft op het draad dat nog op de houder zit. Aan de
// bovenkant draait de moderne fitting erin. De schroefring van de
// fitting zet alles vast, als contramoer.
//
//   [S] = schuifmaat   [F] = uit foto's   [N] = leveranciersmaat
// F5 = voorbeeld, F6 = definitief, F7 = STL opslaan.
// ============================================================

/* [Wat wil je zien?] */
onderdeel = "gemonteerd"; // [gemonteerd:Gemonteerd op de houder, doorsnede:Doorsnede gemonteerd, koppelstuk:Alleen koppelstuk - printstand, testringen:Drie testringen om de passing te proberen]

model = "e27"; // [e27:E27-fitting - hoge ring, ringdraad:E14-fitting - met draad voor de oude ring, compact:E14-fitting - zo laag mogelijk]

/* [Draad van de houder] */
// oud = originele bakelieten houder; modern = geprinte houder uit versie 3
// oud = spoed 2.1 (schuifmaat en foto's); oud25 = als testring 2 beter past
houder_draad = "oud"; // [oud:Originele houder - 39.8 x 2.1, oud25:Originele houder - 39.8 x 2.5, modern:Geprinte houder - 40 x 2.5]
breuk_hoog   = 16;    // [F] ruimte voor het hoogste punt van de breukrand boven de kraag
houder_speling = 0.6; // speling in diameter op de houder

/* [E27-fitting] */
e27_d       = 39.6;   // [N] buitendiameter draad (tekening: 39.6 +0.3)
e27_spoed   = 2.5;    // [N]
e27_kern    = 37.9;   // [N] kern van het draad (tekening: 37.9 +/- 0.2)
e27_speling = 0.8;    // ruimte in diameter: 0.3 tolerantie + 0.5 speling
e27_h       = 16;     // draadlengte waarmee de fitting in de ring zit
e27_bol_d   = 33.7;   // [F] diameter van de bolle kabelkant; NAMETEN
tussen_h    = 5;      // stuk tussen beide draden; groter = fitting zit hoger

/* [E14-fitting] */
e14_d       = 28;     // [N] buitendiameter draad
e14_spoed   = 2;      // [N]
e14_diepte  = 1.2;    // diepte van het draad
e14_speling = 0.5;    // speling in diameter

/* [Vorm] */
kap_d    = 46;        // [F] buitendiameter, gelijk aan de kraag van de houder
hals_h   = 13;        // lengte van het draad voor de grote ring
bus_h    = 13;        // draadlengte voor de E14-fitting bij het compacte model
bus_wand = 2.2;       // wand van de bus bij het compacte model

/* [Hidden] */
$fn = 144;
eps = 0.01;
boring_d = 35.2;      // [S] binnendiameter van de houder

oud      = houder_draad != "modern";
h_d      = oud ? 39.8 : 39.6;
h_spoed  = houder_draad == "oud" ? 2.1 : 2.5;
h_diepte = oud ? 0.8  : 0.85;
e27_diepte = (e27_d + e27_speling - (e27_kern + 0.6)) / 2;   // binnendraad in het koppelstuk

deksel   = model == "compact" ? 3 : 4;
schouder = breuk_hoog + deksel;                       // bovenkant van de kap
totaal   = model == "e27" ? breuk_hoog + tussen_h + e27_h
         : model == "compact" ? schouder : schouder + hals_h;
gat_groot = h_d + houder_speling;                     // draad op de houder
gat_e14   = e14_d + e14_speling;
bus_d     = gat_e14 + 2 * bus_wand;

assert((kap_d - gat_groot) / 2 >= 2, "Wand van de kap is te dun");
assert(model != "compact" || bus_d <= (oud ? 35.2 : 34.9) - 0.4, "Bus past niet in de boring");
doorlaat = e27_bol_d + 2.8;                           // gat waar de bolle kant door zakt
assert(model != "e27" || tussen_h >= 1, "tussen_h moet minstens 1 mm zijn");
assert(model != "e27" || e27_bol_d + 0.5 <= (oud ? 35.2 : 34.9),
       "Bolle kant van de E27-fitting past niet in de houder");
echo(str("Hoogte koppelstuk: ", totaal, " mm"));
echo(str("Wand van de kap: ", (kap_d - gat_groot) / 2, " mm"));

// Rond, rechts schroefdraad, punt voor punt opgebouwd
module draadstaaf(d, h, spoed, diepte) {
    r_mid = d / 2 - diepte / 2;
    n = 144;
    m = ceil(h / spoed * 16);
    punten = [for (j = [0 : m], i = [0 : n - 1])
        let (z = h * j / m, a = 360 * i / n,
             r = r_mid + diepte / 2 * cos(a - 360 * z / spoed))
        [r * cos(a), r * sin(a), z]];
    polyhedron(punten, concat(
        [[for (i = [0 : n - 1]) i]],
        [[for (i = [n - 1 : -1 : 0]) m * n + i]],
        [for (j = [0 : m - 1], i = [0 : n - 1], t = [0, 1]) let (k = (i + 1) % n)
            t == 0 ? [j*n + i, (j+1)*n + i, (j+1)*n + k]
                   : [j*n + i, (j+1)*n + k, j*n + k]]), convexity = 10);
}

// Draad met schuine kop, zodat een ring makkelijk pakt
module buitendraad(d, h, spoed, diepte) {
    s = diepte + 0.2;
    intersection() {
        draadstaaf(d, h, spoed, diepte);
        union() {
            cylinder(d = d + 1, h = h - s);
            translate([0, 0, h - s - eps])
                cylinder(d1 = d + 0.4, d2 = d - 2 * diepte, h = s + 2 * eps);
        }
    }
}

// z = 0 is de bovenkant van de kraag van de houder
module koppelstuk() {
    if (model == "e27") koppelstuk_e27();
    else if (model == "compact") koppelstuk_compact();
    else koppelstuk_ringdraad();
}

// Hoge ring: onder draad voor de oude houder, boven draad voor E27
module koppelstuk_e27() {
    z2    = breuk_hoog + tussen_h;
    gat   = e27_d + e27_speling;
    r_kern = gat_groot / 2 - h_diepte;
    difference() {
        rotate_extrude() polygon([[0, 0], [kap_d/2, 0], [kap_d/2, totaal - 0.8],
                                  [kap_d/2 - 0.8, totaal], [0, totaal]]);
        translate([0, 0, -eps]) holte_houder();
        // richel tussen beide draden: aanslag voor de fitting, schuin van onderen
        translate([0, 0, breuk_hoog - 2 * eps])
            cylinder(r1 = r_kern, r2 = doorlaat / 2, h = r_kern - doorlaat / 2);
        translate([0, 0, breuk_hoog]) cylinder(d = doorlaat, h = tussen_h + 1);
        translate([0, 0, z2]) draadstaaf(gat, e27_h + 1, e27_spoed, e27_diepte);
        translate([0, 0, totaal - e27_diepte - 0.3])
            cylinder(d1 = gat - 2 * e27_diepte, d2 = gat + 0.6, h = e27_diepte + 0.3 + eps);
    }
}

// Uitsparing voor het draad van de houder
module holte_houder() {
    draadstaaf(gat_groot, breuk_hoog, h_spoed, h_diepte);
    translate([0, 0, -eps])
        cylinder(d1 = gat_groot + 0.6, d2 = gat_groot - 2 * h_diepte, h = h_diepte + 0.3);
}

module afgeronde_kap() {
    rotate_extrude() polygon([[0, 0], [kap_d/2, 0], [kap_d/2, schouder - 0.8],
                              [kap_d/2 - 0.8, schouder], [0, schouder]]);
}

module koppelstuk_compact() {
    difference() {
        union() {
            difference() { afgeronde_kap(); translate([0, 0, -eps]) holte_houder(); }
            // bus steekt in de boring van de houder
            translate([0, 0, totaal - bus_h]) cylinder(d = bus_d, h = bus_h - 1);
        }
        gat_voor_e14(totaal - bus_h, bus_h);
    }
}

module koppelstuk_ringdraad() {
    difference() {
        union() {
            rotate_extrude() polygon([[0, 0], [kap_d/2, 0], [kap_d/2, schouder], [0, schouder]]);
            translate([0, 0, schouder - eps]) buitendraad(h_d, hals_h + eps, h_spoed, h_diepte);
        }
        translate([0, 0, -eps]) holte_houder();
        // schuine overgang, zodat er zonder ondersteuning geprint kan worden
        r1 = (gat_groot - 2 * h_diepte) / 2;
        r2 = gat_e14 / 2 - e14_diepte;
        translate([0, 0, breuk_hoog - 2 * eps]) cylinder(r1 = r1, r2 = r2, h = r1 - r2);
        gat_voor_e14(breuk_hoog, deksel + hals_h);
    }
}

module gat_voor_e14(z, h) {
    translate([0, 0, z - 1]) draadstaaf(gat_e14, h + 2, e14_spoed, e14_diepte);
    for (s = [0, 1]) translate([0, 0, s ? z + h + eps : z - eps]) mirror([0, 0, s])
        cylinder(d1 = gat_e14 + 0.4, d2 = gat_e14 - 2 * e14_diepte, h = e14_diepte + 0.2);
}

// ------------------------------------------------------------
// Alleen ter illustratie, niet om te printen
// ------------------------------------------------------------
stomp = 10;   // zoveel draad staat er nog (laagste punt van de breuk)

module voorbeeld_houder() {
    translate([0, 0, -46.2]) difference() {
        union() {
            rotate_extrude() polygon([[0,-9],[6,-8.1],[12,-5.4],[17.4,0],[20.15,0],[20.15,6],
                [19.4,6],[19.4,11.3],[20.4,11.3],[20.4,31.5],[19.7,31.5],[19.7,35.7],
                [20.65,35.7],[20.65,41.5],[22,43],[23,46.2],[0,46.2]]);
            translate([0, 0, 46.2]) draadstaaf(h_d, oud ? stomp : 12, h_spoed, h_diepte);
        }
        translate([0, 0, 2]) cylinder(d = oud ? boring_d : 34.9, h = 80);
        translate([0, 0, 21.4]) rotate([0, 90, 0]) cylinder(d = 10, h = 30);
    }
}

module voorbeeld_e14(boven = 14) {   // boven = hoeveel de fitting uitsteekt
    translate([0, 0, totaal + boven - 53]) difference() {
        union() {
            cylinder(d = 21.5, h = 13);
            translate([0, 0, 13 - eps]) draadstaaf(e14_d, 40, e14_spoed, e14_diepte);
            // schroefring als contramoer op het koppelstuk
            translate([0, 0, 53 - boven]) { cylinder(d = 35, h = 2); cylinder(d = 32, h = 8); }
        }
        translate([0, 0, 25]) cylinder(d = 24, h = 40);
    }
}

module voorbeeld_e27() {
    bol_h = 20;                                  // [F] hoogte van de bolle kant
    translate([0, 0, breuk_hoog + tussen_h + 0.2]) difference() {
        union() {
            translate([0, 0, -bol_h]) rotate_extrude() polygon([[0, 0], [10, 0],
                for (a = [20 : 10 : 90]) [10 + (e27_bol_d/2 - 10) * sin(a), 13 * (1 - cos(a))],
                [e27_bol_d/2, bol_h + eps], [0, bol_h + eps]]);
            draadstaaf(e27_d, 35, e27_spoed, (e27_d - e27_kern) / 2);
            // schroefring als contramoer, hier klemt ook de lampenkap
            translate([0, 0, e27_h - 0.1]) { cylinder(d = 57, h = 3); cylinder(d = 45, h = 12); }
        }
        translate([0, 0, 5]) cylinder(d = 32, h = 40);
        translate([0, 0, -bol_h - 1]) cylinder(d = 10, h = 10);
    }
}

module gemonteerd() {
    color("dimgray") voorbeeld_houder();
    color("orange") koppelstuk();
    color("steelblue") if (model == "e27") voorbeeld_e27(); else voorbeeld_e14();
}

// Testring: 1, 2 of 3 inkepingen aan de buitenkant als herkenning
module testring(d, speling, spoed, diepte, inkepingen) {
    h = 8;
    g = d + speling;
    difference() {
        cylinder(d = kap_d, h = h);
        translate([0, 0, -1]) draadstaaf(g, h + 2, spoed, diepte);
        for (k = [0, 1]) translate([0, 0, k * h]) mirror([0, 0, k]) translate([0, 0, -eps])
            cylinder(d1 = g + 0.6, d2 = g - 2 * diepte, h = diepte + 0.3);
        for (i = [0 : inkepingen - 1]) rotate(i * 12) translate([kap_d / 2, 0, -1])
            cylinder(r = 1.2, h = h + 2, $fn = 24);
    }
}

module testringen() {
    testring(39.8, houder_speling, 2.1, 0.8, 1);                                 // oude houder, 2.1
    translate([50, 0, 0])  testring(39.8, houder_speling, 2.5, 0.8, 2);          // oude houder, 2.5
    translate([100, 0, 0]) testring(e27_d, e27_speling, e27_spoed, e27_diepte, 3); // moderne E27-fitting
}

if (onderdeel == "testringen") testringen();
if (onderdeel == "gemonteerd") gemonteerd();
if (onderdeel == "doorsnede") difference() {
    gemonteerd();
    translate([-100, -200, -100]) cube([200, 200, 250]);
}
// compact print je met de platte bovenkant op het bed
if (onderdeel == "koppelstuk") {
    if (model == "compact") translate([0, 0, totaal]) rotate([180, 0, 0]) koppelstuk();
    else koppelstuk();
}
