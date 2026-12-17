set -e
enc() { # src id previewStart
  src="$1"; id="$2"; ps="$3"
  ffmpeg -v error -y -i "$src" -vf "scale=720:1280:flags=lanczos,format=yuv420p" -c:v libx264 -preset veryfast -crf 26 -maxrate 2200k -bufsize 4400k -profile:v high -c:a aac -b:a 96k -ac 2 -movflags +faststart assets/v/$id.mp4
  ffmpeg -v error -y -ss $ps -t 6 -i "$src" -vf "scale=432:768:flags=lanczos,format=yuv420p" -an -c:v libx264 -preset veryfast -crf 29 -profile:v high -movflags +faststart assets/v/$id-p.mp4
  ffmpeg -v error -y -ss $ps -i "$src" -frames:v 1 -vf "scale=432:768" -q:v 4 assets/v/$id.jpg
  echo "$id done"
}
W=/home/claude/work
enc "/home/claude/reel/Showreel - Nao e so edicao (voz completa, final dinamico).mp4" showreel 13.2 &
enc "/home/claude/ig/O cliente chega no seu Instagram.mp4" cliente-instagram 6.6
wait
enc "$W/Video 3 - Arquitetura da retencao (presets).mp4" arquitetura-retencao 20 &
enc "$W/Video 2 - O segundo 3.mp4" segundo-3 2
wait
enc "$W/Video 1 - Portfolio com voz.mp4" portfolio-laura 10 &
enc "$W/Escova comigo - verde 1080p.mp4" escova-comigo 5
wait
enc $W/sr5/v1.mp4 anuncio-omo 0.5 &
enc $W/sr5/v2.mp4 storytelling-seda 6.8
wait
enc $W/sr5/v3.mp4 conteudo-falado 13.5 &
enc $W/sr5/v4.mp4 beleza-capilar 33.8
wait
enc $W/sr5/v5.mp4 gastronomia 67.6
