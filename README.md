# QR + NFC table stand

A small 3D-printable stand for cafés and restaurants. It holds a business-card-sized QR menu card and has a hidden pocket underneath for an NFC sticker. Guests can **scan the QR code or tap their phone** on the stand to open the menu.

The model is fully parametric in [OpenSCAD](https://openscad.org): card size, venue name, text, tilt and NFC tag size are all variables at the top of the file.

![Front view](images/front.png)

| Side | Bottom (NFC pocket) |
|---|---|
| ![Side view](images/side.png) | ![Bottom view](images/bottom.png) |

## Files

| File | What it is |
|---|---|
| `qr-nfc-stand.scad` | The parametric source. Edit this. |
| `qr-nfc-stand.stl` | Ready-to-print model with the default values (`YOUR CAFE`). |
| `images/` | Renders used in this README. |

GitHub shows the STL in an interactive 3D viewer: click `qr-nfc-stand.stl` above.

## Make your own

1. Install [OpenSCAD](https://openscad.org/downloads.html) (free).
2. Open `qr-nfc-stand.scad`.
3. Open **Window > Customizer** and change the values, or edit them at the top of the file:
   - `venue_name` and `message`: the text engraved on the front
   - `card_width`, `card_height`, `card_thickness`: your card (default 55 x 85 mm, 0.8 mm laminated)
   - `nfc_diameter`, `nfc_depth`: your NFC sticker (default fits a 25 mm round NTAG213/215)
   - `wall_tilt`: how far the card leans back (default 12°)
4. Press **F6** to render, then **F7** to export the STL.

From the command line:

```sh
openscad -o my-stand.stl -D 'venue_name="CAFE LUNA"' qr-nfc-stand.scad
```

## Printing

- Material: PLA or PETG
- Layer height: 0.2 mm (0.12–0.16 mm makes the engraved text sharper)
- Supports: none. Print it standing on its base, as it is oriented in the file.
- The NFC pocket is a 1.2 mm recess in the bottom face, so its ceiling is a short bridge. Any reasonably tuned printer handles it.

## Adding the NFC tag

1. Get a round NFC sticker, 25 mm, NTAG213 or NTAG215.
2. Write your menu link to it with a free app such as **NFC Tools** (Android / iOS): *Write > Add a record > URL*.
3. Stick it into the pocket underneath. A drop of glue or a piece of tape over it keeps it in place.

Phones read the tag through the 1–2 mm of plastic above it. Avoid metal tables or metal-filled filaments, which block NFC.

## The card

Print a QR code linking to your menu on a 55 x 85 mm card (standard business card size, portrait) and slide it into the slot. Laminated cards last much longer on café tables.

## Status

The model renders cleanly in OpenSCAD 2021.01 and later. It has not been test-printed yet, so slot clearance and NFC read range may need small adjustments. Issues and pull requests with print results are welcome.

## License

[MIT](LICENSE). Use it, change it, sell the printed stands.
