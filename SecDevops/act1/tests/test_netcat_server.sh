#!/bin/bash

# Script para levantar servidor netcat
# Ejecutar en VM1 (donde está Wireshark)
# Uso: ./test_netcat_server.sh

echo "=========================================="
echo "Ejercicio 5: Servidor Netcat (TCP)"
echo "=========================================="

# Obtener la IP de esta máquina
SERVER_IP=$(hostname -I | awk '{print $2}')
if [ -z "$SERVER_IP" ]; then
    SERVER_IP=$(hostname -I | awk '{print $1}')
fi

OUTPUT_FILE="$HOME/file.out"

echo "Servidor Netcat escuchando en puerto 8080"
echo "IP del servidor: $SERVER_IP"
echo "El contenido recibido se guardará en: $OUTPUT_FILE"
echo ""
echo "INSTRUCCIONES:"
echo "1. Abre Wireshark en VM1"
echo "2. Inicia una captura nueva sin filtros"
echo "3. En la otra VM, ejecuta el script test_netcat_client.sh"
echo "4. O usa: nc $SERVER_IP 8080 < file.in"
echo ""

# Limpiar archivo de salida si existe
rm -f "$OUTPUT_FILE"

# Iniciar servidor netcat
echo "Esperando conexión en puerto 8080..."
nc -l 8080 > "$OUTPUT_FILE"

if [ -f "$OUTPUT_FILE" ] && [ -s "$OUTPUT_FILE" ]; then
    echo ""
    echo "Archivo recibido correctamente:"
    echo "----------------------------------------"
    cat "$OUTPUT_FILE"
    echo "----------------------------------------"
    echo ""
    echo "=========================================="
    echo "Busca en Wireshark las tramas TCP:"
    echo "- Filtro recomendado: tcp.port == 8080"
    echo "- Deberías ver el handshake TCP (SYN, SYN-ACK, ACK)"
    echo "- Luego verás las tramas con el contenido del archivo"
    echo "- Finalmente verás el cierre de conexión (FIN)"
    echo "=========================================="
else
    echo "No se recibió ningún dato."
fi
