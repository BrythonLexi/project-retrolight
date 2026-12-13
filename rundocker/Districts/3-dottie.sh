#!/bin/sh
set -eu

cd /app

BASE_CHANNEL=404000000
MAX_CHANNELS=999999
STATE_SERVER=4002
MESSAGE_DIRECTOR_IP="127.0.0.1:7199"
EVENT_LOGGER_IP="127.0.0.1:7197"
DISTRICT_NAME="Dottie Dale"
IS_SAFE=0
IS_ESAFE=0

python3 -m toontown.ai.AIStart --base-channel "${BASE_CHANNEL}" \
               --max-channels "${MAX_CHANNELS}" --stateserver "${STATE_SERVER}" \
               --messagedirector-ip "${MESSAGE_DIRECTOR_IP}" \
               --eventlogger-ip "${EVENT_LOGGER_IP}" --district-name "${DISTRICT_NAME}" \
			   --safe $IS_SAFE --esafe $IS_ESAFE

