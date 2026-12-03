#!/bin/bash
# Makes web-sized copies of the astrophotos and names them to match _index.md.
# Run from the website's main folder (the one with hugo.toml):
#   bash prepare-astro-photos.sh "/path/to/drive-download-folder"
set -u
SRC="${1:-}"
DEST="static/images/astrophotography"

if [ -z "$SRC" ] || [ ! -d "$SRC" ]; then
  echo "Give the path of the folder that holds the downloaded photos."
  echo 'Example: bash prepare-astro-photos.sh ~/Downloads/drive-download-20261203T194155Z-1-001'
  exit 1
fi
if ! command -v sips >/dev/null 2>&1; then
  echo "This script needs sips, which comes with macOS."
  exit 1
fi
mkdir -p "$DEST"

missing=0
convert() {  # source, full-size name, thumbnail name
  if [ ! -f "$SRC/$1" ]; then echo "NOT FOUND: $1"; missing=$((missing+1)); return; fi
  sips -Z 2000 -s format jpeg -s formatOptions 80 "$SRC/$1" --out "$DEST/$2" >/dev/null
  sips -Z 700  -s format jpeg -s formatOptions 75 "$SRC/$1" --out "$DEST/$3" >/dev/null
  echo "done: $2"
}

convert '_DSC0177 - Sparsha Ray.png' sparsha-ray-1.jpg sparsha-ray-1-small.jpg
convert '20230711_025411 - Ritvik Edoliya.jpg' ritvik-edoliya-1.jpg ritvik-edoliya-1-small.jpg
convert '20230731_205657 - RAKESH SHARMA.jpg' rakesh-sharma-1.jpg rakesh-sharma-1-small.jpg
convert '20231022_184917 - RAKESH SHARMA.jpg' rakesh-sharma-2.jpg rakesh-sharma-2-small.jpg
convert '20231022_190032 - RAKESH SHARMA.jpg' rakesh-sharma-3.jpg rakesh-sharma-3-small.jpg
convert '20231029_191750 - Ritvik Edoliya.jpg' ritvik-edoliya-2.jpg ritvik-edoliya-2-small.jpg
convert '20240528_161813 - Akshat Bhardwaj.jpg' akshat-bhardwaj-1.jpg akshat-bhardwaj-1-small.jpg
convert '1685634729176 - Dikshit Hira.jpg' dikshit-hira-1.jpg dikshit-hira-1-small.jpg
convert 'DSC_0103 - ASWIN R NAIR.jpg' aswin-r-nair-1.jpg aswin-r-nair-1-small.jpg
convert 'IMG_20230602_185641 - Dikshit Hira.jpg' dikshit-hira-2.jpg dikshit-hira-2-small.jpg
convert 'IMG_20231223_163048-01.jpeg - Sarthak R. Bondre.jpg' sarthak-r-bondre-1.jpg sarthak-r-bondre-1-small.jpg
convert 'IMG_20240504_214900009 - Yuvraj Singh Jamwal.jpg' yuvraj-singh-jamwal-1.jpg yuvraj-singh-jamwal-1-small.jpg
convert 'IMG_20240505_230927 - Sanchit Das.jpg' sanchit-das-1.jpg sanchit-das-1-small.jpg
convert 'IMG_20240508_182329 - Dikshit Hira.jpg' dikshit-hira-3.jpg dikshit-hira-3-small.jpg
convert 'IMG20210808201513-02-01.jpeg - Sarthak R. Bondre.jpg' sarthak-r-bondre-2.jpg sarthak-r-bondre-2-small.jpg
convert 'IMG20230701222059-02.jpeg - Sarthak R. Bondre.jpg' sarthak-r-bondre-3.jpg sarthak-r-bondre-3-small.jpg
convert 'IMG20240409021408-01.jpeg - Sarthak R. Bondre.jpg' sarthak-r-bondre-4.jpg sarthak-r-bondre-4-small.jpg
convert 'IMG20240409021641-01.jpeg - Sarthak R. Bondre.jpg' sarthak-r-bondre-5.jpg sarthak-r-bondre-5-small.jpg
convert 'inbound468441735328675285 - purva muley.jpg' purva-muley-1.jpg purva-muley-1-small.jpg
convert 'July milky way 1-02.jpeg - Sarthak R. Bondre.jpg' sarthak-r-bondre-6.jpg sarthak-r-bondre-6-small.jpg
convert 'output - Sparsha Ray.jpg' sparsha-ray-2.jpg sparsha-ray-2-small.jpg
convert 'outputprocessed - Sparsha Ray.jpg' sparsha-ray-3.jpg sparsha-ray-3-small.jpg
convert 'sillari - Sarthak R. Bondre.jpg' sarthak-r-bondre-7.jpg sarthak-r-bondre-7-small.jpg
convert 'stacked_image-2 - Shiv Shankar Singh.jpg' shiv-shankar-singh-1.jpg shiv-shankar-singh-1-small.jpg
convert 'Startrails - Ritvik Edoliya.jpg' ritvik-edoliya-3.jpg ritvik-edoliya-3-small.jpg
convert 'Startrails (1) - Ritvik Edoliya.jpg' ritvik-edoliya-4.jpg ritvik-edoliya-4-small.jpg
convert 'VID_20240324_222025_pipp_lapl5_ap1812_conv-01.jpeg - Sarthak R. Bondre.jpg' sarthak-r-bondre-8.jpg sarthak-r-bondre-8-small.jpg
convert 'VideoCapture_20231021-230035 - Ritvik Edoliya.jpg' ritvik-edoliya-5.jpg ritvik-edoliya-5-small.jpg

echo
echo "Finished. Files not found: $missing"
du -sh "$DEST"