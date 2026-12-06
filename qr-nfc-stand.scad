// QR + NFC table stand
// A 3D-printable stand for a QR menu card, with a hidden pocket for an NFC tag.
//
// Open in OpenSCAD, change the values below (or use Window > Customizer),
// press F6 to render, then F7 to export the STL.
// All measurements are in millimetres.
//
// License: MIT (see LICENSE)

/* [Card] */
// Card width (a standard business card is 55 x 85, used upright)
card_width     = 55;
card_height    = 85;
// Plain paper card ~0.4, laminated ~0.8
card_thickness = 0.8;
// Extra room so the card slides in easily
clearance      = 0.6;

/* [Text on the front] */
venue_name   = "YOUR CAFE";
message      = "scan or tap your phone";
font_name    = "Liberation Sans:style=Bold";
font_message = "Liberation Sans";
name_size    = 5.2;
message_size = 3.4;
// How deep the text is engraved
text_depth   = 0.6;

/* [Base] */
base_width  = 72;
base_depth  = 52;
// Base height at the back (by the wall)
base_height_back  = 11;
// Base height at the front edge (the front slopes down)
base_height_front = 6;
corner_radius = 6;

/* [Back wall the card leans on] */
// Degrees the wall leans backwards
wall_tilt      = 12;
wall_thickness = 2.6;
// Wall height above the base
wall_height    = 62;
// How deep the card sits in the slot
slot_depth     = 5;

/* [NFC tag pocket underneath] */
// 26.5 fits a 25 mm round NFC sticker (NTAG213/215)
nfc_diameter = 26.5;
nfc_depth    = 1.2;

/* [Hidden] */
$fn = 64;

slot_width  = card_thickness + clearance;
wall_y      = base_depth - 9;                    // front face of the wall
front_depth = wall_y - slot_width - 3;           // depth of the sloped front

// ---------- shapes ----------
module rounded_rect(w, d, r) {
  offset(r) offset(-r) square([w, d]);
}

module base() {
  // rounded footprint, top surface slopes down towards the front
  intersection() {
    linear_extrude(base_height_back) rounded_rect(base_width, base_depth, corner_radius);
    rotate([90, 0, 90]) linear_extrude(base_width)
      polygon([[0, 0], [base_depth, 0], [base_depth, base_height_back],
               [front_depth, base_height_back], [0, base_height_front]]);
  }
}

module wall() {
  w = card_width + 7;
  translate([(base_width - w) / 2, wall_y, base_height_back - slot_depth])
    rotate([-wall_tilt, 0, 0])
      rotate([90, 0, 0]) translate([0, 0, -wall_thickness])
        linear_extrude(wall_thickness)
          hull() {
            square([w, 1]);
            translate([5, wall_height + slot_depth - 5]) circle(5);
            translate([w - 5, wall_height + slot_depth - 5]) circle(5);
          }
}

module slot() {
  w = card_width + clearance * 2;
  translate([(base_width - w) / 2, wall_y, base_height_back - slot_depth])
    rotate([-wall_tilt, 0, 0])
      translate([0, -slot_width, 0]) cube([w, slot_width, card_height]);
}

module nfc_pocket() {
  translate([base_width / 2, front_depth / 2 + 1, -0.01])
    cylinder(d = nfc_diameter, h = nfc_depth + 0.01);
}

// text engraved into the sloped front
module engraving() {
  angle = atan((base_height_back - base_height_front) / front_depth);
  translate([0, 0, base_height_front])
    rotate([angle, 0, 0]) translate([base_width / 2, 0, -text_depth]) {
      linear_extrude(text_depth + 1) {
        translate([0, front_depth * 0.60])
          text(venue_name, size = name_size, font = font_name, halign = "center", valign = "center");
        translate([0, front_depth * 0.30])
          text(message, size = message_size, font = font_message, halign = "center", valign = "center");
      }
      // marks where to tap the phone (three arcs, like the NFC symbol)
      translate([0, front_depth * 0.12, 0]) linear_extrude(text_depth + 1)
        for (i = [0:2]) difference() {
          circle(r = 2 + i * 1.6);
          circle(r = 2 + i * 1.6 - 0.7);
          translate([-20, -40]) square([40, 40]);
        }
    }
}

difference() {
  union() {
    base();
    wall();
  }
  slot();
  nfc_pocket();
  engraving();
  // cut off anything below the table (the wall is tilted)
  translate([-50, -50, -50]) cube([base_width + 100, base_depth + 100, 50]);
}
