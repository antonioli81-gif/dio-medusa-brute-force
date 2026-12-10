#!/usr/bin/env bash
# Script auxiliar de reconhecimento inicial em ambiente de laboratório controlado (DIO)
# Uso: ./recon.sh <IP_DO_ALVO>

set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Uso: $0 <IP_DO_ALVO>"
  echo "Exemplo: $0 192.168.56.102"
  exit 1
fi

TARGET_IP="$1"

echo "[*] AVISO: Execute este script apenas em ambiente de laboratório autorizado (ex.: Metasploitable 2)."
echo "[*] Alvo: ${TARGET_IP}"
echo

if ! command -v nmap >/dev/null 2>&1; then
  echo "[!] Erro: 'nmap' não encontrado. Instale com: sudo apt install nmap"
  exit 1
fi

echo "[1/2] Verificando serviços FTP (21), HTTP (80) e SMB (139, 445)..."
nmap -sV -sC -p 21,80,139,445 "${TARGET_IP}"

echo
echo "[2/2] Tentando enumeração básica de usuários SMB via NSE..."
nmap --script smb-enum-users.nse -p 139,445 "${TARGET_IP}"

echo
echo "[+] Reconhecimento concluído."
