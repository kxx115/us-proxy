#!/bin/sh
sed "s/__PORT__/${PORT:-8080}/" /app/config.template.json > /app/config.json
exec sing-box run -c /app/config.json
