cat << 'EOF' > /usr/bin/liberar_root.sh && chmod +x /usr/bin/liberar_root.sh && /usr/bin/liberar_root.sh
#!/bin/bash
clear
[[ "$(whoami)" != "root" ]] && { echo -e "\033[1;31mExecute como root!\033[0m"; exit; }

# Configura SSH
sed -i 's/.*PermitRootLogin.*/PermitRootLogin yes/g' /etc/ssh/sshd_config
sed -i 's/.*PasswordAuthentication.*/PasswordAuthentication yes/g' /etc/ssh/sshd_config

# Configura arquivos extras do Ubuntu/Debian se existirem
[ -f /etc/ssh/sshd_config.d/60-cloudimg-settings.conf ] && sed -i 's/.*PermitRootLogin.*/PermitRootLogin yes/g; s/.*PasswordAuthentication.*/PasswordAuthentication yes/g' /etc/ssh/sshd_config.d/60-cloudimg-settings.conf

service ssh restart
iptables -F

echo -ne "\033[1;32mDefina a nova senha root: \033[1;37m"; read senha
[[ -z "$senha" ]] && { echo -e "\n\033[1;31mSenha invalida!\033[0m"; exit 0; }

echo "root:$senha" | chpasswd
echo -e "\n\033[1;32m[ OK ] - Acesso liberado e senha definida!\033[0m"
EOF