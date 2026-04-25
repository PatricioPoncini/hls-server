# `HLS Video Server en Go`

Este proyecto permite servir un video usando el protocolo HLS (HTTP Live Streaming). El repositorio ya incluye los archivos codificados en la carpeta `hls_output`, por lo que es posible probarlo rápidamente.

## `Inicio rápido`

Si no necesitás recodificar el video y solo querés ver cómo funciona:

1. Levantar el servidor:
```shell
go run .
```

2. Abrir el archivo `index.html` en tu navegador.

## `Recodificar y ejecutar`

Si querés cambiar el video original (`video.mp4`) o probar la transcodificación de nuevo desde cero, seguí estos pasos:

1. Limpiar archivos previos (Importante borrar la carpeta para evitar conflictos de segmentos viejos):
```shell
rm -rf hls_output
```
    
2. Ejecutar el script de inicialización:
Este script crea la carpeta, usa ffmpeg para procesar el video y levanta el servidor automáticamente:
```shell
chmod +x init.sh
./init.sh
```

3. Abrir el archivo `index.html` en tu navegador.

## `Requisitos`
- Go (para correr el backend).
- FFmpeg (solo si vas a usar el init.sh para recodificar).
- Navegador de tu elección