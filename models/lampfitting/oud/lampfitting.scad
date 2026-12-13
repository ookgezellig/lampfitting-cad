// ============================================================
// Lampfitting: houder + ring met passend schroefdraad
// Versie 4 - lijf volgens de oude fitting, draad volgens moderne
//            E27-maat 40 x 2,5 (past op schroefringen uit de winkel)
//
// Alle maten in mm.
//   [S] = schuifmaat   [F] = uit foto's, ca. 0,5 mm   [?] = aanname
//   [N] = moderne maat 40 x 2,5 (maattekening E27-fitting)
//
// Werkwijze: F5 = voorbeeld, F6 = definitief, F7 = STL opslaan.
// Kies het onderdeel hieronder of via het paneel Customizer.
// ============================================================

/* [Wat wil je zien?] */
onderdeel = "samen"; // [samen:Houder en ring naast elkaar, gemonteerd:Ring op de houder, doorsnede:Doorsnede gemonteerd, houder:Alleen houder - printstand, ring:Alleen ring - printstand, proefhouder:Proefstuk draad houder, proefring:Proefstuk draad ring]

/* [Schroefdraad - geldt voor houder EN ring] */
draad_type    = "modern"; // [modern:Modern E27 - spoed 2.5, oud:Oude fitting - 39.8 x 2.1]
modern_d      = 39.6;  // [N] buitendiameter modern draad; winkelring te strak? probeer 39.3
draad_wens    = 25;    // gewenste hoogte nieuw draad, wordt afgerond op hele windingen
draad_speling = 0.5;   // speling in diameter tussen ring en houder

/* [Houder] */
kap_d     = 40.3;  // [F] band naast de koepel
groef1_d  = 38.8;  // [F] groef bij de koepel
lijf_d    = 40.8;  // [F] middenstuk
groef2_d  = 39.4;  // [F] groef bij de kraag
hals_d    = 41.3;  // [F] band voor de kraag
kraag_d   = 46.0;  // [F] grootste diameter van de kraag

z_kap     = 6.0;   // [F] hoogtes, gemeten vanaf de voet van de koepel
z_groef1  = 11.3;  // [F]
z_lijf    = 31.5;  // [F]
z_groef2  = 35.7;  // [F]
z_hals    = 41.5;  // [F]
z_kraag   = 46.2;  // [F] bovenkant kraag = begin schroefdraad

koepel_h  = 9.0;   // [F] hoogte van de koepel
koepel_d  = 34.8;  // [F] diameter van de koepel aan de voet

boring_d     = 35.2;  // [S] binnendiameter van het lijf
wand_min     = 1.5;   // minimale wand achter het draad; boring wordt daar zo nodig nauwer
binnendiepte = 62.8;  // [S] diepte tot de bolle bodem, gemeten vanaf de breukrand
breukrand_h  = 10;    // [F] hoogte van die breukrand boven de kraag (op het laagste deel)
bodem_bol    = 10.5;  // [?] hoe bol de bodem van binnen is

gat_d     = 10;    // [F] rond gat in de zijkant
gat_z     = 21.4;  // [F] hoogte van het midden van dat gat

/* [Ring] */
ring_d        = 54.0;  // [F] grootste buitendiameter
ring_h        = 16.5;  // [F] totale hoogte
ring_rand_h   = 3.5;   // [F] hoogte van de rechte buitenrand
ring_rand_b   = 2.0;   // [F] breedte van de buitenrand
grip_d        = 44.0;  // [F] geribbelde kraag, in de dalen
grip_h        = 9.5;   // [F] hoogte van de geribbelde kraag
ribbels       = 16;    // [F] aantal ribbels
ribbel_uit    = 0.85;  // [F] hoe ver de ribbels uitsteken
gaatjes       = 6;     // [F] aantal gaatjes
gaatje_d      = 3.5;   // [F]
gaatjes_cirkel = 47;   // [F] diameter van de cirkel waarop ze liggen
schotel_dikte = 2.0;   // [?] materiaaldikte van de schuine schotel

/* [Hidden] */
eps = 0.01;
$fn = 180;

modern       = draad_type == "modern";
draad_d      = modern ? modern_d : 39.8;   // [N] / [S] buitendiameter op de houder
draad_spoed  = modern ? 2.5  : 2.1;    // [N] / [S] afstand tussen twee windingen
draad_diepte = modern ? 0.85 : 0.8;    // [N] kern 37.9 / [F] diepte van het draad
draad_vorm   = modern ? 2    : 1;      // 2 = smalle ribbels zoals op de tekening, 1 = golf

draad_gangen = round(draad_wens / draad_spoed);
draad_lengte = draad_gangen * draad_spoed;
z_bodem      = z_kraag + breukrand_h - binnendiepte;   // diepste punt binnenin
bodem_dikte  = z_bodem + koepel_h;

draad_schuin = draad_diepte + 0.2;       // hoogte van het schuine begin

