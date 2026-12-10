# 🛡️ Medidas de Mitigação e Hardening (Visão Blue Team)

Após simular os ataques de força bruta e *password spraying*, é fundamental compreender como proteger os serviços expostos. Abaixo estão as recomendações práticas por camada.

---

## 1. Política de Credenciais e Autenticação

- **Senhas fortes e únicas:** Proibir senhas padrão (`msfadmin`, `password`, `admin`, `123456`) e senhas baseadas no nome do usuário. Adotar *passphrases* longas (12+ caracteres).
- **Autenticação Multifator (MFA):** Mesmo que uma senha seja descoberta por força bruta ou vazamento, o segundo fator impede o acesso não autorizado.
- **Gestão de contas padrão:** Desabilitar ou renomear contas genéricas (`admin`, `guest`, `test`) sempre que possível.

---

## 2. Hardening de FTP (Porta 21)

- **Migrar para SFTP ou FTPS:** O FTP tradicional trafega usuário e senha em texto claro. Utilize **SFTP** (sobre SSH) ou **FTPS** (FTP sobre TLS).
- **Desabilitar login anônimo:** Garantir `anonymous_enable=NO` (ex.: no `vsftpd.conf`).
- **Rate Limiting e Fail2ban:** Configurar o **Fail2ban** para monitorar `/var/log/vsftpd.log` ou `/var/log/auth.log` e bloquear IPs após poucas tentativas malsucedidas.

Exemplo de jail no Fail2ban (`/etc/fail2ban/jail.local`):

```ini
[vsftpd]
enabled = true
port = ftp,ftp-data,ftps,ftps-data
maxretry = 5
bantime = 3600
findtime = 600
```

---

## 3. Proteção de Formulários Web (DVWA / HTTP)

- **Limitação de taxa (*Rate Limiting*):** Restringir requisições por IP/usuário em endpoints de login usando Nginx (`limit_req_zone`), Apache (`mod_evasive`/`mod_ratelimit`), WAF ou API Gateway.
- **Bloqueio progressivo / Atraso exponencial:** Inserir atrasos crescentes (ou bloqueio temporário da conta/IP) após falhas consecutivas — exatamente como demonstrado nos níveis *High/Impossible* do DVWA.
- **Tokens Anti-CSRF:** Exigir um token único por requisição de formulário dificulta a automação simples com ferramentas como Medusa.
- **CAPTCHA adaptativo:** Exibir desafio CAPTCHA após um limite de tentativas inválidas.
- **Monitoramento de logs:** Alertar sobre picos de respostas HTTP `200`/`401`/`403` ou múltiplos erros de autenticação no mesmo endpoint.

---

## 4. Hardening de SMB (Portas 139 e 445)

- **Desabilitar SMBv1:** Protocolo obsoleto e vulnerável; utilizar apenas SMBv2/SMBv3.
- **Restringir enumeração anônima:** Impedir que usuários não autenticados listem contas e compartilhamentos (`restrict anonymous = 2` no Samba / políticas equivalentes no Windows).
- **Exigir SMB Signing:** Prevenir ataques de interceptação e *relay*.
- **Política de bloqueio de conta (*Account Lockout*):** Configurar limite de tentativas inválidas com janela de observação adequada (equilibrando segurança contra brute force e disponibilidade contra bloqueio em massa por DoS).
- **Segmentação de rede:** Restringir portas `139` e `445` apenas a sub-redes confiáveis via firewall, nunca expondo SMB diretamente à internet.
