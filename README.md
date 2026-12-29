# wifi-privacidade

Utilitario simples para alternar configuracoes de privacidade de rede ao conectar em Wi-Fi publico no Linux, com script de terminal e interface grafica em GTK4/Libadwaita.

A ideia e ligar um conjunto de protecoes nativas do sistema quando estiver em redes publicas e reverter tudo para o estado original ao voltar para casa.

## O que o modo ativo faz

- Gera um endereco MAC aleatorio a cada conexao Wi-Fi e durante a busca por redes (`NetworkManager`).
- Bloqueia o envio do hostname via DHCP (IPv4 e IPv6) e troca `dhcp-client-id`, `dhcp-duid` e `stable-id` para valores temporarios.
- Define o hostname local como `localhost` e desativa a checagem de conectividade do NetworkManager.
- Desativa anuncios na rede local (`avahi-daemon`, mDNS e LLMNR).
- Ativa DNS criptografado via DNS-over-TLS (`systemd-resolved`, usando Quad9 e Cloudflare como fallback) e impede o uso do DNS fornecido pelo roteador Wi-Fi.
- Configura o firewall automaticamente: altera para a zona `drop` se o sistema usar `firewalld`, ou ativa o bloqueio de entrada se usar `ufw`.
- Aplica ajustes de kernel via `sysctl`: desativa `tcp_timestamps`, ignora pings ICMP IPv4 e ativa enderecos IPv6 temporarios (`use_tempaddr=2`).

Na primeira ativacao, o estado original do sistema (hostname, configuracao do firewall, estado do Avahi e parametros de `sysctl`) e salvo em `/var/lib/wifi-privacidade/state.env` para ser restaurado ao desativar.

## Compatibilidade e requisitos

Testado no Fedora 45 Workstation. Funciona em distribuicoes Linux que utilizem `NetworkManager`, com suporte automatico para:

- Firewall: `firewalld` (Fedora, openSUSE, RHEL/Rocky/Alma) ou `ufw` (Ubuntu, Linux Mint, Pop!_OS, Debian). Se nenhum dos dois estiver presente, o restante das protecoes continua funcionando normalmente.
- DNS criptografado: `systemd-resolved` (padrao no Fedora, Ubuntu, Mint, Pop!_OS e comum no Arch).

### Interface grafica

A janela grafica usa `python3`, `GTK 4`, `libadwaita` e `pkexec`. Ela abre em qualquer ambiente desktop (GNOME, KDE Plasma, XFCE, Cinnamon, Hyprland, etc.), mas fora do Fedora Workstation esses pacotes podem nao vir instalados por padrao.

Se a interface grafica nao abrir, instale os pacotes correspondentes:

- Fedora: `sudo dnf install python3-gobject gtk4 libadwaita`
- Ubuntu / Mint / Pop!_OS / Debian: `sudo apt install python3-gi gir1.2-gtk-4.0 gir1.2-adw-1`
- Arch / Manjaro: `sudo pacman -S python-gobject gtk4 libadwaita`
- openSUSE: `sudo zypper install python3-gobject gtk4 typelib-1_0-Adw-1`

O script de terminal funciona de forma independente, mesmo sem a interface grafica.

## Instalacao

```bash
git clone https://github.com/Vinicius382/Wifi-privacidade.git
cd Wifi-privacidade
sudo ./install.sh
```

Apos instalar, o aplicativo **Wi-Fi Privacidade** aparece no menu de aplicativos.

## Uso pelo terminal

```bash
sudo wifi-privacidade ativar    # ativa todas as protecoes e DNS criptografado
sudo wifi-privacidade portal    # libera o DNS da rede temporariamente para telas de login
sudo wifi-privacidade reverter  # restaura as configuracoes originais
wifi-privacidade status         # mostra o estado atual
```

O modo `portal` serve para redes publicas (aeroportos, hoteis, shoppings) que exigem autenticacao em pagina de login bloqueada pelo DNS criptografado. Apos concluir o login, basta rodar `ativar` novamente.

## Desinstalacao

```bash
sudo ./uninstall.sh
```

Se as protecoes estiverem ativas no momento da desinstalacao, o script reverte as configuracoes antes de remover os arquivos.

## Limitacoes

Este projeto reduz a exposicao do computador na rede local e oculta consultas DNS do roteador Wi-Fi, mas nao substitui uma VPN ou o Tor. O roteador ainda enxerga que existe um dispositivo conectado e os IPs de destino do trafego.

## Licenca

MIT. Veja [LICENSE](LICENSE).
