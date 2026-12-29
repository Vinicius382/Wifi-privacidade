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

if ! python3 -c "import gi; gi.require_version('Gtk', '4.0'); gi.require_version('Adw', '1')" >/dev/null 2>&1; then
    echo
    echo "Aviso: GTK 4 / Libadwaita para Python nao foi detectado."
    echo "O comando de terminal 'sudo wifi-privacidade ativar' ja funciona."
    echo "Para usar a interface grafica, instale os pacotes da sua distro:"
    echo "  Fedora:   sudo dnf install python3-gobject gtk4 libadwaita"
    echo "  Ubuntu:   sudo apt install python3-gi gir1.2-gtk-4.0 gir1.2-adw-1"
    echo "  Arch:     sudo pacman -S python-gobject gtk4 libadwaita"
    echo "  openSUSE: sudo zypper install python3-gobject gtk4 typelib-1_0-Adw-1"
else
    echo "Voce pode abrir 'Wi-Fi Privacidade' no menu de aplicativos ou usar 'sudo wifi-privacidade ativar'."
fi
