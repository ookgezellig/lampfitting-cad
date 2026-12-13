// ============================================================
// Nieuwe houder + hoge schroefmof voor een moderne E27-fitting
// Versie 1
//
// Zo zet je hem in elkaar:
//  1. Draai de mof vanaf de OPEN kant op de witte fitting, tot hij
//     stuit op de gladde rand bij de bolle kant.
//  2. Steek de bolle kant in de houder en draai de mof op de houder.
//     De mof trekt de fitting vast tegen de houder.
//
// Beide draden hebben spoed 2.5. Het draad op de houder is dikker,
// omdat de mof over de gladde rand van de fitting heen moet.
//
//   [S] = schuifmaat  [F] = uit foto's  [T] = maattekening E27
// F5 = voorbeeld, F6 = definitief, F7 = STL opslaan.
// ============================================================

/* [Wat wil je zien?] */
onderdeel = "gemonteerd"; // [gemonteerd:Alles gemonteerd, doorsnede:Doorsnede gemonteerd, los:Onderdelen uit elkaar, houder:Alleen houder - printstand, mof:Alleen schroefmof - printstand, proefring:Proefring voor de witte fitting, proefhouder:Proefstuk draad houder]

/* [Witte E27-fitting] */
wit_d       = 39.6;  // [T] buitendiameter draad; NAMETEN met schuifmaat
wit_kern    = 37.9;  // [T] kern van het draad
wit_rand_d  = 39.6;  // [F] gladde rand bij de bolle kant
wit_bol_d   = 34.5;  // [F] bolle kabelkant; NAMETEN
wit_kraag_h = 4.8;   // [F] van onderkant rand tot begin draad
wit_speling = 0.5;   // speling in diameter; mof te strak? maak groter

/* [Draad tussen houder en mof] */
spoed        = 2.5;
houder_d     = 42;   // buitendiameter draad op de houder
houder_h     = 12.5; // hoogte draad op de houder (5 windingen)
houder_diepte = 1.0;
houder_speling = 0.5;

/* [Mof] */
mof_d    = 47;       // buitendiameter
mof_wit  = 14;       // draadlengte op de witte fitting
mof_onder = 14.5;    // deel over de houder en de gladde rand
ribbels  = 0;        // 0 = gladde, rechte buitenkant; 16 = met grip
ribbel_uit = 0.8;

/* [Houder - zoals de oude] */
kap_d     = 40.3;  // [F]
groef1_d  = 38.8;  // [F]
lijf_d    = 40.8;  // [F]
groef2_d  = 39.4;  // [F]
hals_d    = 41.3;  // [F]
kraag_d   = 46.0;  // [F]
z_kap     = 6.0;   // [F]
z_groef1  = 11.3;  // [F]
z_lijf    = 31.5;  // [F]
z_groef2  = 35.7;  // [F]
z_hals    = 41.5;  // [F]
z_kraag   = 46.2;  // [F]
koepel_h  = 9.0;   // [F]
koepel_d  = 34.8;  // [F]
boring_d  = 35.2;  // [S]
z_bodem   = -6.6;  // diepste punt binnenin
bodem_bol = 10.5;
gat_d     = 10;    // [F] rond gat
gat_z     = 21.4;  // [F]

/* [Hidden] */
$fn = 144;
eps = 0.01;

mond_d   = wit_bol_d + 1.9;                 // opening waar de bolle kant in zakt
mond_h   = 6;                               // zo ver loopt die opening door onder de kraag
wit_moer = wit_d + wit_speling;             // binnendraad voor de fitting
wit_moer_diepte = (wit_d - wit_kern) / 2;
h_moer   = houder_d + houder_speling;       // binnendraad voor de houder
mof_h    = mof_onder + mof_wit;
rand_top = z_kraag + houder_h;              // hier rust de fitting op

assert(h_moer - 2 * houder_diepte >= wit_rand_d + 0.6, "Mof kan niet over de gladde rand van de fitting");
assert((houder_d - 2 * houder_diepte - mond_d) / 2 >= 1.5, "Wand achter het draad van de houder te dun");
assert((mof_d - h_moer) / 2 >= 2, "Wand van de mof te dun");
echo(str("Wand achter het draad van de houder: ", (houder_d - 2 * houder_diepte - mond_d) / 2, " mm"));
echo(str("Wand van de mof: ", (mof_d - h_moer) / 2, " mm, hoogte mof: ", mof_h, " mm"));
echo(str("Ruimte tussen mof en kraag: ", houder_h + wit_kraag_h - mof_onder, " mm"));

