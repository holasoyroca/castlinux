# CastLinux - YouTube Cast Receiver Service

**Convierte tu PC, servidor o portátil con Linux (Ubuntu/Debian) en un receptor de Chromecast.**
CastLinux emula una **Smart TV** utilizando el proyecto de código abierto [youtube-cast-receiver](https://github.com/GarrettBlackmon/youtube-cast-receiver). Te permite enviar contenido desde la aplicación oficial de YouTube de tu teléfono (Android o iOS) a la pantalla de tu ordenador, gestionado todo a través de un simple servicio de sistema y de forma totalmente segura (sin necesidad de permisos `root`).

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Linux%20(Ubuntu%2FDebian)-green)

---

## 🌟 Características

- 🚫 **Sin permisos `root`:** La extracción y ejecución de los binarios, así como la gestión del servicio, se realizan íntegramente en el espacio del usuario (`~/.config/systemd/user/`). ¡No necesitas `sudo`!
- 📺 **Emulación Nativa:** Abre la interfaz oficial de YouTube para TV (`youtube.com/tv`) a pantalla completa, brindando una experiencia inmersiva e idéntica a la de una televisión inteligente real.
- ⏯️ **Gestor Simplificado:** Hemos programado un único script (`manage_service.sh`) para instalar el servicio, arrancar la aplicación, detenerla y consultar su estado.
- 🔗 **Soporte multi-red:** Si el protocolo de descubrimiento automático (DIAL/mDNS) falla, puedes vincular el dispositivo usando un "Código de TV", permitiéndote enviar videos incluso si tu móvil y tu PC están en subredes distintas.

---

## 📋 Requisitos Previos

1. **Sistema Operativo:** Basado en Debian / Ubuntu.
2. **Entorno Gráfico:** Es obligatorio contar con un entorno de escritorio (X11 o Wayland) configurado y ejecutándose (con la variable de entorno `DISPLAY=:0` disponible).
3. **Dependencias Base:** `curl`, `wget`, `dpkg` y `git`.

---

## 🚀 Guía de Instalación

1. **Clonar este repositorio:**
   ```bash
   git clone https://github.com/holasoyroca/castlinux.git
   cd castlinux
   ```

2. **Descargar y preparar los binarios:**
   Debido a que los binarios son pesados (aplicación construida sobre Electron), no están incluidos directamente en el repositorio. Debes descargar el paquete oficial y extraerlo localmente:
   ```bash
   wget -q https://github.com/GarrettBlackmon/youtube-cast-receiver/releases/download/v1.0.1/youtube-cast-receiver_1.0.1_amd64.deb
   dpkg -x youtube-cast-receiver_1.0.1_amd64.deb app_extracted
   rm youtube-cast-receiver_1.0.1_amd64.deb
   ```

3. **Instalar el servicio en tu gestor Systemd:**
   Asegúrate de dar permisos de ejecución al gestor y luego instálalo:
   ```bash
   chmod +x manage_service.sh
   ./manage_service.sh install
   ```
   > Esto copiará el archivo `youtube-cast-receiver.service` a tu directorio `~/.config/systemd/user/` y lo dejará listo para ser iniciado.

---

## 🎮 Instrucciones de Uso

Toda la interacción con tu receptor se hace a través de `./manage_service.sh`.

### Activar el modo Chromecast (Iniciar aplicación)
```bash
./manage_service.sh start
```
*Se abrirá YouTube a pantalla completa en tu monitor. Tu equipo aparecerá disponible como una Smart TV en tu red local.*

### Desactivar el modo Chromecast (Detener aplicación)
```bash
./manage_service.sh stop
```
*La ventana se cerrará por completo y el servicio quedará apagado hasta la próxima vez que lo necesites.*

### Comprobar si el servicio está corriendo
```bash
./manage_service.sh status
```

---

## 📱 Vinculación con tu Teléfono

### Opción A: Descubrimiento Automático (Botón Cast)
Si tu teléfono y tu ordenador están conectados a la **misma red WiFi**, al abrir la aplicación de YouTube en tu móvil y pulsar sobre el icono de **Transmitir** (Cast) debería aparecerte el dispositivo automáticamente.

### Opción B: Mediante "Código de TV"
Si la red tiene algún tipo de bloqueo, tienes un router que aísla los clientes, o si estás en una VPN:
1. Con el receptor arrancado en tu ordenador, ve con el teclado/ratón al apartado **Configuración (⚙️) > Vincular con código de TV**.
2. Te aparecerá un código de 12 dígitos en color azul en la pantalla.
3. En la aplicación de YouTube de tu teléfono móvil, dirígete a **Ajustes > Ver en TV > Introducir código de TV**.
4. Introduce el código. ¡El móvil y el ordenador quedarán enlazados para siempre de manera segura!

---

## 🔧 Archivos del Proyecto

- `manage_service.sh`: Script interactivo en Bash que encapsula las órdenes complejas de systemd para que gestionarlo sea intuitivo.
- `youtube-cast-receiver.service`: Unidad de systemd (nivel de usuario) que configura las variables gráficas necesarias (`DISPLAY=:0`, `XAUTHORITY`) y apunta al binario extraído de forma relativa.
- `.gitignore`: Evita que carpetas pesadas como `app_extracted` se suban al repositorio de GitHub accidentalmente.

---
*Desarrollado con ❤️ para llevar una experiencia de Smart TV a distribuciones Linux de escritorio.*