draad_kern = draad_d - 2 * draad_diepte;
boring_draad = min(boring_d, draad_kern - 2 * wand_min);   // boring ter hoogte van het draad
wand_draad = (draad_kern - boring_draad) / 2;

assert(wand_draad >= 1.2, "Wand achter het schroefdraad is te dun");
assert(bodem_dikte >= 1.6, "Bodem van de houder is te dun");
assert(draad_speling >= 0, "Speling mag niet negatief zijn");
echo(str("Wanddikte in de draadbodem: ", wand_draad, " mm"));
echo(str("Draad: ", draad_d, " x ", draad_spoed, " mm, boring bij het draad: ", boring_draad, " mm"));
echo(str("Nieuw draad: ", draad_gangen, " windingen = ", draad_lengte, " mm"));
echo(str("Dikte van de bodem in het midden: ", bodem_dikte, " mm"));
echo(str("Houder, totale lengte: ", koepel_h + z_kraag + draad_lengte, " mm"));
echo(str("Ring, kleinste gat: ", draad_kern + draad_speling, " mm"));

// ------------------------------------------------------------
// Schroefdraad: rond, rechts, 1 gang.
// Punt voor punt opgebouwd: op elke hoogte golft de straal mee met
// de spoed. Houder en ring gebruiken dezelfde module, dus ze horen
// altijd bij elkaar.
// ------------------------------------------------------------
// vorm 2 = smalle ribbel (buitendraad), vorm 1 = ruime groef (binnendraad)
module draadstaaf(d, h, vorm = 1) {
    n  = 144;                              // punten per omtrek
    m  = ceil(h / draad_spoed * 16);       // lagen over de hoogte
    punten = [
        for (j = [0 : m], i = [0 : n - 1])
            let (z = h * j / m, a = 360 * i / n,
                 r = d / 2 - draad_diepte * (1 - pow((1 + cos(a - 360 * z / draad_spoed)) / 2, vorm)))
            [r * cos(a), r * sin(a), z]
    ];
    vlakken = concat(
        [[for (i = [0 : n - 1]) i]],                    // onderkant
        [[for (i = [n - 1 : -1 : 0]) m * n + i]],       // bovenkant
        [for (j = [0 : m - 1], i = [0 : n - 1], t = [0, 1])
            let (k = (i + 1) % n)
            t == 0 ? [j*n + i, (j+1)*n + i, (j+1)*n + k]
                   : [j*n + i, (j+1)*n + k, j*n + k]]
    );
    polyhedron(punten, vlakken, convexity = 10);
}

// ------------------------------------------------------------
// Houder: koepel onder, schroefdraad boven
// ------------------------------------------------------------
koepel_r  = (pow(koepel_d / 2, 2) + pow(koepel_h, 2)) / (2 * koepel_h);
koepel_mz = koepel_r - koepel_h;

module houder_buiten() {
    // koepel
    intersection() {
        translate([0, 0, koepel_mz]) sphere(r = koepel_r);
        translate([0, 0, -koepel_h - 1]) cylinder(d = kap_d, h = koepel_h + 2);
    }
    // lijf met groeven en uitlopende kraag
    rotate_extrude()
        polygon([
            [0, 0], [kap_d/2, 0], [kap_d/2, z_kap],
            [groef1_d/2, z_kap], [groef1_d/2, z_groef1],
            [lijf_d/2, z_groef1], [lijf_d/2, z_lijf],
            [groef2_d/2, z_lijf], [groef2_d/2, z_groef2],
            [hals_d/2, z_groef2], [hals_d/2, z_hals],
            for (t = [0.1 : 0.1 : 1])   // bolle kraag
                [hals_d/2 + (kraag_d - hals_d)/2 * sin(90 * t),
                 z_hals + (z_kraag - z_hals) * t],
            [0, z_kraag]
        ]);
    // nieuw, langer schroefdraad met een schuin begin
    translate([0, 0, z_kraag - eps])
        intersection() {
            draadstaaf(draad_d, draad_lengte + eps, draad_vorm);
            union() {
                cylinder(d = draad_d + 1, h = draad_lengte - draad_schuin);
                translate([0, 0, draad_lengte - draad_schuin - eps])
                    cylinder(d1 = draad_d + 0.4, d2 = draad_kern, h = draad_schuin + 2*eps);
            }
        }
}

// Binnenruimte: rechte boring met een bolle, dichte bodem
module binnenruimte() {
    z_recht = z_bodem + bodem_bol;
    bol_r   = (pow(boring_d / 2, 2) + pow(bodem_bol, 2)) / (2 * bodem_bol);
    z_smal  = z_kraag - 2;      // vanaf hier de boring voor het draad
    z_over  = (boring_d - boring_draad) / 2;
    translate([0, 0, z_recht])
        cylinder(d = boring_d, h = z_smal - z_over - z_recht + eps);
    translate([0, 0, z_smal - z_over])
        cylinder(d1 = boring_d, d2 = boring_draad, h = z_over + eps);
    translate([0, 0, z_smal])
        cylinder(d = boring_draad, h = z_kraag + draad_lengte - z_smal + 1);
    intersection() {
        translate([0, 0, z_bodem + bol_r]) sphere(r = bol_r);
        translate([0, 0, z_bodem - 1]) cylinder(d = boring_d, h = bodem_bol + 1 + eps);
    }
}

