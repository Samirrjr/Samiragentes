# Director desde el móvil

## Recuperar el Codespace original

En https://github.com/codespaces abre el entorno que contiene la carpeta oficina. Si estás en Bash, ejecuta desde la carpeta original:

```bash
cd /workspaces/codespaces-blank && tmux new-session -A -s director-telegram 'npx -y free-pi-cli@latest --device-login --continue'
```

En Freepi comprueba que es el director con /resume si hace falta y utiliza /remote. Si el director ya está abierto, omite el comando de Bash. No compartas enlaces privados. Este paso es manual y temporal.

## Servidor permanente

Para una VM de uso personal con Linux y systemd de usuario. Usa una cuenta dedicada sin privilegios administrativos. No abras puertos para Freepi. Mantén el acceso administrativo restringido y conserva los permisos de aprobación de Telegram.

1. Prepara Node.js 22.15+ (preferiblemente la LTS actual), npm, tmux y Freepi CLI en el PATH del servicio. Puedes instalar la CLI con `npm install --global --prefix "$HOME/.local" free-pi-cli` y añadir `export PATH="$HOME/.local/bin:$PATH"` a tu sesión. Comprueba `free-pi-cli --version`.
2. Guarda una copia privada de oficina. Revisa y transfiere solo los informes e instrucciones necesarios a ~/samir/oficina por un canal privado, sin claves, sesiones, tokens ni enlaces de Telegram. Revisa scripts antes de usarlos y adapta referencias absolutas a /workspaces/codespaces-blank. No subas la carpeta a este repositorio.
3. Desde el directorio que contiene director.sh ejecuta `bash director.sh instalar`. Esto prepara el servicio sin arrancarlo. Comprueba antes que la cuenta es exclusiva del director. Los demás agentes deben usar directorios distintos.
4. Detén el director antiguo cuando termine sus tareas. En la VM ejecuta `cd ~/samir && free-pi-cli --device-login`. Completa la autenticación y revisa los términos. Usa /model para escoger modelo. Pide al director leer oficina/AGENTS.md y oficina/LEEME.md y verificar el estado guardado. Sal con /exit. La conversación original del Codespace no se transfiere por copiar los informes.
5. Ejecuta `~/.local/bin/director-freepi activar`. Activa la persistencia del gestor de usuario tras cerrar sesión y el inicio automático. Si el sistema pide autorización para linger, debe concederla el administrador de la VM.
6. Ejecuta `~/.local/bin/director-freepi abrir` desde una terminal sin tmux. Usa /remote en Freepi y confirma el vínculo en Telegram. Para separar la terminal sin cerrar Freepi usa Ctrl+B y luego D. Para parar deliberadamente usa `~/.local/bin/director-freepi parar` desde otra terminal. El ajuste linger se mantiene, revísalo al retirar el servidor.
7. Prueba en Telegram con el navegador cerrado. Pide listar los títulos de dos informes locales sin mostrar secretos. Repite tras reiniciar la VM y comprueba la respuesta después de 12 y 22 horas. Si falla, consulta `~/.local/bin/director-freepi estado` y vuelve a abrir la sesión para revisar /remote. Prueba después la delegación con una tarea pequeña.

El servicio recupera el proceso al cerrarse, incluso tras /exit, con reintentos limitados. No detecta una desconexión de Telegram si el proceso sigue vivo, no pulsa aprobaciones ni garantiza que se restaure el vínculo. No crea tareas, no mantiene vivo Codespaces ni evita las cuotas de ningún proveedor.
