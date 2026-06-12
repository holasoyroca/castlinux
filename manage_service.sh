#!/bin/bash

SERVICE_NAME="youtube-cast-receiver.service"
USER_SYSTEMD_DIR="$HOME/.config/systemd/user"

case "$1" in
    install)
        echo "Instalando servicio en $USER_SYSTEMD_DIR..."
        mkdir -p "$USER_SYSTEMD_DIR"
        cp "$SERVICE_NAME" "$USER_SYSTEMD_DIR/"
        systemctl --user daemon-reload
        systemctl --user enable "$SERVICE_NAME"
        echo "Servicio instalado y habilitado para el arranque."
        ;;
    start)
        echo "Iniciando YouTube Cast Receiver..."
        systemctl --user start "$SERVICE_NAME"
        echo "Servicio iniciado."
        ;;
    stop)
        echo "Deteniendo YouTube Cast Receiver..."
        systemctl --user stop "$SERVICE_NAME"
        echo "Servicio detenido."
        ;;
    status)
        systemctl --user status "$SERVICE_NAME"
        ;;
    *)
        echo "Uso: $0 {install|start|stop|status}"
        echo "  install: Instala el servicio en systemd (usuario)"
        echo "  start  : Activa la función de Chromecast (inicia la app)"
        echo "  stop   : Desactiva la función (cierra la app)"
        echo "  status : Muestra el estado del servicio"
        exit 1
        ;;
esac
