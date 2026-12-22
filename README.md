# Omarchy Glitchcore Theme

A marble gallery at 3:14 AM. The statues come through in scanlines, the receiver hangs off the hook, and a pulse of light climbs the stairs to Mercury.

Leave a gap between your windows to watch the gallery, or switch to Afterimage for a quiet place to work.

## Preview

![Glitchcore desktop with Neovim, Foot and btop over Buffer Gallery](preview.png)

*Captured at 2560 × 1440. The window layout is just for this preview.*

## Install

Save any edits to an existing Glitchcore installation first. Omarchy replaces that copy and switches to the theme.

```bash
omarchy-theme-install https://github.com/OldJobobo/omarchy-glitchcore-theme
```

To switch back later, run `omarchy theme set glitchcore`.

## Wallpapers

[![Seven Glitchcore wallpapers on a broadcast monitor](wallpaper-contact-sheet.jpg)](wallpaper-contact-sheet.jpg)

Choose any of the first six wallpapers in Omarchy 4.6 to play its matching loop. Use `owe pause` to freeze the picture and `owe resume` to start it moving again.

Buffer Gallery has a [five-second intro](backgrounds/intros/01-buffer-gallery.mp4). With desktop animations on, use `omarchy theme bg intro enable` for intros at login and on theme changes. To replay them when you pick a wallpaper, run `omarchy theme bg intro select enable`. Both settings apply across themes.

<table>
<thead><tr><th align="left">Channel · 3840 × 2160</th><th align="left">Eight-second loop · 2560 × 1440</th></tr></thead>
<tbody>
<tr><td><a href="backgrounds/01-buffer-gallery.jpg">01 · Buffer Gallery</a></td><td><a href="backgrounds/loops/01-buffer-gallery.mp4">Aphrodite and her ASCII double</a></td></tr>
<tr><td><a href="backgrounds/02-dead-channel-doorway.jpg">02 · Dead Channel Doorway</a></td><td><a href="backgrounds/loops/02-dead-channel-doorway.mp4">Athena between two receivers</a></td></tr>
<tr><td><a href="backgrounds/03-memory-leak-specimen.jpg">03 · Memory Leak Specimen</a></td><td><a href="backgrounds/loops/03-memory-leak-specimen.mp4">A Roman portrait inside iridescent rings</a></td></tr>
<tr><td><a href="backgrounds/04-corrupted-stairwell.jpg">04 · Corrupted Stairwell</a></td><td><a href="backgrounds/loops/04-corrupted-stairwell.mp4">A light climbs the steps past Mercury</a></td></tr>
<tr><td><a href="backgrounds/05-payphone-at-314.jpg">05 · Payphone at 3:14</a></td><td><a href="backgrounds/loops/05-payphone-at-314.mp4">An unanswered call and a drifting CRT image</a></td></tr>
<tr><td><a href="backgrounds/06-the-last-observer.jpg">06 · The Last Observer</a></td><td><a href="backgrounds/loops/06-the-last-observer.mp4">Two portraits turn in opposite directions</a></td></tr>
<tr><td><a href="backgrounds/07-afterimage.jpg">07 · Afterimage</a></td><td>Still only. A quiet portrait with room for windows on the left.</td></tr>
</tbody>
</table>

The intro and all six loops are silent and run at 24 fps.

## Palette

![Glitchcore Base24 calibration card](palette-card.png)

A short coral and white break interrupts the periwinkle-to-cyan border. Selected rows use a violet fill and a cyan edge. In the editor, cyan marks calls, chartreuse picks out types and mint marks strings.

[Omarchy colors](colors.toml) · [Base24 palette](glitchcore-base24.yaml) · [Design notes](DESIGN.md)

## App themes

- **VS Code** uses Omarchy’s local theme. Select **Omarchy** if automatic switching is off.
- **Vencord** and **Zellij** have standalone [CSS](vencord.theme.css) and [KDL](zellij.kdl) themes. THPM can apply them with its Discord and Zellij integrations. Without THPM, save the files in the respective themes folders and select **Glitchcore** in Vencord or `glitchcore` in Zellij.
- **GTK 3 and 4** can use the [GTK stylesheet](gtk.css) through THPM’s GTK compatibility integration.

Omarchy 4.6 generates Hyprland and Neovim settings from the palette for Git installs. You get the shell styling and border colors automatically. The custom animations and 2 px corners in [hyprland.lua](hyprland.lua) and the extra highlights in [neovim.lua](neovim.lua) are local overrides that Omarchy skips on a Git install.

## Artwork

The marble figures come from Three D Scans. Chromoth uses depth from Blender to bend the scanlines around each sculpture, down to the folds in Aphrodite’s robe. The staircase, payphone receiver and coiled lead were modeled in Blender. The paint drips were made in Oooze.

[MIT license](LICENSE)
