#!/bin/bash

API="https://popsdaily-be-production.up.railway.app/api/feeds"

# Fetch all feeds, then patch each one's source based on its name prefix
feeds_json=$(curl -s "$API")

echo "$feeds_json" | jq -c '.[]' | while read -r feed; do
  id=$(echo "$feed" | jq -r '.ID // .id')
  name=$(echo "$feed" | jq -r '.name')

  source=""
  case "$name" in
    "BBC "*)         source="BBC News" ;;
    "Daily Sun "*)    source="Daily Sun" ;;
    "Vanguard "*)     source="Vanguard" ;;
    "Punch "*)        source="Punch" ;;
    "Daily Post "*)   source="Daily Post" ;;
    "The Guardian "*) source="The Guardian" ;;
    *) echo "No match for: $name (id $id)"; continue ;;
  esac

  echo "Patching id=$id name=\"$name\" -> source=\"$source\""
  curl -s -X PATCH "$API/$id" \
    -H "Content-Type: application/json" \
    -d "{\"source\":\"$source\"}" > /dev/null
done

echo "Backfill complete."