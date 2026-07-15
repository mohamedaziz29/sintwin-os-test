#!/bin/bash

DATA=$(date +%Y-%m-%d_%H-%M)
DEST="/opt/sintwin-ai/backups/openwebui_$DATA.tar.gz"

docker run --rm \
  -v open-webui:/data \
  -v /opt/sintwin-ai/backups:/backup \
  alpine tar -czf /backup/openwebui_$DATA.tar.gz -C /data .

echo "Backup creato: $DEST"
