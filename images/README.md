# 📸 Pasta de Evidências (Capturas Simuladas)

Esta pasta reúne as **capturas de tela simuladas ilustrativas** de cada etapa do laboratório controlado (VirtualBox Host-Only, Nmap e Medusa contra FTP, DVWA e SMB).

## Arquivos Disponíveis

1. [`01-virtualbox-host-only.png`](01-virtualbox-host-only.png) — Simulação da configuração de rede *Host-Only* (`vboxnet0`, `192.168.56.0/24`) entre Kali Linux e Metasploitable 2.
2. [`02-nmap-reconhecimento.png`](02-nmap-reconhecimento.png) — Simulação da varredura `nmap -sV -sC -p 21,80,139,445 192.168.56.102`.
3. [`03-medusa-ftp.png`](03-medusa-ftp.png) — Simulação da execução do Medusa no módulo `ftp` e validação via cliente `ftp`.
4. [`04-medusa-dvwa.png`](04-medusa-dvwa.png) — Simulação da automação no formulário web do DVWA com `web-form` e validação HTTP.
5. [`05-medusa-smb.png`](05-medusa-smb.png) — Simulação da enumeração de usuários SMB (`smb-enum-users.nse`), *password spraying* com `smbnt` e listagem com `smbclient`.

> Caso deseje substituir por capturas tiradas diretamente da sua VM, basta salvar os prints com os mesmos nomes de arquivo acima.
