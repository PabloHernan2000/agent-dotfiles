# agent-dotfiles

Configuración global compartida para agentes de IA (Antigravity y otros agentes compatibles con `~/.agents/skills`).

## Estructura

- `agents-skills/`: Skills compartidas multi-agente (`~/.agents/skills/`).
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
