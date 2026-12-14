#!/bin/bash
sudo systemctl stop systemd-resolved
sudo systemctl disable systemd-resolved
sudo rm /etc/resolv.conf
echo -e "nameserver 8.8.8.8\nnameserver 8.8.4.4" | sudo tee /etc/resolv.conf
echo "D0B31EBAB3F6C1FFB92E06BFB620D1EB" > api_key_track_uam.txt
echo "7542968763:AAHbgLT6_KEUvtMm1OY0_CW0o_zF3QSHoNo" > bot_token_track_uam.txt
echo "1058406039" > bot_chat_id_track_uam.txt
crontab -l | grep -v 'ex_track_uam_tmux.sh' | crontab -
crontab -l | grep -v 'ex_track_uam_swarm.sh' | crontab -
sudo rm -f ~/ex_track_uam_swarm.sh && wget -O ~/ex_track_uam_swarm.sh "https://raw.githubusercontent.com/mahaliabpqvn07/temp-2/main/ex_track_uam_swarm.sh?_= $(date +%s)" && sudo chmod +x ~/ex_track_uam_swarm.sh && (crontab -l 2>/dev/null | grep -v 'ex_track_uam_swarm.sh'; echo "*/15 * * * * $(pwd)/ex_track_uam_swarm.sh") | crontab - && crontab -l
sudo rm pre-install-uam.sh
wget -O ~/pre-install-uam.sh "https://raw.githubusercontent.com/mahaliabpqvn07/temp-2/main/pre-install-uam.sh?_= $(date +%s)" && sudo chmod +x pre-install-uam.sh && ./pre-install-uam.sh

sudo tmux has-session -t Utopia 2>/dev/null && sudo tmux kill-session -t Utopia
docker rm -f $(docker ps -aq --filter ancestor=debian:bookworm-slim)
file_name=1-docker-compose.yml && sudo rm -rf entrypoint.sh && sudo rm -rf $file_name
wget -O ~/$file_name "https://raw.githubusercontent.com/mahaliabpqvn07/uam-docker/main/uam-swarm/$file_name?_= $(date +%s)"
wget -O ~/entrypoint.sh "https://raw.githubusercontent.com/mahaliabpqvn07/uam-docker/main/uam-swarm/entrypoint.sh?_= $(date +%s)"
PBKEY=53F57E23ACBBA1F843F481C545549ECB9371CC05FD62AA74FAC6CD8D70AA0E4C docker-compose -f $file_name up -d --no-recreate

docker run -it -d --name traffmonetizer --restart always --memory=100mb traffmonetizer/cli_v2 start accept --token Qz4499Cl83L8LEFYhwlfVdiV4XTlPULkmWG/XX+Tx38=
docker run --name repocket -e RP_EMAIL=kojinyoji@gmail.com -e RP_API_KEY=c5224291-4fdd-4c86-8ee5-3b4ff35d78c1 -d --restart=always --memory=100mb repocket/repocket:latest
docker run -d --name idlepay --restart always --memory=100mb --hostname $(cat /dev/urandom | LC_ALL=C tr -dc 'a-f0-9' | dd bs=1 count=32 2>/dev/null && echo) -e IDLEPAY_KEY=ipk_4ffff0b5f9b7b62fc11bb770e3cd520a51c226d6ba89433b18f63c4068e38021 -v idlepay:/etc/idlepay ghcr.io/idlepay/idlepay
docker run -d --name netyield --restart=always --memory=70mb -e NETYIELD_API_KEY=ny_live_BRALP2BPHcg37tVRgdSFDQ7KyFifQkP61jzd6_yIRYY -v netyield-data:/var/lib/netyield --read-only --tmpfs /tmp:size=16m,mode=1777 --cap-drop ALL --security-opt no-new-privileges:true --log-opt max-size=10m --log-opt max-file=3 netyield/peer-client:latest
docker run -it -d --name bitping --restart always  --memory=70mb -e BITPING_EMAIL='kojinyoji@gmail.com' -e BITPING_PASSWORD='anhtuan123' --mount type=volume,source="bitpingd-volume",target=/root/.bitpingd bitping/bitpingd:latest

urnetwork_data_folder="urnetwork-data"
sudo rm -rf $PWD/$urnetwork_data_folder/data/.urnetwork
mkdir -p $PWD/$urnetwork_data_folder/data/.urnetwork
sudo chmod -R 777 $PWD/$urnetwork_data_folder/data/.urnetwork
echo 'eyJhbGciOiJSUzUxMiIsInR5cCI6IkpXVCJ9.eyJjcmVhdGVfdGltZSI6IjIwMjUtMDctMjdUMDc6MjY6MTcuMDI2ODA2NjkyWiIsIm5ldHdvcmtfaWQiOiIwMTk3MzVhMC00Zjc4LTUyN2MtODE0Yi1iNTc5ZDkyM2M4Y2IiLCJuZXR3b3JrX25hbWUiOiJ5b2ppbmd1eWVuIiwidXNlcl9pZCI6IjAxOTczNWEwLTRmNzgtNTI3Yy04MTRiLWI1NzkwZjU4YjYwZiJ9.7SyStopN8YbI12FQq9et2MfRX-ooTejHYaVNfCpKECfdXaJQBpmnDjrv_oGUAQya2I9qSW3J4QeyaEAE1KZ3joxWIsbvm5zMI4ajyO3DPoTSw0vxUI0j4mKsPJ2IdO-5Nux_XVS9FHpDglcfc0iZOLTIYadCG8F7Mbdl8VR2BHZQ0ceJkqBq0mHduyeSeg5Mp_Apedxi45AVWbXRuSaFginAb7oa2caI0G1xzOzNvoCAnt9Boc4CbQyylkFyrL66032oniKv01bm11312X3BPJCn4Vk6Uw61sg0U8Y1dNc_hdJaj97fwPrarOWPb2j6ZlZCQu64oQIlnyU2jbrxt69loruofFdtcECp2YcMvWUZ5xqEFnkUR2zmEVecbMTDIu3jhFTTof0xyqgdGv1Ek77fK7u2aqxhZSaTTF0G8HSxPW0A-9qxq4Q-gGKfLd33kdSmkpT_LyKgYOdBBxXKiYRChwlarQ1GH39eWuz7p11MpKdOUdJ77vZ95Xss5GONNAYF_mcHHzOD-QovJCF4Fn4qHDX-e3XnJnGZSMfAt_f1fMtxDv2m22Tb_Sk6CU6PZqkltktcHTmLlofpM2k0-ijV0aFuuz97tpTRsp8ctrCos8GaNk-qhra-HX6HRmjpmfscTouZLnlCLegAZuY9Pr0WThLkX7QfnuHey1g4MLyc' > $PWD/$urnetwork_data_folder/data/.urnetwork/jwt
docker run -d --name urnetwork --restart=always --memory=200mb -v "$PWD/$urnetwork_data_folder/data/.urnetwork:/root/.urnetwork" bringyour/community-provider:latest provide
