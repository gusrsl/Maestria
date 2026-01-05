#!/bin/bash

# Script para levantar servidor HTTP
# Ejecutar en VM1 o VM2 según el ejercicio
# Uso: ./test_http_server.sh

echo "=========================================="
echo "Ejercicio 3/4: Servidor HTTP"
echo "=========================================="

# Obtener la IP de esta máquina
SERVER_IP=$(hostname -I | awk '{print $2}')
if [ -z "$SERVER_IP" ]; then
    SERVER_IP=$(hostname -I | awk '{print $1}')
fi

# Crear directorio de trabajo si no existe
WORK_DIR="$HOME/http_server"
mkdir -p "$WORK_DIR"
cd "$WORK_DIR"

# Crear archivo de prueba
echo "Este es un archivo de prueba para el ejercicio HTTP" > file.txt
echo "Fecha de creación: $(date)" >> file.txt

echo "Servidor HTTP iniciado en: http://$SERVER_IP:8000"
echo "Archivo disponible en: http://$SERVER_IP:8000/file.txt"
echo ""
echo "El servidor está corriendo. Presiona Ctrl+C para detenerlo."
echo ""
echo "INSTRUCCIONES:"
echo "1. Abre Wireshark en VM1"
echo "2. Inicia una captura nueva sin filtros"
echo "3. En la otra VM, ejecuta el script test_http_client.sh"
echo "4. O usa: wget http://$SERVER_IP:8000/file.txt"
echo ""

# Iniciar servidor HTTP
python3 -m http.server 8000
