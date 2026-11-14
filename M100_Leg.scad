// TRS-80 Model 100 prop up legs
// b.kenyon.w@gmail.com

// Segments number so that vertices land on the equator
// to make clean transition from cylinder to sphere without hull().
// The usual 360/n numbers like 12, 18, 36, 72 etc all bad.
$fn = 38;

LENGTH = 60;           // overall length

// pocket slope reference
// orignal delrin legs 8.6 x 60 with a rubber boot
// M100 8.0 8.8 17.5
// T102 8.0 8.8 13.5
// T200 8.0 8.8 10.0
// 8201 8.0 9.1 18.6
// OM10 8.0 8.8 11.0

// establist the initial slope inside the pocket
dPocketBottom = 8.3;   // pocket bottom diameter
dPocketTop = 9.0;      // pocket top diameter
lPocket = 17.5;        // pocket length

// project the pocket slope to rest of the length
dFoot = dPocketBottom+((dPocketTop-dPocketBottom)*(LENGTH/lPocket));

echo("dFoot",dFoot);

cylinder(h=LENGTH,d1=dPocketBottom,d2=dFoot);  // main
translate([0,0,LENGTH]) sphere(d=dFoot);       // foot
