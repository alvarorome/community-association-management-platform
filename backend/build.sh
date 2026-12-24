#!/usr/bin/env bash
set -o errexit

pip install -r requirements.txt
python manage.py collectstatic --no-input
python manage.py migrate

# Demo/validation catalogue is optional. Do not seed it automatically in a
# production database; use the association's approved inventory instead.
if [ "${IMPORT_VALIDATION_CATALOG:-false}" = "true" ]; then
  python manage.py importar_libros --usar-listado-validacion
fi
