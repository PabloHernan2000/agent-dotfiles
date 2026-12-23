# agent-dotfiles

Configuración global compartida para agentes de IA (Antigravity y otros agentes compatibles con `~/.agents/skills`).

## Estructura

- `agents-skills/`: Skills compartidas multi-agente (`~/.agents/skills/`).
- `.skill-lock.json`: Lockfile completo de `npx skills` (`~/.agents/.skill-lock.json`).
- `antigravity/`:
  - `AGENTS.md`: Regla global base (`codebase-memory`).
  - `rules/`: Reglas globales (`global_engineering_standards.md`, `index_preference.md`, `git_branch_from_main.md`).
  - `skills/`: 36 skills curadas (30 directas + 6 enlaces relativos a `agents-skills/`).
  - `mcp_config.example.json`: Plantilla sin rutas locales ni secretos para MCPs.
- `install.sh`: Script para enlazar la configuración en una máquina nueva.

## Uso en una PC nueva

### macOS, Linux y Windows (WSL)

```bash
git clone https://github.com/PabloHernan2000/agent-dotfiles.git
cd agent-dotfiles
chmod +x install.sh
./install.sh
```

> **Nota para Linux / WSL:** Si usas `mcp_config.json`, ajusta las rutas y la variable `PATH` (por ejemplo, si no usas Homebrew en `/opt/homebrew/bin`).

### Windows nativo (PowerShell / CMD)

Para que los symlinks de `antigravity/skills/` funcionen correctamente en Windows:
1. Activa el **Modo Desarrollador** en Windows (*Configuración → Sistema → Para desarrolladores*) o ejecuta la terminal como Administrador.
2. Clona el repositorio habilitando symlinks en Git:
   ```powershell
   git clone -c core.symlinks=true https://github.com/PabloHernan2000/agent-dotfiles.git
   ```
3. Ejecuta `install.sh` desde **Git Bash** (o enlaza manualmente hacia `%USERPROFILE%\.gemini\config` y `%USERPROFILE%\.agents\skills`).

Si usas MCPs locales (`codebase-memory`, `obsidian`), copia `antigravity/mcp_config.example.json` a `~/.gemini/config/mcp_config.json` (o `%USERPROFILE%\.gemini\config\mcp_config.json`) y ajusta las rutas de esa máquina.

## Prompt para generar `AGENTS.md` en cualquier proyecto

Copia y pega este prompt al abrir cualquier repositorio nuevo o existente:

```text
Analiza este repositorio antes de escribir nada (indexa el proyecto con codebase-memory si aún no lo está y revisa los archivos de configuración principales como package.json, pubspec.yaml, pyproject.toml, Dockerfile, etc.).

Con base únicamente en lo que observes en el código real, redacta un archivo `AGENTS.md` en la raíz del proyecto que sea conciso, accionable y de alto valor (máximo ~120 líneas, sin relleno) con las siguientes secciones:

1. **Resumen y Stack:** Qué hace el proyecto, lenguaje/framework principal, base de datos y servicios externos detectados.
2. **Arquitectura y Estructura:** Patrón arquitectónico usado y propósito de las carpetas clave.
3. **Comandos Esenciales:** Comandos exactos para instalar, correr en local, hacer build, correr linter/typecheck, tests y migraciones (solo los que realmente existan en el repo).
4. **Convenciones del Proyecto:** Patrones de código, manejo de errores, validación, estructura de módulos, estilos/UI o branching que ya sigue el proyecto y que deben respetarse.
5. **Reglas Críticas y Precauciones:** Variables de entorno requeridas (solo nombres, nunca valores), archivos autogenerados o delicados que no deben editarse a mano, y gotchas importantes.
6. **Skills Recomendadas:** Lista breve de las skills activas más relevantes para este stack específico.

Muéstrame el borrador primero o pregúntame si falta algún detalle de negocio antes de guardar `AGENTS.md`.
```

## Cómo actualizar las skills

### 1. En tu PC principal
Las skills instaladas vía `npx skills` (en `agents-skills/` y rastreadas en `.skill-lock.json`) se actualizan con:

```bash
npx skills update -g
```

Después de actualizar:
1. Revisa qué cambió dentro del repo antes de confirmar:
   ```bash
   cd /ruta/a/agent-dotfiles
   git status
   git diff
   ```
   *(Si `npx skills` llegara a reenlazar alguna skill que ya habías depurado en `antigravity/skills/`, puedes descartarla con `rm antigravity/skills/<nombre>` antes de hacer commit).*
2. Guarda y sube los cambios:
   ```bash
   git add -A
   git commit -m "chore: update skills"
   git push
   ```

### 2. En tus demás PCs
No hace falta volver a correr `npx skills update -g`; solo descarga los cambios del repo:

```bash
cd /ruta/a/agent-dotfiles
git pull
```

*(Las 30 skills directas dentro de `antigravity/skills/` que no provienen de `npx skills` también se actualizan directamente editándolas en este repo y haciendo `git pull`).*