// Rechts schroefdraad, punt voor punt opgebouwd.
// vorm 1 = golf, vorm 2 = smalle ribbel zoals op de witte fitting
module draadstaaf(d, h, diepte, vorm = 1) {
    n = 144;
    m = ceil(h / spoed * 16);
    punten = [for (j = [0 : m], i = [0 : n - 1])
        let (z = h * j / m, a = 360 * i / n,
             r = d / 2 - diepte * (1 - pow((1 + cos(a - 360 * z / spoed)) / 2, vorm)))
        [r * cos(a), r * sin(a), z]];
    polyhedron(punten, concat(
        [[for (i = [0 : n - 1]) i]],
        [[for (i = [n - 1 : -1 : 0]) m * n + i]],
        [for (j = [0 : m - 1], i = [0 : n - 1], t = [0, 1]) let (k = (i + 1) % n)
            t == 0 ? [j*n + i, (j+1)*n + i, (j+1)*n + k]
                   : [j*n + i, (j+1)*n + k, j*n + k]]), convexity = 10);
}

module buitendraad(d, h, diepte) {           // met schuine kop
    s = diepte + 0.2;
    intersection() {
        draadstaaf(d, h, diepte);
        union() {
            cylinder(d = d + 1, h = h - s);
            translate([0, 0, h - s - eps]) cylinder(d1 = d + 0.4, d2 = d - 2 * diepte, h = s + 2 * eps);
        }
    }
}

// ---------------- houder ----------------
module houder() {
    koepel_r = (pow(koepel_d / 2, 2) + pow(koepel_h, 2)) / (2 * koepel_h);
    bol_r    = (pow(boring_d / 2, 2) + pow(bodem_bol, 2)) / (2 * bodem_bol);
    z_mond   = z_kraag - mond_h;
    z_over   = (mond_d - boring_d) / 2;
    difference() {
        union() {
            intersection() {
                translate([0, 0, koepel_r - koepel_h]) sphere(r = koepel_r);
                translate([0, 0, -koepel_h - 1]) cylinder(d = kap_d, h = koepel_h + 2);
            }
            rotate_extrude() polygon([
                [0, 0], [kap_d/2, 0], [kap_d/2, z_kap],
                [groef1_d/2, z_kap], [groef1_d/2, z_groef1],
                [lijf_d/2, z_groef1], [lijf_d/2, z_lijf],
                [groef2_d/2, z_lijf], [groef2_d/2, z_groef2],
                [hals_d/2, z_groef2], [hals_d/2, z_hals],
                for (t = [0.1 : 0.1 : 1]) [hals_d/2 + (kraag_d - hals_d)/2 * sin(90 * t),
                                           z_hals + (z_kraag - z_hals) * t],
                [0, z_kraag]]);
            translate([0, 0, z_kraag - eps]) buitendraad(houder_d, houder_h + eps, houder_diepte);
        }
        // binnenruimte met bolle, dichte bodem
        translate([0, 0, z_bodem + bodem_bol]) cylinder(d = boring_d, h = 100);
        intersection() {
            translate([0, 0, z_bodem + bol_r]) sphere(r = bol_r);
            translate([0, 0, z_bodem - 1]) cylinder(d = boring_d, h = bodem_bol + 1 + eps);
        }
        // wijdere mond voor de bolle kant van de fitting
        translate([0, 0, z_mond - z_over]) cylinder(d1 = boring_d, d2 = mond_d, h = z_over + eps);
        translate([0, 0, z_mond]) cylinder(d = mond_d, h = 100);
        // rond gat
        translate([0, 0, gat_z]) rotate([0, 90, 0]) cylinder(d = gat_d, h = lijf_d, $fn = 72);
    }
}

