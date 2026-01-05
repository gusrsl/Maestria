#!/bin/bash

# Script para hacer petición HTTP como cliente
# Ejecutar en VM2 (cuando el servidor está en VM1) o viceversa
# Uso: ./test_http_client.sh <IP_SERVIDOR>

if [ -z "$1" ]; then
    echo "Uso: $0 <IP_SERVIDOR>"
    echo "Ejemplo: $0 192.168.56.10"
    exit 1
fi

SERVER_IP=$1

echo "=========================================="
echo "Ejercicio 3/4: Cliente HTTP"
echo "=========================================="

echo "Haciendo petición HTTP a http://$SERVER_IP:8000/file.txt"
echo ""

# Usar wget para hacer la petición
wget -O file_downloaded.txt http://$SERVER_IP:8000/file.txt

if [ $? -eq 0 ]; then
    echo ""
    echo "Archivo descargado correctamente:"
    echo "----------------------------------------"
    cat file_downloaded.txt
    echo "----------------------------------------"
    echo ""
    echo "=========================================="
    echo "Busca en Wireshark las tramas HTTP:"
    echo "- Filtro recomendado: http"
    echo "- Deberías ver una petición GET /file.txt HTTP/1.1"
    echo "- Y una respuesta HTTP 200 OK con el contenido del archivo"
    echo "- El contenido del archivo será visible en texto plano"
    echo "=========================================="
else
    echo "Error al descargar el archivo. Verifica que el servidor esté corriendo."
fi
