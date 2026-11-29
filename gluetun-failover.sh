#!/bin/sh
# Ordered VPN location failover for gluetun.
#
# Runs gluetun connected to the primary location. If the tunnel is not healthy
# within VPN_FAILOVER_TIMEOUT seconds (or gluetun exits), gluetun is restarted
# against the next fallback location, in order, wrapping back to the primary
# after the last one. This runs inside the gluetun container, so containers
# using network_mode: service:gluetun don't need to be recreated.
#
# WARNING: the kill switch has not been verified while gluetun restarts during
# a switch. Traffic could leak outside the VPN. Failover is off by default.
#
# Environment:
#   VPN_PRIMARY_LOCATION    first location to try (default: value of $VPN_LOCATION_VAR)
#   VPN_FALLBACK_LOCATIONS  comma-separated fallbacks, tried in order (empty = no failover)
#   VPN_FAILOVER_TIMEOUT    seconds unhealthy before switching (default: 120)
#   VPN_LOCATION_VAR        gluetun variable to set (default: SERVER_REGIONS)

VAR="${VPN_LOCATION_VAR:-SERVER_REGIONS}"
eval "PRIMARY=\"\${VPN_PRIMARY_LOCATION:-\$$VAR}\""
FALLBACKS="${VPN_FALLBACK_LOCATIONS:-}"
TIMEOUT="${VPN_FAILOVER_TIMEOUT:-120}"
INTERVAL="${VPN_FAILOVER_CHECK_INTERVAL:-10}"
GLUETUN="${GLUETUN_ENTRYPOINT:-/gluetun-entrypoint}"

log() { echo "$(date '+%Y-%m-%dT%H:%M:%S') [failover] $*"; }

# No fallbacks configured: behave exactly like the stock image.
if [ -z "$FALLBACKS" ]; then
    exec "$GLUETUN" "$@"
fi

child=0
shutdown() {
    log "Stopping"
    [ "$child" -gt 0 ] && kill -TERM "$child" 2>/dev/null && wait "$child"
    exit 0
}
trap shutdown TERM INT

# Build the ordered candidate list: primary first, then fallbacks.
all="$PRIMARY,$FALLBACKS"
oldifs=$IFS
IFS=','
set -- $all
IFS=$oldifs
count=$#

attempt=0
while :; do
    idx=$((attempt % count + 1))
    eval "loc=\${$idx}"
    # Trim surrounding whitespace.
    loc=$(echo "$loc" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
    attempt=$((attempt + 1))
    [ -z "$loc" ] && continue

    if [ "$idx" -eq 1 ]; then
        log "Connecting to primary location: $loc"
    else
        log "Falling back to location $((idx - 1))/$((count - 1)): $loc"
    fi

    export "$VAR=$loc"
    "$GLUETUN" &
    child=$!

    unhealthy=0
    connected=0
    while kill -0 "$child" 2>/dev/null; do
        sleep "$INTERVAL" &
        wait $!
        if "$GLUETUN" healthcheck >/dev/null 2>&1; then
            [ "$connected" -eq 0 ] && log "VPN healthy via $loc"
            connected=1
            unhealthy=0
        else
            [ "$connected" -eq 1 ] && [ "$unhealthy" -eq 0 ] && log "VPN unhealthy via $loc"
            connected=0
            unhealthy=$((unhealthy + INTERVAL))
            if [ "$unhealthy" -ge "$TIMEOUT" ]; then
                log "No healthy VPN connection via $loc for ${TIMEOUT}s, switching location"
                kill -TERM "$child" 2>/dev/null
                wait "$child"
                break
            fi
        fi
    done

    if [ "$unhealthy" -lt "$TIMEOUT" ]; then
        log "gluetun exited while using $loc, trying next location"
    fi
    child=0
    sleep 5
done
