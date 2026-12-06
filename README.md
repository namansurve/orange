# Orange

A small menu bar app for your Mac that converts files when you drop them on a wheel.

Drag any file, hold a key, and drop it on a slice:

- **Shift**: Convert (PNG to JPG, MOV to MP4, HEIC to JPG, PDF to images...)
- **Command**: Tools (compress, trim, resize, rotate, remove background...)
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

3. An orange appears in your menu bar and a short welcome tour opens.

Orange updates itself. You only do this once.

## Extras

Images, video, audio and PDFs work straight away. The welcome tour offers three
optional downloads (you can add them later from the menu bar, under Extras):

- **Documents**: Word, Pages, Keynote, Excel, Markdown (about 345 MB)
- **Speech to text**: subtitles and transcripts (about 490 MB)
- **Upscaling**: sharper Upscale 2x for photos (about 52 MB)

## Remove

Quit Orange from its menu, then drag Orange from Applications to the Bin.
