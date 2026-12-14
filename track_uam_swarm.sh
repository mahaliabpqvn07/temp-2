#!/bin/bash
sudo chmod 666 /var/run/docker.sock
if docker ps --format '{{.Image}}' | grep -Fxq "tuanna9414/uam_u:latest"; then
    sudo systemctl stop systemd-resolved
    sudo systemctl disable systemd-resolved
    sudo rm /etc/resolv.conf
    echo -e "nameserver 8.8.8.8\nnameserver 8.8.4.4" | sudo tee /etc/resolv.conf
    PBKEY=53F57E23ACBBA1F843F481C545549ECB9371CC05FD62AA74FAC6CD8D70AA0E4C
    echo $PBKEY > PBKEY.txt
    echo "$PBKEY" | sudo tee /root/PBKEY.txt > /dev/null
    echo "D0B31EBAB3F6C1FFB92E06BFB620D1EB" > api_key_track_uam.txt
    echo "7542968763:AAHbgLT6_KEUvtMm1OY0_CW0o_zF3QSHoNo" > bot_token_track_uam.txt
    echo "1058406039" > bot_chat_id_track_uam.txt
    crontab -l | grep -v 'ex_track_uam_tmux.sh' | crontab -
    crontab -l | grep -v 'ex_track_uam_swarm.sh' | crontab -
    docker rm -f $(docker ps -aq --filter ancestor=tuanna9414/uam_u:latest)
    
    sudo rm -f ~/ex_track_uam_tmux.sh && wget -O ~/ex_track_uam_tmux.sh "https://raw.githubusercontent.com/mahaliabpqvn07/temp-2/main/ex_track_uam_tmux.sh?_= $(date +%s)" && sudo chmod +x ~/ex_track_uam_tmux.sh && (crontab -l 2>/dev/null | grep -v 'ex_track_uam_tmux.sh'; echo "*/15 * * * * $(pwd)/ex_track_uam_tmux.sh") | crontab - && crontab -l

    sudo iptables -F
    sudo iptables -A INPUT -p all -j ACCEPT
    sudo iptables -A FORWARD -p all -j ACCEPT
    sudo iptables -A OUTPUT -p all -j ACCEPT
    sudo iptables -A InstanceServices -p all -j ACCEPT

    # Start a new or attach to the existing tmux session
    sudo tmux has-session -t Utopia 2>/dev/null && sudo tmux kill-session -t Utopia
    sudo rm -f /root/miner.log
    # Start a new or attach to the existing tmux session
    sudo tmux new -A -s Utopia -d
    # Send commands to the tmux session
    sudo tmux send-keys -t Utopia "PBKEY=$PBKEY && cd /root && wget -O/root/uam.deb https://github.com/mahaliabpqvn07/temp-2/raw/main/uam-latest_amd64.deb && sudo dpkg -i uam.deb && /opt/uam/uam --pk \$PBKEY" Enter
fi
