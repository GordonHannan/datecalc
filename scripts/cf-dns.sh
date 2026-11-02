#!/usr/bin/env bash
# Point dates.hannan.ws at GitHub Pages via Cloudflare DNS.
# Token read from 1Password at runtime; never printed.
set -euo pipefail
HOST="dates.hannan.ws"
TARGET="gordonhannan.github.io"
API="https://api.cloudflare.com/client/v4"
TOKEN="$(op read 'op://Claude/lxiteioq7qygyq2inrrkg5ejna/credential')"
auth=(-H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json")

ZONE=$(curl -s "${auth[@]}" "$API/zones?name=hannan.ws" | jq -r '.result[0].id')
[ "$ZONE" != "null" ] || { echo "zone hannan.ws not found"; exit 1; }

EXISTING=$(curl -s "${auth[@]}" "$API/zones/$ZONE/dns_records?name=$HOST" | jq -r '.result[0].id // empty')
# proxied=false: GitHub Pages needs direct CNAME to issue its own cert.
BODY=$(jq -n --arg n "$HOST" --arg t "$TARGET" '{type:"CNAME",name:$n,content:$t,ttl:1,proxied:false}')
if [ -n "$EXISTING" ]; then
  curl -s "${auth[@]}" -X PUT "$API/zones/$ZONE/dns_records/$EXISTING" --data "$BODY" | jq '{ok:.success,errors}'
else
  curl -s "${auth[@]}" -X POST "$API/zones/$ZONE/dns_records" --data "$BODY" | jq '{ok:.success,errors}'
fi
echo "DNS set: $HOST -> $TARGET (DNS only)"
