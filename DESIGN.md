# Glitchcore design notes

## The signal in the room

Buffer Gallery sets the rhythm with a horizontal relief scan, a rotating monitor image and a narrow tracking fault. In Corrupted Stairwell the signal travels along the steps. Afterimage keeps a single calibration patch at the right edge and leaves the left side of the desktop open.

## Palette

[colors.toml](colors.toml) supplies the desktop roles and ANSI colors. [glitchcore-base24.yaml](glitchcore-base24.yaml) records the same 24 colors in Base24 order.

| Role | Color | Use |
| --- | --- | --- |
| Cathode charcoal | `#141013` | Terminal and editor canvas |
| Bezel slate | `#1F1920` | Raised surfaces and the current editor line |
| Scanline selection | `#403057` | Selected rows and highlighted text backgrounds |
| Static ash | `#8B7D94` | Comments, line numbers and quiet labels |
| Phosphor dust | `#BCB1C4` | Menu items, launcher results and secondary text |
| Chalk polygon | `#ECE6EE` | Body text |
| Glitch periwinkle | `#A991FF` | Focus, tabs, keywords and active panes |
| Rutt-Etra cyan | `#45E0EE` | Function calls, links and selected edges |
| Signal tear coral | `#FF607E` | Errors and the break in the border |
| Error chartreuse | `#D4F350` | Warnings, type names and notification links |
| Memory leak mint | `#6CE0A8` | Success, additions and strings |

The foreground measures 15.38:1 against the canvas. Static ash measures 4.90:1 on charcoal and 3.07:1 on the selection. White selected text measures 11.81:1 on violet. The eight bright ANSI colors are all lighter than their regular counterparts.

## Surfaces

The active border runs at 28 degrees. Repeated stops keep most of the frame cool, with a short coral pulse and a white peak. Launcher and menu cards have a 3 px leading edge and a 2 px base. A selected row has a single cyan edge. Notifications use a 4 px cyan edge and chartreuse links. GTK draws the edge inside the selected row so hovering never changes its width.

The shell controls the bar background mode. The theme supplies charcoal for a visible bar and chartreuse for indicators that call for attention. A transparent bar keeps the wallpaper visible.

Local Hyprland settings keep the original `glitchSnap` timing, reduce corner rounding to 2 px and use less blur noise. The dark recessed surfaces and shadow stay warm to match the charcoal.

## Artwork and motion

Chromoth draws the horizontal Rutt–Etra lines in all seven scenes. The scan uses depth and light from the same Blender camera as the sculpture. A neutral signal sets the vertical offset before the scan is masked. Relief tapers near the silhouette so the lines can bend around a cheek or a fold of cloth while the crown and base stay in place.

The 4K stills and 1440p loops share the same framing. The Buffer Gallery intro settles on the opening frame of the loop. The two auxiliary monitors in Dead Channel Doorway retain their rotating scans while fewer dot patches compete with Athena. The payphone has a red handset, a perforated grille and a coiled lead attached to the wall unit.

Each tread in Corrupted Stairwell has its own light mask. A pulse climbs past Mercury as small glass fragments orbit the statue. The camera and architecture stay fixed throughout the 192 frames. The phosphor grille and fractured glass return in Afterimage, where the scan fades into violet shadow behind the eye.
