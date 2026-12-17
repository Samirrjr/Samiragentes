# Entorno Freepi para Codespaces

Este repositorio contiene únicamente configuración de inicio para el agente oficial Freepi CLI. No es una plataforma nueva y no contiene claves.

## Abrir desde un iPad

1. En GitHub, abre este repositorio y selecciona Code > Codespaces > Create codespace on main (o abre uno existente de este repositorio).
2. En VS Code, abre el menú Terminal > Run Task y elige «Freepi: iniciar con DeepSeek». La primera ejecución puede pedir que revises y aceptes las condiciones y que autorices tu cuenta mediante un código de dispositivo de GitHub. No compartas ese código.
3. En el agente, usa `/model` para verificar el modelo activo y `/usage` para comprobar los créditos. Si el servidor no ofrece el modelo solicitado, selecciónalo manualmente o consulta el catálogo oficial.

También puedes iniciar el agente en una terminal del Codespace:

```bash
npx -y free-pi-cli@latest --device-login --model deepseek-v4.1-flash
```

Para reanudar la sesión más reciente de esa carpeta, utiliza la tarea «Freepi: reanudar sesión».

## Límites y privacidad

- El acceso promocional sin consumo de créditos de ciertos modelos no implica búsquedas, alojamiento o ejecución ilimitados. No actives facturación ni compres créditos sin decidirlo expresamente.
- Codespaces tiene una cuota independiente. Detén el Codespace desde https://github.com/codespaces cuando termines. No está configurado como servidor 24/7.
- No guardes credenciales, códigos de dispositivo, claves de recuperación ni datos privados en este repositorio. Revisa las condiciones y la privacidad de Freepi antes de usarlo con información sensible.
- DeepSeek Harness con el plugin de Freepi no admite Safari oficialmente; por eso esta configuración utiliza la CLI oficial que ya funciona en el entorno remoto.

Documentación: https://freepi.ai/docs/commands-and-flags · https://freepi.ai/docs/models-and-limits · https://freepi.ai/docs/deepseek-harness
