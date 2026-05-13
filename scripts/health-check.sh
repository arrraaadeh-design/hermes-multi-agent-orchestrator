#!/usr/bin/env bash
# Cross-VPS Health Check — Verifies all 3 Hermes agents are online
set -euo pipefail

AWS_HOST="${AWS_HOST:-}"
ORACLE_HOST="${ORACLE_HOST:-}"
MINING_HOST="${MINING_HOST:-}"

echo "╔════════════════════════════════╗"
echo "║   Cross-VPS Health Check       ║"
echo "╚════════════════════════════════╝"

check_node() {
    local host=$1 name=$2 key=$3
    local ssh_cmd="ssh -o StrictHostKeyChecking=no -o ConnectTimeout=5"
    [ -n "$key" ] && ssh_cmd+=" -i $key"

    echo -n "[$name] "
    if $ssh_cmd "ubuntu@$host" "curl -s -o /dev/null -w '%{http_code}' http://localhost:20128/api/providers" 2>/dev/null; then
        echo " ✅ 9Router OK"
    else
        echo " ❌ 9Router DOWN"
    fi

    echo -n "[$name] Gateway: "
    if $ssh_cmd "ubuntu@$host" "pm2 list 2>/dev/null | grep -q online || systemctl --user is-active hermes-gateway 2>/dev/null | grep -q active"; then
        echo "✅ Online"
    else
        echo "❌ Offline"
    fi
}

# Check all nodes
[ -n "$AWS_HOST" ] && check_node "$AWS_HOST" "AWS" ""
[ -n "$ORACLE_HOST" ] && check_node "$ORACLE_HOST" "Oracle" "$HOME/.ssh/id_ed25519_oci"
[ -n "$MINING_HOST" ] && check_node "$MINING_HOST" "Mining" ""

echo ""
echo "✅ Health check complete"
