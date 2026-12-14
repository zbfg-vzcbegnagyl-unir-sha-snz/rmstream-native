#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

RCC="${RCC:-rcc}"

echo "Validating QML..."
qmlformat controller/RMStreamController.qml >/dev/null

echo "Compiling resources..."
"$RCC" --binary --no-compress \
    controller/resources.qrc \
    -o rmstream-native.rcc

echo "Build completed successfully."
