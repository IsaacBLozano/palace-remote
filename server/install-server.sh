#!/usr/bin/env bash
# Palace Remote - servidor de ID/relay (hbbs + hbbr, RustDesk Server OSS)
# Testado em Ubuntu 22.04/24.04 e Debian 12. Rode como root:
#   curl -fsSL https://raw.githubusercontent.com/IsaacBLozano/palace-remote/master/server/install-server.sh | sudo bash
set -euo pipefail

DIR=/opt/palace-remote-server
mkdir -p "$DIR/data"
cd "$DIR"

if ! command -v docker >/dev/null 2>&1; then
  echo ">> Instalando Docker..."
  curl -fsSL https://get.docker.com | sh
fi

cat > docker-compose.yml <<'YML'
services:
  hbbs:
    container_name: palace-hbbs
    image: rustdesk/rustdesk-server:latest
    command: hbbs
    volumes: ["./data:/root"]
    network_mode: host
    depends_on: [hbbr]
    restart: unless-stopped
  hbbr:
    container_name: palace-hbbr
    image: rustdesk/rustdesk-server:latest
    command: hbbr
    volumes: ["./data:/root"]
    network_mode: host
    restart: unless-stopped
YML

docker compose up -d

# Firewall (se o ufw estiver ativo)
if command -v ufw >/dev/null 2>&1 && ufw status | grep -q "Status: active"; then
  ufw allow 21114:21119/tcp
  ufw allow 21116/udp
fi

# Oracle Cloud: as imagens Ubuntu vem com iptables bloqueando tudo exceto SSH (regra REJECT).
if command -v iptables >/dev/null 2>&1 && iptables -S INPUT 2>/dev/null | grep -q -- "-j REJECT"; then
  echo ">> Liberando portas no iptables (Oracle Cloud)..."
  for p in 21114 21115 21116 21117 21118 21119; do
    iptables -C INPUT -p tcp --dport $p -j ACCEPT 2>/dev/null || iptables -I INPUT 1 -p tcp --dport $p -j ACCEPT
  done
  iptables -C INPUT -p udp --dport 21116 -j ACCEPT 2>/dev/null || iptables -I INPUT 1 -p udp --dport 21116 -j ACCEPT
  if command -v netfilter-persistent >/dev/null 2>&1; then
    netfilter-persistent save
  else
    mkdir -p /etc/iptables && iptables-save > /etc/iptables/rules.v4
  fi
fi

echo ">> Aguardando a chave ser gerada..."
for i in $(seq 1 30); do [ -s data/id_ed25519.pub ] && break; sleep 1; done

IP=$(curl -fsS https://api.ipify.org || hostname -I | awk '{print $1}')
echo
echo "=============================================================="
echo " Servidor Palace Remote no ar."
echo " Cadastre estes dois secrets no GitHub (Settings > Secrets > Actions):"
echo
echo "   PALACE_RENDEZVOUS_SERVER = $IP"
echo "   PALACE_RS_PUB_KEY        = $(cat data/id_ed25519.pub)"
echo
echo " Portas abertas necessarias no provedor: TCP 21114-21119, UDP 21116"
echo " Guarde $DIR/data (contem a chave privada do servidor)."
echo "=============================================================="
