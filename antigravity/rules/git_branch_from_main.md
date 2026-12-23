# Creación de Ramas desde Main Actualizado

Antes de crear cualquier nueva rama en `api-transporte-metropolitano` o `tuzobus-sistema-gestor`:

1. Sincroniza el `main` local con el `main` de GitHub (`gob/main` si existe el remoto `gob`, o `origin/main` en su defecto) mediante `git fetch gob main:main` (o `git checkout main && git pull gob main` si `main` está limpio).
2. Verifica que `main` quedó actualizado sin conflictos ni divergencias (si `main` local diverge, avisa al usuario antes de sobrescribir).
3. Crea la nueva rama directamente desde ese `main` actualizado (`git checkout -b <nueva-rama> main`).
