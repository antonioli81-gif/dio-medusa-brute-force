# 🖥️ Guia de Configuração do Ambiente (VirtualBox + Host-Only)

Este guia descreve como isolar as duas máquinas virtuais (**Kali Linux** e **Metasploitable 2**) no **Oracle VirtualBox** utilizando uma rede **Host-Only (Rede Exclusiva de Hospedeiro)**.

---

## 1. Criação da Rede Host-Only no VirtualBox

1. Abra o **VirtualBox**.
2. Acesse **Arquivo → Ferramentas → Gerenciador de Redes** (ou *Host Network Manager*).
3. Caso não exista uma interface como `vboxnet0` (ou *VirtualBox Host-Only Ethernet Adapter*), clique em **Criar**.
4. Verifique se o **Servidor DHCP** está habilitado para a faixa desejada (por padrão, algo como `192.168.56.100` a `192.168.56.254`, máscara `255.255.255.0`).

---

## 2. Configuração das VMs

Em **ambas** as VMs (**Kali Linux** e **Metasploitable 2**):

1. Clique com o botão direito na VM → **Configurações → Rede**.
2. No **Adaptador 1**:
   - Marque **Habilitar placa de rede**.
   - Em **Conectado a**, selecione **Placa exclusiva de hospedeiro (Host-Only Adapter)**.
   - Selecione o adaptador criado no passo 1.

> [!IMPORTANT]
> Mantenha a VM **Metasploitable 2** **desconectada da rede Bridge ou NAT** se não precisar baixar pacotes nela, evitando expor um sistema intencionalmente vulnerável à rede local ou à internet.

---

## 3. Verificação de Conectividade

1. Inicie a VM **Metasploitable 2** (credenciais padrão de laboratório: `msfadmin` / `msfadmin`).
2. Verifique o IP recebido:
   ```bash
   ifconfig
   ```
3. Inicie a VM **Kali Linux** e verifique seu IP:
   ```bash
   ip a
   ```
4. Teste a conectividade do Kali para o Metasploitable 2:
   ```bash
   ping -c 4 <IP_METASPLOITABLE>
   ```

---

## 4. Acesso ao DVWA no Metasploitable 2

1. No navegador do Kali Linux, acesse:
   ```text
   http://<IP_METASPLOITABLE>/dvwa/
   ```
2. Faça login com as credenciais padrão do DVWA (`admin` / `password`).
3. No menu lateral, acesse **DVWA Security** e altere o nível para **Low** (ou teste progressivamente *Medium* e *High* para observar como controles como atrasos e tokens anti-CSRF dificultam a automação).
4. Abra o módulo **Brute Force** no menu lateral e capture o cookie `PHPSESSID` via DevTools (`F12`).
