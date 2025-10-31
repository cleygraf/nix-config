#!/bin/sh
# Update 2024-03-19 to reflect JFrog situation
echo "#"; pbpaste | sed 's/"\([^"]*\),\([^"]*\)"/"\1\2"/g' | sed -e 's/, /\n/g' | sed -e 's/^/- [ ] /' | grep -v '@jfrog.com'; echo ""; echo "#JFrog"; pbpaste  | sed 's/"\([^"]*\),\([^"]*\)"/"\1\2"/g' | sed -e 's/, /\n/g' | sed -e 's/^/- [ ] /' | grep '@jfrog.com'; echo "- [x] Christoph Leygraf"