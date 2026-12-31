#!/usr/bin/env bash
# Sorteia uma nova cor para o quadrado e envia ao GitHub.
set -euo pipefail
cd "$(dirname "$(realpath "$0")")"
export GIT_SSH_COMMAND="ssh -o BatchMode=yes -o ConnectTimeout=20"

atual=$(grep -oEm1 -- '--cor: #[0-9a-f]{6}' index.html | cut -d' ' -f2)
nova=$atual
while [ "$nova" = "$atual" ]; do
    nova="#$(od -An -N3 -tx1 /dev/urandom | tr -d ' \n')"
done

sed -i -E "s/--cor: #[0-9a-f]{6}/--cor: $nova/" index.html
git commit -q -m "$nova" -- index.html
echo "$(date '+%F %T')  $atual -> $nova"
# Se falhar, o commit fica salvo e vai junto no próximo push
timeout 300 git push -q origin main
