# Extension Icons

This directory contains the icon assets for the Multi-Agent Chat extension.

## Files

- `icon.svg` - Vector source icon (128x128)
- `icon.png` - PNG version for VS Code extension (128x128)

## Creating PNG from SVG

To convert the SVG to PNG, you can use:

### Using ImageMagick
```bash
convert -background none -density 384 icon.svg -resize 128x128 icon.png
```

### Using Inkscape
```bash
inkscape icon.svg --export-filename=icon.png --export-width=128 --export-height=128
```

### Online Tools
- https://cloudconvert.com/svg-to-png
- https://svgtopng.com/

## Design

The icon features:
- 🤖 Robot head representing the AI assistant
- 🔵 Blue color scheme matching VS Code
- 🟢🔴🟡 Three colored dots representing the multi-agent system
- Connection lines showing agent collaboration

## Requirements

- Size: 128x128 pixels
- Format: PNG with transparent background
- File size: < 1MB
- No padding (icon should fill the canvas)
