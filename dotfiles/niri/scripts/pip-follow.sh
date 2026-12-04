#!/usr/bin/env bash
pip_id() {
  niri msg -j windows | jq -r '.[] | select(.title != null and (.title | test("^picture-in-picture$"; "i"))) | .id' | head -n1
}

niri msg -j event-stream | while read -r line; do
  ws=$(jq -r 'select(.WorkspaceActivated != null and .WorkspaceActivated.focused == true) | .WorkspaceActivated.id' <<<"$line")
  [ -n "$ws" ] || continue
  id=$(pip_id)
  [ -n "$id" ] || continue
  idx=$(niri msg -j workspaces | jq -r --argjson ws "$ws" '.[] | select(.id == $ws) | .idx')
  [ -n "$idx" ] || continue
  niri msg action move-window-to-workspace --window-id "$id" --focus false "$idx" >/dev/null 2>&1
done
