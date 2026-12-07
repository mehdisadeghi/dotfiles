#!/usr/bin/env bash
set -eo pipefail

# This i3status wrapper allows to add custom information in any position of the statusline
# It was developed for i3bar (JSON format)

# The idea is to define "holder" modules in i3status config and then replace them

# In order to make this example work you need to add
# order += "tztime holder__hey_man"
# and 
# tztime holder__hey_man {
#        format = "holder__hey_man"
# }
# in i3staus config 

# Don't forget that i3status config should contain:
# general {
#   output_format = i3bar
# }
#
# and i3 config should contain:
# bar {
#   status_command exec /path/to/this/script.sh
# }

# Make sure jq is installed
# That's it

# You can easily add multiple custom modules using additional "holders"

function update_holder {

  local instance="$1"
  local replacement="$2"
  echo "$json_array" | jq --argjson arg_j "$replacement" "(.[] | (select(.instance==\"$instance\"))) |= \$arg_j" 
}

function remove_holder {

  local instance="$1"
  echo "$json_array" | jq "del(.[] | (select(.instance==\"$instance\")))"
}

function irdate {
  local json="{ \"full_text\": \"$(jdate '+%h %d %b %Y')\", \"color\": \"#00FF00\" }"
  json_array=$(update_holder holder__jdate "$json")
}

function vpn {
  local json="{ \"full_text\": \"mullvad: $(mullvad status | head -n1)\", \"color\": \"#FF78D1\" }"
  ! command -v mullvad >/dev/null 2>&1 && json="{}"
  json_array=$(update_holder holder__vpn "$json")
}

function temp {
  # use sensors -J instead
  local cpu_temp=$(sensors | grep 'CPU Temperature' | awk '{print $3}')
  local json="{ \"full_text\": \"$cpu_temp\", \"color\": \"#FF7800\" }"
  json_array=$(update_holder holder__temp "$json")
}

function layout {
  local json="{ \"full_text\": \"$(swaymsg -t get_inputs | jq '.[0].xkb_active_layout_name' | tr -d '"')\", \"color\": \"#FF78D1\" }"
  json_array=$(update_holder holder__layout "$json")
}

COMM=i3status
[ -n "$1" ] && COMM="i3status -c $1"
$COMM > >(read line; echo "$line"; read line ; echo "$line" ; read line ; echo "$line" ; while true
do
  read line
  # Keep quoting: unquoted expansion would word-split and glob the JSON
  json_array="$(printf '%s\n' "$line" | sed -e 's/^,//')"
  irdate
  vpn
  #temp
  layout
  echo ",$json_array" 
done) & PID=$!
trap "kill -TERM $PID" 0 1 2 15
wait $PID
