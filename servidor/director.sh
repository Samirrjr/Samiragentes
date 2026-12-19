#!/usr/bin/env bash
# Director interactivo para una VM Linux con systemd de usuario.
set -euo pipefail
umask 077
cd "$HOME"
name=director-telegram
unit=director-freepi.service
file="$HOME/.config/systemd/user/$unit"
client="$HOME/.local/bin/director-freepi"
session() { tmux -L oficina-director "$@"; }
alive() { session has-session -t "=$name" 2>/dev/null; }
case "${1:-ayuda}" in
  instalar)
    [[ -z "${CODESPACES:-}" && $EUID -ne 0 ]] || { echo "Usa una VM con usuario normal, fuera de Codespaces."; exit 1; }
    for cmd in node free-pi-cli tmux systemctl loginctl; do command -v "$cmd" >/dev/null || { echo "Falta $cmd"; exit 1; }; done
    [[ -d "$HOME/samir/oficina" ]] || { echo 'Primero importa tu carpeta oficina en ~/samir/oficina.'; exit 1; }
    [[ ! -e "$file" && ! -e "$client" ]] || { echo "Ya hay una instalación. No se sobrescribe."; exit 1; }
    PATH="$HOME/.local/bin:/usr/local/bin:/usr/bin:/bin"
    for cmd in node free-pi-cli tmux; do command -v "$cmd" >/dev/null || { echo "Falta $cmd en el PATH del servicio"; exit 1; }; done
    systemctl --user show-environment >/dev/null
    mkdir -p "$(dirname "$client")" "$(dirname "$file")"
    install -m 700 "$0" "$client"
    cat > "$file" <<'UNIT'
[Unit]
Description=Director Freepi interactivo
StartLimitIntervalSec=600
StartLimitBurst=4
[Service]
Type=simple
ExecStart=%h/.local/bin/director-freepi vigilar
Restart=on-failure
RestartSec=30
UMask=0077
NoNewPrivileges=yes
[Install]
WantedBy=default.target
UNIT
    systemctl --user daemon-reload
    echo 'Tras iniciar sesión en Freepi y detener el director anterior, ejecuta ~/.local/bin/director-freepi activar'
    ;;
  activar)
    loginctl enable-linger "$(id -un)"
    systemctl --user enable --now "$unit"
    ;;
  vigilar)
    export PATH="$HOME/.local/bin:/usr/local/bin:/usr/bin:/bin"
    [[ -d "$HOME/samir/oficina" ]] || exit 1
    command -v free-pi-cli >/dev/null
    if ! alive; then
      session new-session -d -s "$name" -x 120 -y 36 -c "$HOME/samir" 'exec free-pi-cli --continue'
    fi
    while alive; do sleep 15; done
    exit 1
    ;;
  abrir) exec tmux -L oficina-director attach-session -t "=$name" ;;
  estado) systemctl --user is-active "$unit"; session list-sessions ;;
  parar) systemctl --user disable --now "$unit" ;;
  *) echo 'Opciones: instalar | activar | abrir | estado | parar' ;;
esac
