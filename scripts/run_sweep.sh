#!/usr/bin/env bash
# Run one intel sweep with `claude -p`, authenticated by Workload Identity
# Federation. Called by .github/workflows/monthly-intel.yml.
#
# Reads: SWEEP_PROMPT, SWEEP_ALLOWED_TOOLS, SWEEP_MAX_TURNS, RUNNER_TEMP, the
# ANTHROPIC_* federation IDs, and the ACTIONS_ID_TOKEN_REQUEST_* pair GitHub
# sets when the job has id-token: write.
#
# The workflow log is public, so Claude's output goes to a file and only a
# summary is printed. The one exception is a run the API rejected before any
# work was done: its message is the API's own error (no credit, bad workspace,
# ...), and without it the failure cannot be diagnosed.
set -euo pipefail

: "${SWEEP_PROMPT:?}" "${SWEEP_ALLOWED_TOOLS:?}" "${SWEEP_MAX_TURNS:?}" "${RUNNER_TEMP:?}"
: "${ACTIONS_ID_TOKEN_REQUEST_TOKEN:?the job needs id-token: write}" "${ACTIONS_ID_TOKEN_REQUEST_URL:?}"
: "${ANTHROPIC_FEDERATION_RULE_ID:?}" "${ANTHROPIC_ORGANIZATION_ID:?}"

umask 077
auth="$(mktemp -d "$RUNNER_TEMP/sweep-auth.XXXXXX")"
out="$RUNNER_TEMP/sweep-result.json"
refresher=""
cleanup() {
  if [ -n "$refresher" ]; then
    pkill -P "$refresher" 2>/dev/null || true   # its sleep would hold the log open
    kill "$refresher" 2>/dev/null || true
  fi
  rm -rf "$auth"
}
trap cleanup EXIT

export ANTHROPIC_IDENTITY_TOKEN_FILE="$auth/identity-token"
export ANTHROPIC_CONFIG_DIR="$auth/config"

# A profile makes the CLI cache the exchanged token. Without it, a second
# process would present the same single-use GitHub token and get a 401.
mkdir -p "$ANTHROPIC_CONFIG_DIR/configs"
echo '{"version":"1.0","authentication":{"type":"oidc_federation"}}' \
  > "$ANTHROPIC_CONFIG_DIR/configs/default.json"

fetch_token() {
  local token
  token="$(curl -fsS --retry 3 --max-time 30 \
    -H "Authorization: Bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" \
    "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=https://api.anthropic.com" | jq -er .value)"
  echo "::add-mask::$token"
  printf '%s' "$token" > "$ANTHROPIC_IDENTITY_TOKEN_FILE.new"
  mv "$ANTHROPIC_IDENTITY_TOKEN_FILE.new" "$ANTHROPIC_IDENTITY_TOKEN_FILE"
}

fetch_token
# GitHub's token lives about 5 minutes; the CLI re-reads the file on refresh.
while sleep 240; do
  fetch_token || echo "::warning::could not refresh the GitHub identity token"
done &
refresher=$!

status=0
env -u ACTIONS_ID_TOKEN_REQUEST_TOKEN -u ACTIONS_ID_TOKEN_REQUEST_URL \
  claude -p --output-format json --max-turns "$SWEEP_MAX_TURNS" \
  --allowedTools "$SWEEP_ALLOWED_TOOLS" \
  <<< "$SWEEP_PROMPT" > "$out" || status=$?

if ! jq -e 'type == "object"' "$out" >/dev/null 2>&1; then
  echo "::error::claude exited with status $status and wrote no result"
  exit 1
fi
jq '{subtype, is_error, num_turns, duration_ms, total_cost_usd}' "$out"
if [ "$status" -ne 0 ] || jq -e '.is_error == true' "$out" >/dev/null; then
  reason="$(jq -r 'if (.total_cost_usd // 0) == 0 then (.result // .subtype) else .subtype end | tostring | gsub("[\r\n]+"; " ")' "$out")"
  echo "::error::sweep failed: $reason"
  exit 1
fi
