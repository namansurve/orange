<p align="center"><img src="images/icon.png" width="128" alt="Orange icon"></p>

<h1 align="center">Orange</h1>

<p align="center">Convert any file by dropping it on a wheel. A small menu bar app for your Mac.</p>

<p align="center">
<img src="images/wheel-convert.png" width="260" alt="Convert wheel">
<img src="images/wheel-tools.png" width="260" alt="Tools wheel">
<img src="images/wheel-actions.png" width="260" alt="Actions wheel">
</p>

Drag any file, hold a key, and drop it on a slice:

- **Shift**: Convert (PNG to JPG, MOV to MP4, HEIC to JPG, PDF to images...)
- **Command**: Tools (compress, trim, resize, rotate, remove background, read text...)
- **Control**: Actions (AirDrop, copy path, move to a folder...)

The result appears beside the original. Your original is never changed.
Everything happens on your Mac. Your files are never uploaded anywhere.

## Install

You need a Mac with Apple silicon (M1 or later) and macOS 14 or later.

1. Open **Terminal** (press Command + Space, type Terminal, press Return).
2. Paste this line and press Return:

```bash
curl -fsSL https://raw.githubusercontent.com/namansurve/orange/main/install.sh | bash
```

3. A pink orange appears in your menu bar and a short hands-on tour opens.
   You try each key once on a practice picture, so you learn by doing it.

Orange updates itself. You only do this once.

## Extras

Images, video, audio and PDFs work straight away. The tour offers three
optional downloads. You can close the box while they download and keep
working; each one turns on as soon as it is ready. Add them later from the
menu bar under Extras.

- **Upscaling**: sharper Upscale 2x for photos (52 MB)
- **Documents**: Word, Pages, Keynote, Excel, Markdown (345 MB)
- **Speech to text**: subtitles and transcripts (488 MB)

They download in pieces at once from GitHub, so they go as fast as your
internet allows. The files are exact copies of the official ones (see the
[extras release](https://github.com/namansurve/orange/releases/tag/extras-1)),
and Orange checks every file before using it.

## Remove

Click the orange in the menu bar and choose **Uninstall Orange...**.
Orange, its extras and its settings go to the Bin. Files you converted stay.
