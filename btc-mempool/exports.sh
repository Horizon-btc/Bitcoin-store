export APP_MEMPOOL_IP="10.21.21.26"
export APP_MEMPOOL_PORT="3006"
export APP_MEMPOOL_API_IP="10.21.21.27"
export APP_MEMPOOL_DB_IP="10.21.21.28"

hidden_service_file="${EXPORTS_TOR_DATA_DIR}/app-${EXPORTS_APP_ID}/hostname"
export APP_MEMPOOL_HIDDEN_SERVICE="$(cat "${hidden_service_file}" 2>/dev/null || echo "")"

# Check if Lightning Node app is installed and export required variables if so
# The Lightning Node app is optional and not listed in the `required` field of the umbrel-app.yml file, so we need to do this for compatibility with umbrelOS >=1.3 where only exports of required apps are sourced.
installed_apps=$("${UMBREL_ROOT}/scripts/app" ls-installed)

if echo "$installed_apps" | grep --quiet 'lightning'; then
  export APP_MEMPOOL_LIGHTNING_NODE_PORT="9735"
  export APP_MEMPOOL_LIGHTNING_NODE_IP="10.21.21.9"
  export APP_MEMPOOL_LIGHTNING_NODE_REST_PORT="8080"
  export APP_MEMPOOL_LIGHTNING_MACAROON_PATH="/lnd/data/chain/bitcoin/$APP_BITCOIN_NETWORK/readonly.macaroon"
  export APP_MEMPOOL_LIGHTNING_TLS_CERT_PATH="/lnd/tls.cert"
  export APP_MEMPOOL_LIGHTNING_PATH="lightning"
fi

if echo "$installed_apps" | grep --quiet 'kilombino-lightning-xbt'; then
  export APP_MEMPOOL_LIGHTNING_NODE_PORT="9738"
  export APP_MEMPOOL_LIGHTNING_NODE_IP="10.21.21.86"
  export APP_MEMPOOL_LIGHTNING_NODE_REST_PORT="8181"
  export APP_MEMPOOL_LIGHTNING_MACAROON_PATH="/lnd/data/chain/bitcoin/$APP_BITCOIN_NETWORK/readonly.macaroon"
  export APP_MEMPOOL_LIGHTNING_TLS_CERT_PATH="/lnd/tls.cert"
  export APP_MEMPOOL_LIGHTNING_PATH="kilombino-lightning-xbt"
fi