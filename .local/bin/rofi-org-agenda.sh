#!/usr/bin/env bash

#if [ -n "$1" ]
#then
#  url=`cat ~/Work/Org/Links.org | grep "$1" | cut -d \[ -f 3 | cut -d \] -f 1`
#  xdg-open "$url"
#  exit 0
#fi

~/.local/bin/org --files ~/Nextcloud/Org agenda day --json | jq -r '.data.items.[] | .title'
