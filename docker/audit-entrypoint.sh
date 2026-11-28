#!/bin/sh
set -eu

mkdir -p /scratch/src /scratch/home /scratch/tmp

tar -C /workspace-ro \
  --exclude=node_modules \
  --exclude=.git \
  --exclude=.next \
  --exclude=.agents \
  -cf - . | tar -C /scratch/src -xf -

ln -s /scratch/node_modules /scratch/src/node_modules

cd /scratch/src

if [ "$#" -eq 0 ]; then
  echo "usage: docker compose -f docker/docker-compose.audit.yml run --rm audit <command...>" >&2
  exit 1
fi

exec timeout "${AUDIT_TIMEOUT:-300}" "$@"
