#!/bin/bash

if [ $(whoami) != "root" ]; then
	echo "ERROR: Script must be run as root"; exit 1
fi

DEST_FILE=wazuh_install_script.sh
INSTALL_LOG_FILE=/tmp/wazuh_install_log.txt

sed -i s/http:/https:/ /etc/apt/source.list

apt-get install -y curl tee

curl https://packages.wazuh.com/4.14/wazuh-install.sh | \
sed s/software-common-properties/build-essential/ > \
$DEST_FILE && \

bash $DEST_FILE -a -o | tee $INSTALL_LOG_FILE && \

echo "Installation has been done. Default password is temporary available using \"grep Password $INSTALL_LOG_FILE\""

