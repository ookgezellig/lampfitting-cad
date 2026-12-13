// Rechthoekig blok, maten in mm.
// Gebruik: use <mylib/blok.scad>
module blok(lengte = 10, breedte = 20, hoogte = 5) {
    cube([lengte, breedte, hoogte]);
}
