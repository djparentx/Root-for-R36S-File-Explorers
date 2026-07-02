#!/bin/bash

if [ "$(id -u)" -ne 0 ]; then
    exec sudo -- "$0" "$@"
fi

echo "Granting root to all file explorers..."
sleep 2

cat > /opt/system/File\ Manager.sh << 'EOF'
#!/bin/bash
exec sudo /opt/dingux/DinguxCommander
EOF

cat > /opt/system/351Files.sh << 'EOF'
#!/bin/bash

cd /opt/351Files
sudo ./351Files-sd2 2>&1 1>351Files.log
printf "\033c" >> /dev/tty1
EOF

touch /tmp/es-restart
pkill -f "/usr/bin/emulationstation/emulationstation$"