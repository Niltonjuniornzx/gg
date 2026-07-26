# Liberar acesso root via SSH

Script para sistemas Linux baseados em **Ubuntu/Debian** que habilita o acesso SSH do usuário `root` usando senha.

## O que o script faz

- Habilita `PermitRootLogin yes` no SSH.
- Habilita `PasswordAuthentication yes`.
- Ajusta configurações adicionais do Ubuntu/Debian, quando existirem.
- Reinicia o serviço SSH.
- Remove as regras atuais do `iptables`.
- Solicita e define uma nova senha para o usuário `root`.

> [!WARNING]
> Este script altera configurações sensíveis de segurança e executa `iptables -F`, removendo as regras atuais do firewall. Use apenas em uma VPS própria e mantenha a sessão SSH atual aberta até confirmar que o novo acesso funciona.

## Requisitos

- Ubuntu ou Debian.
- Acesso ao usuário `root` ou permissão para usar `sudo`.
- `wget` ou `curl` instalado.

## Instalação e execução

### Usando `wget`

```bash
wget https://raw.githubusercontent.com/Niltonjuniornzx/senha/refs/heads/main/senha.sh
chmod +x senha.sh
sudo ./senha.sh
```

### Usando `curl`

```bash
curl -fLo senha.sh https://raw.githubusercontent.com/Niltonjuniornzx/senha/refs/heads/main/senha.sh
chmod +x senha.sh
sudo ./senha.sh
```

Quando solicitado, digite a nova senha do usuário `root`.

> Não execute usando `curl ... | bash`, pois o script precisa ler a senha pelo terminal durante a execução.

## Acessar como root

Depois que o script terminar, abra outro terminal e teste:

```bash
ssh root@IP_DA_VPS
```

Substitua `IP_DA_VPS` pelo endereço IP do servidor.

Não feche sua conexão atual antes de confirmar que o novo login funciona.

## Recomendações de segurança

- Use uma senha longa, forte e exclusiva.
- Restrinja a porta SSH no firewall aos IPs necessários.
- Prefira autenticação por chave SSH sempre que possível.
- Depois do teste, considere desabilitar novamente o login por senha.
- Verifique as regras do firewall após executar o script.

## Compatibilidade

O script foi pensado para distribuições Ubuntu/Debian que utilizem:

- `/etc/ssh/sshd_config`
- serviço `ssh`
- `iptables`

Outras distribuições podem usar caminhos ou nomes de serviço diferentes.

## Aviso

Você é responsável pelas alterações feitas no servidor. Revise o conteúdo do arquivo antes de executá-lo em produção.

