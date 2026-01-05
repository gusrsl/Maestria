#!/bin/bash

# Script para generar tráfico ARP
# Ejecutar en VM1: ./test_arp.sh

echo "=========================================="
echo "Ejercicio 1: Captura de tráfico ARP"
echo "=========================================="

# Obtener la IP del gateway
GATEWAY=$(ip route | grep default | awk '{print $3}')

if [ -z "$GATEWAY" ]; then
    echo "No se encontró el gateway. Usando 192.168.56.1 por defecto."
    GATEWAY="192.168.56.1"
fi

echo "Gateway detectado: $GATEWAY"
echo ""
echo "INSTRUCCIONES:"
echo "1. Abre Wireshark en VM1"
echo "2. Inicia una captura nueva sin filtros"
echo "3. Selecciona la interfaz de red (probablemente eth1 o enp0s8)"
echo "4. Presiona Enter para continuar y hacer ping al gateway..."
read

echo "Haciendo ping al gateway $GATEWAY..."
ping -c 3 $GATEWAY

echo ""
echo "=========================================="
echo "Busca en Wireshark las tramas ARP:"
echo "- Filtro recomendado: arp"
echo "- Deberías ver una petición ARP (Who has $GATEWAY?)"
echo "- Y una respuesta ARP con la MAC del gateway"
echo "=========================================="
