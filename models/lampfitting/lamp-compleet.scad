// ============================================================
// Complete lamp: houder + hoge ring + trekontlasting
// voor de bestaande lampenkap en een moderne E27-fitting
// Versie 6
//
// Standaard: fitting met doorlopend draad, zoals Bailey 141122
//  1. Steek het draad van de HOUDER van buiten door het gat in de kap.
//  2. Voer de kabel door het gat van de houder en door de kap. Schroef de
//     TREKONTLASTING om de buitenmantel en sluit de fitting aan.
//  3. Draai de HOGE RING ver op de fitting.
//  4. Zet de fitting tegen de houder, houd hem stil en draai alleen de ring
//     naar de houder toe, tot hij de kap vastklemt. De kabel draait niet mee.
//  5. Draai de schroefring van de fitting er als contramoer tegenaan.
//
// Fitting met gladde rand (de witte): kies type_fitting "rand". Dan heb je
// een sluitring en een mof nodig in plaats van de hoge ring.
//
// Alle draden hebben de moderne spoed van 2.5 mm.
//   [S] = schuifmaat  [F] = uit foto's  [T] = maattekening E27
// F5 = voorbeeld, F6 = definitief, F7 = STL opslaan.
// ============================================================

/* [Wat wil je zien?] */
onderdeel = "doorsnede"; // [doorsnede:Doorsnede van de hele lamp, gemonteerd:Hele lamp van buiten, los:Onderdelen uit elkaar, klem_detail:Trekontlasting van dichtbij, houder:PRINT - houder, hogering:PRINT - hoge ring, trekontlasting:PRINT - trekontlasting, proefset:PRINT - proefstukjes, sluitring:PRINT - sluitring (alleen fitting met rand), mof:PRINT - mof (alleen fitting met rand)]
type_fitting = "doorlopend"; // [doorlopend:Draad loopt door tot boven (Bailey 141122), rand:Gladde rand naast het draad (witte fitting)]

/* [Lampenkap (dummy, niet printen)] */
kap_gat     = 42.5;  // [S] binnenmaat van het gat
kap_rand_d  = 44;    // [S] buitenkant van het opstaande randje
kap_rand_h  = 0;     // extra hoogte als het randje boven de kap uitsteekt
kap_staal   = 2;     // [S] dikte van het metaal bij het gat
kap_hoogte  = 120;   // [S] totale hoogte, ongeveer
kap_onder_d = 135;   // [F] onderkant, ongeveer

/* [Hoge ring] */
hoog_d = 50;         // rechte, gladde buitenkant
hoog_h = 30;         // hoogte

/* [E27-fitting] */
wit_d       = 39.6;  // [T] buitendiameter draad; NAMETEN
wit_kern    = 37.9;  // [T]
wit_rand_d  = 39.6;  // [F] gladde rand naast het draad; NAMETEN
wit_bol_d   = 34.5;  // [F] bolle kabelkant (Bailey ca. 33, witte ca. 34.5); NAMETEN
wit_kraag_h = 4.8;   // [F] van onderkant rand tot begin draad

/* [Schroefdraad] */
spoed     = 2.5;
houder_d  = 39.4;    // draad op de houder, moet door het gat van de kap
houder_h  = 16;      // hoogte van dat draad
diepte    = 0.85;    // diepte E27-draad (tekening)
speling   = 0.5;     // speling in diameter; te strak? maak groter

centreer_h = 1.2;    // randje op de houder dat de kap in het midden houdt
centreer_speling = 0.6;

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
strip_dik  = 1;      // [F]
oor_b      = 34;     // [S] breedte van het deel met het kommetje
oor_h      = 22;     // [F] hoogte daarvan
oor_gat_d  = 4.5;    // [F] gaatjes voor de schroefjes
oor_gat_af = 24;     // [F] afstand tussen de gaatjes
kom_d      = 16.5;   // [F] kommetje
kom_diep   = 4.5;    // [F] diepte van het kommetje
kogel_d    = 20;     // [?] kogel van de armatuur; moet tussen de schroefjes passen
klem_hoek  = -90;    // stand van de klem om de houder

/* [Trekontlasting] */
kabel_d   = 6.5;     // buitendiameter van de kabelmantel; NAMETEN
klem_kracht = 1.2;   // zoveel wordt de kabel samengeknepen (in diameter)

