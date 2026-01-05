#!/bin/bash

# Script para generar tráfico DNS
# Ejecutar en VM1: ./test_dns.sh

echo "=========================================="
echo "Ejercicio 2: Captura de tráfico DNS"
echo "=========================================="

echo "INSTRUCCIONES:"
echo "1. Abre Wireshark en VM1"
echo "2. Inicia una captura nueva sin filtros"
echo "3. Selecciona la interfaz de red"
echo "4. Presiona Enter para continuar y hacer ping a www.google.com..."
read

echo "Haciendo ping a www.google.com..."
ping -c 3 www.google.com

echo ""
echo "=========================================="
echo "Busca en Wireshark las tramas DNS:"
echo "- Filtro recomendado: dns"
echo "- Deberías ver una petición DNS (Query: www.google.com)"
echo "- Y una respuesta DNS con la IP resuelta"
echo "- También verás tramas ICMP (ping) después de la resolución DNS"
echo "=========================================="
