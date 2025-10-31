#!/bin/sh
# Update 2024-03-19 to reflect JFrog situation
echo "#"; xclip -selection clipboard -o | sed 's/"\([^"]*\),\([^"]*\)"/"\1\2"/g' | sed -e 's/, /\n/g' | sed -e 's/^/- [ ] /' | grep -v '@jfrog.com'; echo ""; echo "#JFrog"; xclip -selection clipboard -o  | sed 's/"\([^"]*\),\([^"]*\)"/"\1\2"/g' | sed -e 's/, /\n/g' | sed -e 's/^/- [ ] /' | grep '@jfrog.com'; echo "- [x] Christoph Leygraf"