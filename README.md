# CastLinux - YouTube Cast Receiver Service

Convierte tu ordenador con Ubuntu o Debian en un receptor de Chromecast (emulando una Smart TV) para poder enviar contenido desde la aplicación de YouTube de tu teléfono Android o iOS, todo gestionado fácilmente como un servicio de sistema.

Este proyecto actúa como un wrapper y gestor de servicios para el increíble proyecto [youtube-cast-receiver](https://github.com/GarrettBlackmon/youtube-cast-receiver), permitiendo ejecutarlo en modo de usuario (sin permisos `root`/`sudo`) y poder encenderlo y apagarlo a demanda.

## Características

- 🚫 **Sin permisos root:** Todo se ejecuta en el espacio del usuario (`~/.config/systemd/user/`).
- 📺 **Emulación Smart TV:** Abre la interfaz oficial de YouTube para TV a pantalla completa.
- ⏯️ **Gestor Simplificado:** Un solo script (`manage_service.sh`) para instalar, iniciar y detener el receptor.

## Requisitos

- Sistema operativo basado en Debian / Ubuntu.
- Entorno de escritorio gráfico (X11 o Wayland).
- `curl`, `wget` y `dpkg` instalados en el sistema (suelen venir por defecto).

## Instalación

1. Clona este repositorio:
   ```bash
   git clone https://github.com/tu-usuario/castlinux.git
   cd castlinux
   ```

2. Descarga y extrae el cliente (necesario solo la primera vez). Debido al tamaño, los binarios no están incluidos en el repositorio:
   ```bash
   wget -q https://github.com/GarrettBlackmon/youtube-cast-receiver/releases/download/v1.0.1/youtube-cast-receiver_1.0.1_amd64.deb
   dpkg -x youtube-cast-receiver_1.0.1_amd64.deb app_extracted
   rm youtube-cast-receiver_1.0.1_amd64.deb
   ```

3. Instala el servicio en tu gestor `systemd` de usuario:
   ```bash
   chmod +x manage_service.sh
   ./manage_service.sh install
   ```

## Uso

Una vez instalado, usar el receptor es tan sencillo como encenderlo o apagarlo mediante el script proporcionado:

- **Activar el receptor:**
  ```bash
  ./manage_service.sh start
  ```
  *(La interfaz de YouTube se abrirá en pantalla completa y tu PC aparecerá disponible para transmitir desde el móvil).*

- **Desactivar el receptor:**
  ```bash
  ./manage_service.sh stop
  ```

- **Comprobar el estado del servicio:**
  ```bash
  ./manage_service.sh status
  ```

### Vinculación con tu Teléfono

Si al pulsar el botón de *Cast* (Transmitir) en tu móvil no aparece tu PC automáticamente:
1. Con el receptor encendido, ve a **Configuración > Vincular con código de TV** en la pantalla del ordenador.
2. En la aplicación de YouTube de tu móvil, dirígete a **Configuración > Ver en TV > Introducir código de TV**.
3. Introduce el código que aparece en tu pantalla. 
¡A partir de este momento quedarán enlazados!
