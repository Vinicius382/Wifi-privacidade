#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Execute com sudo: sudo ./uninstall.sh"
    exit 1
fi

if [[ -x /usr/local/bin/wifi-privacidade && -f /etc/NetworkManager/conf.d/99-wifi-privacy.conf ]]; then
    echo "Revertendo configuracoes ativas antes de desinstalar..."
    /usr/local/bin/wifi-privacidade reverter || true
fi

rm -f /usr/local/bin/wifi-privacidade
rm -f /usr/local/bin/wifi-privacidade-gui
rm -f /usr/local/share/applications/wifi-privacidade.desktop
rm -rf /var/lib/wifi-privacidade

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database /usr/local/share/applications >/dev/null 2>&1 || true
fi

echo "Desinstalacao concluida."
