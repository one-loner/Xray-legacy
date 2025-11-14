#!/bin/bash
if (($EUID !=0)); then
     echo Script must be run by root.
     exit
fi
mkdir /usr/local/etc/xray
cp config.json /usr/local/etc/xray/
cp xray /usr/local/bin/xray
cp xray.service /etc/systemd/system/xray.service
systemctl daemon-reload
systemctl start xray
systemctl status xray
./xray version
echo "Done."