/* [Houder - zoals de oude] */
kop_d     = 40.3;  // [F]
groef1_d  = 38.8;  // [F]
lijf_d    = 40.8;  // [F]
groef2_d  = 39.4;  // [F]
hals_d    = 41.3;  // [F]
kraag_d   = 46.0;  // [F]
groef_b   = 6;     // breedte van beide groeven: strip van 5 mm + speling
groef1_z  = 8.65;  // [F] midden van groef 1
groef2_z  = 33.6;  // [F] midden van groef 2
z_hals    = 41.5;  // [F]
z_kraag   = 46.2;  // [F]
koepel_h  = 9.0;   // [F]
koepel_d  = 34.8;  // [F]
boring_d  = 35.2;  // [S]
z_bodem   = -6.6;
bodem_bol = 10.5;
gat_d     = 10;    // [F] rond gat
gat_z     = 21.4;  // [F]
sleuf     = false; // langwerpig gat van de oude houder; niet nodig in de nieuwe
sleuf_b   = 8;     // [F] breedte
sleuf_van = 9;     // [F] begin, gemeten vanaf de koepel
sleuf_tot = 26.5;  // [F] einde
sleuf_hoek = 180;  // [F] tegenover het ronde gat

/* [Hidden] */
$fn = 144;
eps = 0.01;

z_kop    = groef1_z - groef_b / 2;
z_groef1 = groef1_z + groef_b / 2;
z_lijf   = groef2_z - groef_b / 2;
z_groef2 = groef2_z + groef_b / 2;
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
doorlopend = type_fitting == "doorlopend";
assert(hoog_in_ring >= 13, "Hoge ring is te laag voor de fitting");

assert(houder_d <= kap_gat - 0.3, "Draad van de houder past niet door het gat van de kap");
assert(klem >= centreer_h + 0.5, "Centreerrandje is hoger dan de kap dik is");
assert(kraag_d >= kap_rand_d + 2, "Kraag van de houder rust niet op de kap");
assert(wit_bol_d + 0.5 <= boring_d, "Bolle kant past niet in de houder");
assert(mof_moer - 2 * ring_diepte >= wit_rand_d + 0.6, "Mof kan niet over de gladde rand");
assert(houder_h - klem <= ring_diep, "Houder stuit in de sluitring voordat de kap klemt");
assert(houder_h - klem >= 8, "Te weinig draad in de sluitring");
echo(str("Draad in de sluitring: ", houder_h - klem, " mm"));
echo(str("Kap mag (randje + staal) zijn: ", houder_h - ring_diep, " tot ", houder_h - 8, " mm"));
echo(str("Wand houder bij draad: ", (houder_d - 2*diepte - boring_d)/2, "  sluitring: ",
         (ring_draad_d - 2*ring_diepte - moer_d)/2, "  mof: ", (mof_d - mof_moer)/2));