// ---------------- schroefmof ----------------
// z = 0 is de kant van de houder
module mof() {
    difference() {
        union() {
            rotate_extrude() polygon([[0, 0], [mof_d/2 - 0.8, 0], [mof_d/2, 0.8],
                [mof_d/2, mof_h - 0.8], [mof_d/2 - 0.8, mof_h], [0, mof_h]]);
            if (ribbels > 0) for (i = [0 : ribbels - 1]) rotate(i * 360 / ribbels)
                translate([mof_d/2 + ribbel_uit - 2, 0, 2]) cylinder(r = 2, h = mof_h - 4, $fn = 40);
        }
        // onder: draad voor de houder, loopt ook om de gladde rand
        translate([0, 0, -spoed]) draadstaaf(h_moer, mof_onder + spoed, houder_diepte);
        translate([0, 0, -eps]) cylinder(d1 = h_moer + 0.6, d2 = h_moer - 2 * houder_diepte, h = houder_diepte + 0.3);
        // boven: draad voor de witte fitting; de overgang drukt op de rand
        translate([0, 0, mof_onder - eps]) draadstaaf(wit_moer, mof_wit + 1, wit_moer_diepte);
        translate([0, 0, mof_h - wit_moer_diepte - 0.3])
            cylinder(d1 = wit_moer - 2 * wit_moer_diepte, d2 = wit_moer + 0.6, h = wit_moer_diepte + 0.3 + eps);
    }
}

// ---------------- proefstukken ----------------
module proefring() {
    difference() {
        cylinder(d = 45, h = 8);
        translate([0, 0, -1]) draadstaaf(wit_moer, 10, wit_moer_diepte);
        for (k = [0, 1]) translate([0, 0, k * 8]) mirror([0, 0, k]) translate([0, 0, -eps])
            cylinder(d1 = wit_moer + 0.6, d2 = wit_moer - 2 * wit_moer_diepte, h = wit_moer_diepte + 0.3);
    }
}

module proefhouder() {
    difference() {
        union() {
            cylinder(d = kraag_d, h = 2);
            translate([0, 0, 2 - eps]) buitendraad(houder_d, houder_h, houder_diepte);
        }
        translate([0, 0, -1]) cylinder(d = mond_d, h = 40);
    }
}

// ---------------- witte fitting, alleen ter illustratie ----------------
// z = 0 is het vlak dat op de houder rust
module witte_fitting() {
    difference() {
        union() {
            translate([0, 0, -18]) rotate_extrude() polygon([[0, 0], [7, 0],
                for (a = [0 : 10 : 90]) [7 + (wit_bol_d/2 - 7) * sin(a), 14 * (1 - cos(a))],
                [wit_bol_d/2, 18 + eps], [0, 18 + eps]]);
            cylinder(d = 38, h = 2 + eps);
            translate([0, 0, 2]) cylinder(d = wit_rand_d, h = wit_kraag_h - 2);
            translate([0, 0, wit_kraag_h - eps]) draadstaaf(wit_d, 29, (wit_d - wit_kern) / 2, 2);
            translate([0, 0, wit_kraag_h + 29 - 2 * eps]) cylinder(d = wit_kern, h = 5);
        }
        translate([0, 0, 8]) cylinder(d = 33, h = 60);
        translate([0, 0, -19]) cylinder(d = 10, h = 10);
    }
}

// stand waarin de mof strak tegen de gladde rand zit
mof_z = rand_top + wit_kraag_h - mof_onder;
module mof_op_houder() {
    // draaihoek zodat beide draden op de houder in elkaar grijpen
    translate([0, 0, mof_z]) rotate(360 * (mof_z - spoed - z_kraag) / spoed) mof();
}
module wit_op_houder() {
    // fitting draait mee met de mof
    translate([0, 0, rand_top]) rotate(360 * (mof_z - spoed - z_kraag) / spoed) witte_fitting();
}

module gemonteerd() {
    color("dimgray") houder();
    color("orange") mof_op_houder();
    color("white") wit_op_houder();
}

if (onderdeel == "gemonteerd") gemonteerd();
if (onderdeel == "doorsnede") difference() {
    gemonteerd();
    translate([-100, -200, -50]) cube([200, 200, 250]);
}
if (onderdeel == "los") {
    color("dimgray") houder();
    color("orange") translate([0, 0, rand_top + 28]) mof();
    color("white") translate([0, 0, rand_top + 85]) witte_fitting();
}
if (onderdeel == "houder") translate([0, 0, rand_top]) rotate([180, 0, 0]) houder();
if (onderdeel == "mof") translate([0, 0, mof_h]) rotate([180, 0, 0]) mof();   // kant van de fitting op het bed
if (onderdeel == "proefring") proefring();
if (onderdeel == "proefhouder") proefhouder();
