#!/bin/bash
sudo chmod 666 /var/run/docker.sock
sudo systemctl stop systemd-resolved
sudo systemctl disable systemd-resolved
sudo rm /etc/resolv.conf
echo -e "nameserver 8.8.8.8\nnameserver 8.8.4.4" | sudo tee /etc/resolv.conf
crontab -l | grep -v 'ex_track_uam_tmux.sh' | crontab -
crontab -l | grep -v 'ex_track_uam_swarm.sh' | crontab -
sudo rm -f ~/ex_track_uam_swarm.sh && wget -O ~/ex_track_uam_swarm.sh "https://raw.githubusercontent.com/mahaliabpqvn07/temp-2/main/ex_track_uam_swarm.sh?_=$(date +%s)" && sudo chmod +x ~/ex_track_uam_swarm.sh && (crontab -l 2>/dev/null | grep -v 'ex_track_uam_swarm.sh'; echo "*/15 * * * * $(pwd)/ex_track_uam_swarm.sh") | crontab - && crontab -l
sudo tmux has-session -t Utopia 2>/dev/null && sudo tmux kill-session -t Utopia
file_name=1-docker-compose.yml && sudo rm -rf entrypoint.sh && sudo rm -rf $file_name
wget -O ~/$file_name "https://raw.githubusercontent.com/mahaliabpqvn07/uam-docker/main/uam-swarm/$file_name?_=$(date +%s)"
wget -O ~/entrypoint.sh "https://raw.githubusercontent.com/mahaliabpqvn07/uam-docker/main/uam-swarm/entrypoint.sh?_=$(date +%s)"
PBKEY=53F57E23ACBBA1F843F481C545549ECB9371CC05FD62AA74FAC6CD8D70AA0E4C docker-compose -f $file_name up -d --no-recreate
