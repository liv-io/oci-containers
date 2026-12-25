#!/usr/bin/env bash

set -o errexit
set -o pipefail

SHELL="/bin/bash"
PATH="/sbin:/bin:/usr/sbin:/usr/bin:/usr/local/sbin:/usr/local/bin"

export CLIENT_SUPPRESS_ONBOARDING="${CLIENT_SUPPRESS_ONBOARDING:-true}"
export DATABASE_URL="${DATABASE_URL:-sqlite://var/local/vaultwarden/db/db.sqlite3}"
export DATA_FOLDER="${DATA_FOLDER:-/var/local/vaultwarden/data}"
export DISABLE_ADMIN_TOKEN="${DISABLE_ADMIN_TOKEN:-false}"
export DISABLE_ICON_DOWNLOAD="${DISABLE_ICON_DOWNLOAD:-true}"
export DOMAIN="${DOMAIN:-}"
export EMAIL_CHANGE_ALLOWED="${EMAIL_CHANGE_ALLOWED:-false}"
export EMERGENCY_ACCESS_ALLOWED="${EMERGENCY_ACCESS_ALLOWED:-false}"
export ICON_CACHE_NEGTTL="${ICON_CACHE_NEGTTL:-0}"
export ICON_CACHE_TTL="${ICON_CACHE_TTL:-0}"
export INVITATIONS_ALLOWED="${INVITATIONS_ALLOWED:-false}"
export INVITATION_EXPIRATION_HOURS="${INVITATION_EXPIRATION_HOURS:-1}"
export LOGIN_RATELIMIT_MAX_BURST="${LOGIN_RATELIMIT_MAX_BURST:-5}"
export LOGIN_RATELIMIT_SECONDS="${LOGIN_RATELIMIT_SECONDS:-600}"
export PASSWORD_HINTS_ALLOWED="${PASSWORD_HINTS_ALLOWED:-false}"
export PASSWORD_ITERATIONS="${PASSWORD_ITERATIONS:-900000}"
export ROCKET_ADDRESS="${ROCKET_ADDRESS:-0.0.0.0}"
export ROCKET_PORT="${ROCKET_PORT:-8000}"
export SHOW_PASSWORD_HINT="${SHOW_PASSWORD_HINT:-false}"
export SIGNUPS_ALLOWED="${SIGNUPS_ALLOWED:-false}"
export SIGNUPS_DOMAINS_WHITELIST="${SIGNUPS_DOMAINS_WHITELIST:-}"
export TMP_FOLDER="${TMP_FOLDER:-/var/local/vaultwarden/tmp}"
export UNAUTHENTICATED_RATELIMIT_MAX_BURST="${UNAUTHENTICATED_RATELIMIT_MAX_BURST:-5}"
export UNAUTHENTICATED_RATELIMIT_SECONDS="${UNAUTHENTICATED_RATELIMIT_SECONDS:-600}"
export WEB_VAULT_ENABLED="${WEB_VAULT_ENABLED:-true}"
export WEB_VAULT_FOLDER="${WEB_VAULT_FOLDER:-/usr/local/share/vaultwarden/web-vault}"

assemble_command() {
    cmd=(exec)
    cmd+=(/usr/local/bin/vaultwarden)
}

# Establish run order
main() {
    assemble_command
    "${cmd[@]}"
}

main
