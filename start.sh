#!/usr/bin/env bash
docker compose up -d --build
sleep 4
if [ "$(uname)" = "Darwin" ]; then
  open -a "Microsoft Edge" http://localhost:3000
else
  (microsoft-edge http://localhost:3000 || microsoft-edge-stable http://localhost:3000) >/dev/null 2>&1 &
fi
