#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Markdownlink from Clipboard
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 🤖

# Documentation:
# @raycast.author christoph_leygraf
# @raycast.authorURL https://raycast.com/christoph_leygraf

# echo -n "["; curl $(pbpaste) -so - |  ggrep -iPo '(?<=<title>)(.*)(?=</title>)' | tr -d '\n'; echo "]($(pbpaste))"
echo -n "["
curl "$(pbpaste)" -so - | \
    ruby -rnokogiri -e \
     'puts Nokogiri::HTML(readlines.join).xpath("//title").map { |e| e.content }' | tr -d '\n' 
echo "]($(pbpaste))"