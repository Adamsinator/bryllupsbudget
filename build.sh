#!/bin/sh
# Stempler index.html og version.json med samme build-tid. Kør før commit.
STAMP=$(date "+%Y-%m-%d %H:%M")
sed -i.bak "s|<meta name=\"build\" content=\"[^\"]*\">|<meta name=\"build\" content=\"$STAMP\">|" index.html && rm index.html.bak   # -i.bak virker både på Mac og Linux
printf '{ "build": "%s" }\n' "$STAMP" > version.json
echo "build $STAMP"
