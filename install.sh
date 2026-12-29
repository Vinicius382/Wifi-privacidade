#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Execute com sudo: sudo ./install.sh"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install -Dm755 "${SCRIPT_DIR}/bin/wifi-privacidade" /usr/local/bin/wifi-privacidade
install -Dm755 "${SCRIPT_DIR}/bin/wifi-privacidade-gui" /usr/local/bin/wifi-privacidade-gui
install -Dm644 "${SCRIPT_DIR}/data/wifi-privacidade.desktop" /usr/local/share/applications/wifi-privacidade.desktop

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database /usr/local/share/applications >/dev/null 2>&1 || true
fi

echo "Instalacao concluida."
echo "Voce pode abrir 'Wi-Fi Privacidade' no menu de aplicativos ou usar 'sudo wifi-privacidade ativar'."
