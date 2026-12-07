#!/usr/bin/env bash

DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

echo "=== BUILDING ==="
UNIT_FOLDER="$(nix build --file "${DIR}/../default.nix" "$(hostname).systemd-user" --print-out-paths)"

echo "=== LINKING ==="
for unit in "${UNIT_FOLDER}"/*.service; do
	ln -sf "$unit" "${HOME}/.config/systemd/user/$(basename "$unit")"
done

echo "=== RELOADING DAEMON ==="
systemctl --user daemon-reload


echo "=== RESTARTING SERVICES ==="
for unit in "${UNIT_FOLDER}"/*.service; do
	systemctl --user restart "$(basename "$unit")"
done
