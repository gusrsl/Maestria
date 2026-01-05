#!/bin/bash

# Script para enviar archivo via netcat
# Ejecutar en VM2 (cuando el servidor está en VM1)
# Uso: ./test_netcat_client.sh <IP_SERVIDOR>

if [ -z "$1" ]; then
    echo "Uso: $0 <IP_SERVIDOR>"
    echo "Ejemplo: $0 192.168.56.10"
    exit 1
fi

SERVER_IP=$1
INPUT_FILE="$HOME/file.in"

echo "=========================================="
echo "Ejercicio 5: Cliente Netcat (TCP)"
echo "=========================================="

# Crear archivo de entrada si no existe
if [ ! -f "$INPUT_FILE" ]; then
    echo "Creando archivo de prueba: $INPUT_FILE"
    echo "Este es un archivo de prueba para el ejercicio Netcat" > "$INPUT_FILE"
    echo "Fecha de creación: $(date)" >> "$INPUT_FILE"
fi

echo "Enviando archivo $INPUT_FILE a $SERVER_IP:8080"
echo "Contenido del archivo:"
echo "----------------------------------------"
cat "$INPUT_FILE"
echo "----------------------------------------"
echo ""

# Enviar archivo via netcat
nc "$SERVER_IP" 8080 < "$INPUT_FILE"

if [ $? -eq 0 ]; then
    echo ""
    echo "Archivo enviado correctamente."
    echo "Verifica en el servidor que el archivo fue recibido."
else
    echo "Error al enviar el archivo. Verifica que el servidor esté corriendo."
fi
