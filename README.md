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

```bash
git clone https://github.com/PabloHernan2000/agent-dotfiles.git
cd agent-dotfiles
chmod +x install.sh
./install.sh
```

Si usas MCPs locales (`codebase-memory`, `obsidian`), copia `antigravity/mcp_config.example.json` a `~/.gemini/config/mcp_config.json` y ajusta las rutas de esa máquina.
