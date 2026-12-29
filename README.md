# wifi-privacidade

Utilitario simples para alternar configuracoes de privacidade de rede ao conectar em Wi-Fi publico no Linux (Fedora/GNOME), com script de terminal e interface grafica em GTK4/Libadwaita.

A ideia e ligar um conjunto de protecoes nativas do sistema quando estiver em redes publicas e reverter tudo para o estado original ao voltar para casa.

## O que o modo ativo faz

- Gera um endereco MAC aleatorio a cada conexao Wi-Fi e durante a busca por redes (`NetworkManager`).
- Bloqueia o envio do hostname via DHCP (IPv4 e IPv6) e troca `dhcp-client-id`, `dhcp-duid` e `stable-id` para valores temporarios.
- Define o hostname local como `localhost` e desativa a checagem de conectividade do NetworkManager.
- Desativa anuncios na rede local (`avahi-daemon`, mDNS e LLMNR).
- Ativa DNS criptografado via DNS-over-TLS (`systemd-resolved`, usando Quad9 e Cloudflare como fallback) e impede o uso do DNS fornecido pelo roteador Wi-Fi.
- Altera a zona padrao do `firewalld` para `drop` (ignora conexoes de entrada nao solicitadas e pings).
- Aplica ajustes de kernel via `sysctl`: desativa `tcp_timestamps`, ignora pings ICMP IPv4 e ativa enderecos IPv6 temporarios (`use_tempaddr=2`).

Na primeira ativacao, o estado original do sistema (hostname, zona do firewall, estado do Avahi e parametros de `sysctl`) e salvo em `/var/lib/wifi-privacidade/state.env` para ser restaurado ao desativar.

## Requisitos

Testado no Fedora 45 Workstation (GNOME). Funciona em distribuicoes Linux que utilizem:

- `NetworkManager`
- `systemd-resolved`
- `firewalld` (opcional; se nao estiver ativo, o ajuste de firewall e ignorado)
- `ethtool`
- Para a interface grafica: `python3`, `GTK 4`, `libadwaita` e `pkexec`

## Instalacao

```bash
git clone https://github.com/SEU_USUARIO/wifi-privacidade.git
cd wifi-privacidade
sudo ./install.sh
```

Apos instalar, o aplicativo **Wi-Fi Privacidade** aparece no menu do GNOME.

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
