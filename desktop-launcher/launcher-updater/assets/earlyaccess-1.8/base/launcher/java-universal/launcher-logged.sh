#!/bin/bash
chmod +x "$0"
cd "$(dirname "$0")"

if [ -f "launcher.conf" ]; then
    source "launcher.conf"
else
    echo "# Launcher configuration bash script" >> launcher.conf
    echo "# Add launcher configuration properties here to customize launcher behaviour further" >> launcher.conf
    echo "# This is a bash script thats sourced during initial startup" >> launcher.conf
fi

export CENTURIA_LAUNCHER_PATH="$PWD/$(basename "$0")"
libs=$(find libs/ -name '*.jar' -exec echo -n :{} \;)
libs=$libs:$(find . -maxdepth 1 -name '*.jar' -exec echo -n :{} \;)
libs=${libs:1}

java -cp "$libs" org.asf.centuria.launcher.updater.LauncherUpdaterMain "$@"

echo Press any key to exit...
read -N1
echo
