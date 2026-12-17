#!/bin/bash
nowDate=$(date +"%Y-%m-%d %H:%M:%S %Z")
echo $nowDate
termialName='Tmux'
sudo chmod 666 /var/run/docker.sock
docker network prune -f
if sudo grep -qF '172.18.0.1' /root/miner.log ||
   [ "$(sudo grep -cF 'Create acceptor on' /root/miner.log)" -ge 3 ]; then
    PBKEY=$(cat PBKEY.txt)
	# Start a new or attach to the existing tmux session
	sudo tmux has-session -t Utopia 2>/dev/null && sudo tmux kill-session -t Utopia
	sudo rm -f /root/miner.log
	# Start a new or attach to the existing tmux session
	sudo tmux new -A -s Utopia -d
	# Send commands to the tmux session
	sudo tmux send-keys -t Utopia "PBKEY=$PBKEY && cd /root && wget -O/root/uam.deb https://github.com/mahaliabpqvn07/temp-2/raw/main/uam-latest_amd64.deb && sudo dpkg -i uam.deb && /opt/uam/uam --pk \$PBKEY" Enter
fi
