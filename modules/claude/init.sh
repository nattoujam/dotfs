#!/bin/bash
. "$(dirname "$0")/repo.sh"

if [ ! -d "$claude_plugins_repo" ]
then
  git clone https://github.com/nattoujam/nattoujam-claude-plugins.git "$claude_plugins_repo"
fi

"$claude_plugins_repo"/install.sh
