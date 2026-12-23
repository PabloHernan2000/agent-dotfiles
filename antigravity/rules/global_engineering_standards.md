# Global Engineering Standards & Skill Routing

Estas reglas aplican a todos los proyectos (existentes y nuevos):

## 1. Arquitectura, Calidad, Testing y Debugging
- Respeta la arquitectura y convenciones previas antes de introducir patrones nuevos; mantén funciones pequeñas, evita duplicar lógica y no des por terminada ninguna tarea sin verificar build, linter o tests.
- Apóyate en `system-designer`, `codebase-memory-mastery`, `debugging-master`, `qa-testing-mastery` y `code-reviewer` (y en web/React en `typescript-pro`, `frontend`, `vercel-react-best-practices`, `vercel-composition-patterns` y `visual-ui-implementation`).

## 2. Seguridad, Backend y APIs
- En cualquier backend, API o integración, valida siempre entradas en el borde, nunca hardcodees secretos ni expongas stack traces o PII en respuestas de error (usa formatos estructurados como RFC 9457).
- Aplica obligatoriamente `backend`, `api-designer`, `secure-code-guardian`, `security-reviewer` y `exception-resilience-mastery`.

## 3. Frontend Web, Mobile y UI/UX
- Al construir, rediseñar o pulir interfaces web o móviles, prioriza diseño responsive/mobile-first, accesibilidad, ausencia de layout shifts y animaciones en propiedades composables (`transform`/`opacity`).
- Apóyate obligatoriamente en `impeccable`, `design-taste-frontend`, `emil-design-eng`, `ui-ux-mastery`, `animate` y `gestures` (y en móvil `mobile-design`, `animate-expo`, `vercel-react-native-skills` o `write-swift` según el stack).

## 4. Bases de Datos, Infraestructura y Observabilidad
- Antes de modificar esquemas de base de datos o infraestructura, diseña migraciones reversibles e índices adecuados, y mantén Dockerfiles, pipelines CI/CD y manifiestos declarativos y reproducibles sin credenciales en texto plano.
- Apóyate en `database-schema-design`, `postgres-pro`, `devops-engineer`, `kubernetes-specialist` y `monitoring-expert`.

## 5. Flujo Git, Documentación, Obsidian y Automatización
- Usa Conventional Commits en Git, mantén intactos los comentarios y docstrings no relacionados con el cambio, y documenta decisiones técnicas clave (ADRs/docs).
- Según la tarea, apóyate en `git-workflow-mastery`, `docs-governance-mastery`, `obsidian-markdown`, `obsidian-cli`, `obsidian-bases` y `n8n-mastery`.