// Rechts schroefdraad. vorm 1 = golf, vorm 2 = smalle ribbel
module draadstaaf(d, h, dp, vorm = 1) {
    n = 144;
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
module houder() {
    koepel_r = (pow(koepel_d / 2, 2) + pow(koepel_h, 2)) / (2 * koepel_h);
    bol_r    = (pow(boring_d / 2, 2) + pow(bodem_bol, 2)) / (2 * bodem_bol);
    difference() {
        union() {
            intersection() {
                translate([0, 0, koepel_r - koepel_h]) sphere(r = koepel_r);
                translate([0, 0, -koepel_h - 1]) cylinder(d = kop_d, h = koepel_h + 2);
            }
            rotate_extrude() polygon([
                [0, 0], [kop_d/2, 0], [kop_d/2, z_kop],
                [groef1_d/2, z_kop], [groef1_d/2, z_groef1],
                [lijf_d/2, z_groef1], [lijf_d/2, z_lijf],
                [groef2_d/2, z_lijf], [groef2_d/2, z_groef2],
                [hals_d/2, z_groef2], [hals_d/2, z_hals],
                for (t = [0.1 : 0.1 : 1]) [hals_d/2 + (kraag_d - hals_d)/2 * sin(90 * t),
                                           z_hals + (z_kraag - z_hals) * t],
                [0, z_kraag]]);
            translate([0, 0, z_kraag - eps]) buitendraad(houder_d, houder_h + eps, diepte, 2);
            translate([0, 0, z_kraag - eps]) centreerrand();
        }
        translate([0, 0, z_bodem + bodem_bol]) cylinder(d = boring_d, h = 100);
        intersection() {
            translate([0, 0, z_bodem + bol_r]) sphere(r = bol_r);
            translate([0, 0, z_bodem - 1]) cylinder(d = boring_d, h = bodem_bol + 1 + eps);
        }
        translate([0, 0, gat_z]) rotate([0, 90, 0]) {
            cylinder(d = gat_d, h = lijf_d, $fn = 72);
            // afgeschuinde randen, zodat de kabel niet schuurt
            translate([0, 0, lijf_d/2 - 1]) cylinder(d1 = gat_d, d2 = gat_d + 2.4, h = 1.2, $fn = 72);
            translate([0, 0, boring_d/2 - 0.6]) cylinder(d1 = gat_d + 2.4, d2 = gat_d, h = 1.4, $fn = 72);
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
module hogering() {
    difference() {
        rotate_extrude() polygon([[0, 0], [hoog_d/2 - 0.6, 0], [hoog_d/2, 0.6],
            [hoog_d/2, hoog_h - 0.8], [hoog_d/2 - 0.8, hoog_h], [0, hoog_h]]);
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
module klemhelft(moer) {
    difference() {
        intersection() {
            translate([klem_van, -klem_b/2, 0]) cube([klem_tot - klem_van, klem_b, klem_dik]);
            translate([0, 0, -1]) cylinder(r = klem_tot, h = klem_dik + 2);
        }
        // kabelgoot; ribbels daarin houden de mantel vast
        difference() {
            translate([0, 0, -0.4]) rotate([0, 90, 0]) cylinder(d = kabel_d, h = 40, $fn = 60);
            for (x = [5, 8.5, 12]) translate([x, -6, (kabel_d - klem_kracht) / 2 - 0.4])
                rotate([0, 45, 0]) translate([0, 0, 0]) cube([1.6, 12, 1.6]);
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
module kabel() {                                   // dummy
    {
        translate([0, 0, gat_z]) rotate([0, 90, 0]) cylinder(d = kabel_d - klem_kracht, h = 60, $fn = 40);
        hull() { translate([0, 0, gat_z]) sphere(d = kabel_d - klem_kracht, $fn = 30);
                 translate([0, 0, z_wit - (doorlopend ? 16 : 18)]) cylinder(d = kabel_d - klem_kracht, h = 5, $fn = 30); }
    }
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
module lampenkap() {
    v = kap_rand_h;
    function buiten() = [for (a = [0 : 10 : 80]) [30 + 15 * sin(a), v + 18 * (1 - cos(a))]];
    b = concat([[kap_rand_d/2, 0], [kap_rand_d/2, v]], buiten(),
               [[kap_onder_d/2 - 2, kap_hoogte - 5], [kap_onder_d/2, kap_hoogte]]);
    s = kap_staal;
    i = concat([[kap_onder_d/2 - 1.5, kap_hoogte], [kap_onder_d/2 - 3.2, kap_hoogte - 5]],
               [for (a = [80 : -10 : 0]) [30 + (15 - s) * sin(a), v + s + (18 - s) * (1 - cos(a))]],
               [[kap_gat/2, v + s], [kap_gat/2, 0]]);
    rotate_extrude() polygon(concat(b, i));
}

// z = 0 is het vlak dat op de sluitring rust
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

// Veerklem met schroefjes en kogel. Oren wijzen in de richting +x.
kogel_r = kogel_d / 2;
oor_af  = 2 * sqrt(pow(kogel_r, 2) - pow(kom_d / 2, 2));     // afstand tussen de oren
oor_van = 19.8;                                             // begin van de oren, vanaf de as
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
                translate([kom_x, -oor_af/2, 0]) sphere(r = kogel_r + strip_dik);
                translate([kom_x, 0, 0]) rotate([-90, 0, 0]) cylinder(d = kom_d + 1, h = kom_diep + 5);
            }
        }
        translate([kom_x, -oor_af/2, 0]) sphere(r = kogel_r + 0.02);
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
        translate([0, 0, oor_af + 2 * strip_dik]) cylinder(d = 8, h = 3, $fn = 6);
    }
module kogel() {
    translate([kom_x, 0, oor_z]) sphere(d = kogel_d);
    translate([kom_x, 0, oor_z]) rotate([0, 90, 0]) cylinder(d = 10, h = 40);   // arm van de armatuur
}

// Fitting met doorlopend draad; z = 0 rust op de houder
bk = 3.4;                                          // [F] van de rand tot het draad
module bailey() {
    difference() {
        union() {
            translate([0, 0, -16]) rotate_extrude() polygon([[0, 0], [9.5, 0],
                for (a = [0 : 10 : 90]) [9.5 + (33.1/2 - 9.5) * sin(a), 12 * (1 - cos(a))],
                [33.1/2, 16 + eps], [0, 16 + eps]]);
            cylinder(d = wit_kern, h = 37.5);
            translate([0, 0, bk]) draadstaaf(wit_d, 33, (wit_d - wit_kern) / 2, 2);
        }
        translate([0, 0, 6]) cylinder(d = 33, h = 60);
        translate([0, 0, -17]) cylinder(d = 10, h = 10);
    }
}

// Kleine ledlamp (kogel, 45 x 78 mm), alleen ter illustratie
module kogellamp() {
    cylinder(d = 26, h = 25);                         // schroefvoet
    rotate_extrude() difference() {                   // bol die vloeiend naar de voet loopt
        hull() {
            translate([0, 55.5]) circle(d = 45);
            translate([0, 24]) square([13, 1]);
        }
        translate([-50, 0]) square([50, 100]);
    }
}

// ---------------- plaatsing ----------------
z_ring = z_kraag + klem;
z_wit  = doorlopend ? z_kraag + houder_h : z_ring + ring_h;
z_mof  = z_wit + wit_kraag_h - mof_onder;
// draaihoeken, zodat de draden netjes in elkaar grijpen
h_ring = 360 * (z_ring - spoed - z_kraag) / spoed;
h_mof  = h_ring + 360 * (z_mof - spoed - (z_ring + ring_voet)) / spoed;

module p_ring() translate([0, 0, z_ring]) rotate(h_ring) sluitring();
module p_mof()  translate([0, 0, z_mof])  rotate(h_mof)  mof();
module p_wit()  translate([0, 0, z_wit])  rotate(h_mof)  witte_fitting();
h_bailey = h_ring + 360 * (z_wit + bk - z_ring + spoed) / spoed;
module p_hoog()   translate([0, 0, z_ring]) rotate(h_ring) hogering();
module p_bailey() translate([0, 0, z_wit]) rotate(h_bailey) bailey();
module p_klem() translate([0, 0, gat_z]) trekontlasting();
module p_kap()  translate([0, 0, z_kraag]) lampenkap();

// Elk onderdeel zijn eigen kleur, ook op het snijvlak
// (render() zorgt dat de kleuren ook bij F5 kloppen)
module deel(kleur, snede) color(kleur) render(convexity = 10) difference() {
    children();
    if (snede) translate([-200, 0, -100]) cube([400, 200, 400]);
}

module alles(snede = false) {
    deel("dimgray", snede) houder();
    // klem, boutjes en kabel blijven heel in de doorsnede
    deel("limegreen", false) p_klem();
    deel("silver", false) translate([0, 0, gat_z])
        for (y = [-1, 1]) translate([8, y * 7.8, 0]) boutje();
    deel("firebrick", false) kabel();
    if (doorlopend) {
        deel("orange", snede) p_hoog();
        deel("mediumpurple", snede) p_bailey();
    } else {
        deel("orange", snede) p_ring();
        deel("gold", snede) p_mof();
        deel("white", snede) p_wit();
    }
    deel("lemonchiffon", snede) translate([0, 0, z_wit + 10]) kogellamp();
    deel("steelblue", snede) p_kap();
    if (toon_klem) rotate(klem_hoek) {
        deel("lightsteelblue", false) veerklem();
        deel("silver", false) klem_schroefjes();
        deel("darkgoldenrod", false) kogel();
    }
}

if (onderdeel == "gemonteerd") rotate([180, 0, 0]) alles();
if (onderdeel == "doorsnede") rotate([180, 0, 0]) alles(snede = true);
if (onderdeel == "los") rotate([180, 0, 0]) {
    color("dimgray") houder();
    color("steelblue") translate([0, 0, 85]) difference() { lampenkap(); translate([-100, 0, -1]) cube([200, 100, 200]); }
    if (doorlopend) {
        color("orange") translate([0, 0, 225]) hogering();
        color("mediumpurple") translate([0, 0, 285]) bailey();
    } else {
        color("orange") translate([0, 0, 225]) sluitring();
        color("gold") translate([0, 0, 262]) mof();
        color("white") translate([0, 0, 325]) witte_fitting();
    }
}
if (onderdeel == "klem_detail") {                  // links uit elkaar, rechts gemonteerd
    klem_detail(los = 8);
    translate([0, 45, 0]) klem_detail();
}
if (onderdeel == "houder") translate([0, 0, z_kraag + houder_h]) rotate([180, 0, 0]) houder();
if (onderdeel == "hogering") hogering();
if (onderdeel == "sluitring") sluitring();
if (onderdeel == "mof") translate([0, 0, mof_h]) rotate([180, 0, 0]) mof();
if (onderdeel == "trekontlasting") {                // buitenkant op het bed
    translate([0, 0, klem_dik]) rotate([180, 0, 0]) klemhelft(false);
    translate([22, 0, klem_dik]) rotate([180, 0, 0]) klemhelft(true);
}
if (onderdeel == "proefset") proefset();
