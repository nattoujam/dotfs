#!/bin/bash
. "$(dirname "$0")/../../scripts/lib.sh"

cd `dirname $0`
cd ../..
path=`pwd`

unlink_if_needs ~/.claude/CLAUDE.md
unlink_if_needs ~/.claude/statusline.py

for rule in "$path"/modules/claude/rules/*.md
do
  [ -e "$rule" ] || continue
  unlink_if_needs ~/.claude/rules/"$(basename "$rule")"
done

for skill in "$path"/modules/claude/skills/*/
do
  [ -e "$skill" ] || continue
  unlink_if_needs ~/.claude/skills/"$(basename "$skill")"
done