module houder() {
    difference() {
        houder_buiten();
        binnenruimte();
        // rond gat in de zijkant
        translate([0, 0, gat_z]) rotate([0, 90, 0])
            cylinder(d = gat_d, h = lijf_d, $fn = 72);
    }
}

// ------------------------------------------------------------
// Ring: geribbelde kraag onder, brede schotel boven
// ------------------------------------------------------------
module ring() {
    z_rand  = ring_h - ring_rand_h;
    helling = (z_rand - grip_h) / ((ring_d - grip_d) / 2);
    r_in    = draad_d / 2 + draad_speling / 2 + 0.8;
    r_rand  = ring_d / 2 - ring_rand_b;
    z_dal   = grip_h + schotel_dikte;

    difference() {
        union() {
            // geribbelde kraag, loopt door tot onder de schotel
            linear_extrude(height = grip_h + 1.5) {
                circle(d = grip_d);
                for (i = [0 : ribbels - 1]) rotate(i * 360 / ribbels)
                    translate([grip_d/2 + ribbel_uit - 2.2, 0]) circle(r = 2.2, $fn = 48);
            }
            // schotel en buitenrand
            rotate_extrude()
                polygon([[0, grip_h], [grip_d/2, grip_h], [ring_d/2, z_rand],
                         [ring_d/2, ring_h - 0.6], [ring_d/2 - 0.6, ring_h], [0, ring_h]]);
        }
        // holte van de schotel
        rotate_extrude()
            polygon([[0, z_dal], [r_in, z_dal],
                     [r_rand, z_dal + helling * (r_rand - r_in)],
                     [r_rand, ring_h + 1], [0, ring_h + 1]]);
        // binnendraad
        translate([0, 0, -1])
            draadstaaf(draad_d + draad_speling, ring_h + 2);
        // schuin begin, zodat de ring makkelijk pakt
        translate([0, 0, -eps])
            cylinder(d1 = draad_d + draad_speling + 0.6, d2 = draad_kern + draad_speling, h = 1.1);
        translate([0, 0, z_dal - 1.1])
            cylinder(d2 = draad_d + draad_speling + 0.6, d1 = draad_kern + draad_speling, h = 1.1 + eps);
        // gaatjes
        for (i = [0 : gaatjes - 1]) rotate((i + 0.5) * 360 / gaatjes)
            translate([gaatjes_cirkel / 2, 0, -1]) cylinder(d = gaatje_d, h = ring_h + 2, $fn = 40);
    }
}

// ------------------------------------------------------------
// Opstellingen
// ------------------------------------------------------------
// Ring op de houder; schotel naar de kraag. 'afstand' = ruimte ertussen.
module ring_gemonteerd(afstand = 1.5) {
    top = z_kraag + afstand + ring_h;
    translate([0, 0, top])
        rotate(360 * (top + 1 - z_kraag) / draad_spoed)
            rotate([180, 0, 0]) ring();
}

module gemonteerd() {
    color("dimgray") houder();
    color("orange") ring_gemonteerd();
}

// Korte teststukjes: eerst printen om de passing te proberen
module proefhouder() {
    difference() {
        union() {
            cylinder(d = kraag_d, h = 2);
            translate([0, 0, 2 - eps]) intersection() {
                draadstaaf(draad_d, 10, draad_vorm);
                union() {
                    cylinder(d = draad_d + 1, h = 10 - draad_schuin);
                    translate([0, 0, 10 - draad_schuin - eps])
                        cylinder(d1 = draad_d + 0.4, d2 = draad_kern, h = draad_schuin + 2*eps);
                }
            }
        }
        translate([0, 0, -1]) cylinder(d = boring_draad, h = 20);
    }
}

module proefring() {
    intersection() {
        ring();
        cylinder(d = ring_d, h = 8);
    }
}

if (onderdeel == "samen") {
    color("dimgray") translate([0, 0, koepel_h]) houder();
    color("orange") translate([60, 0, 0]) ring();
}
if (onderdeel == "gemonteerd") gemonteerd();
if (onderdeel == "doorsnede") difference() {
    gemonteerd();
    translate([-100, -200, -50]) cube([200, 200, 200]);
}
// Houder print met het open draadeinde op het printbed
if (onderdeel == "houder")
    translate([0, 0, z_kraag + draad_lengte]) rotate([180, 0, 0]) houder();
if (onderdeel == "ring") ring();
if (onderdeel == "proefhouder") proefhouder();
if (onderdeel == "proefring") proefring();
