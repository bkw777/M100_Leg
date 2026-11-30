// TRS-80 Model 100 prop up legs
// b.kenyon.w@gmail.com

// screw pocket slope reference
// orignal delrin legs 8.6 x 60 with a rubber boot
// M100 8.0 8.8 17.5
// T102 8.0 8.8 13.5
// T200 8.0 8.8 10.0
// 8201 8.0 9.1 18.6
// OM10 8.0 8.8 11.0


TYPE = "B"; // [A,B]
LENGTH = 60;
HOLLOW = false;
HOLLOW_WALL_THICKNESS = 1.6; // 0.1
FILLET_RADIUS = 1;
r = FILLET_RADIUS;

// Screw pocket bottom diameter
dPocketBottom = 8.5;
// Screw pocket top diameter
dPocketTop = 9.0;
// Screw pocket length
lPocket = 17.5;

/* [Hidden] */
wt = HOLLOW_WALL_THICKNESS;
// printer limit
min_wall_thickness = 1.0; // 0.1

// If user asks for hollow but wall thickness is out of bounds then do solid.
SOLID =
  (wt<min_wall_thickness) ? true :                    // wall too thin -> force solid
  (wt>(dPocketBottom-min_wall_thickness*2)) ? true :  // wall too thick -> force solid
  (!HOLLOW);                                          // whatever the user asked for

// Number of arc segments to make vertices land on equator for clean transition from cylinder to sphere without using hull().
$fn = 38;
e = 0.1;

module torus(d1=10, d2=2, fill=false) {
  rotate_extrude()
    translate([(d1/2)+(d2/2), 0, 0])
      circle(d=d2);
}

///////////////////////////////////////////////////////////////////////
if (TYPE=="A") {

  // project the pocket slope for the total length
  dFoot = dPocketBottom+((dPocketTop-dPocketBottom)*(LENGTH/lPocket));
  rFoot = dFoot/2;
  rPocketBottom = dPocketBottom/2;

  // To use rubber bumpers with stems on hollow legs,
  // change wall thickness to get desired Foot ID.
  // Stems for 1/4" / 6mm holes -> wall thickness 2.4
  // Stems for 5/16" / 8mm holes -> wall thickness 1.5
  // Alternatively use 10mm ID vynil end cap
  echo("");
  echo("");
  echo("Foot OD",dFoot);
  if (!SOLID) echo("Foot ID",dFoot-wt*2);
  echo("");
  echo("");

  difference() {
    cylinder(h=LENGTH,r1=rPocketBottom,r2=rFoot);  // main  OD
    if (!SOLID) translate([0,0,-e]) cylinder(h=LENGTH+2*e,r1=rPocketBottom-wt,r2=rFoot-wt); // cut center ID
  }
  if (SOLID) translate([0,0,LENGTH]) sphere(r=rFoot); // foot OD
}

///////////////////////////////////////////////////////////////////////
if (TYPE=="B") {

  // project the pocket slope for 1/2 the total length
  lMid = LENGTH/2;
  dMid = dPocketBottom+((dPocketTop-dPocketBottom)*(lMid/lPocket));

  da=dPocketBottom-r*4;
  db=dMid-r*4;
  dc=r*2;
  hull(){
    translate([0,0,r]) torus(d1=da,d2=dc);
    translate([0,0,lMid]) torus(d1=db,d2=dc);
    translate([0,0,LENGTH-r]) torus(d1=da,d2=dc);
  }
}
