
#!/bin/bash

dtg_version="1.0.0"
duckduck_go_api="https://html.duckduckgo.com/html/"

echo "DuckToGo a tty for duckduckgo.com"
echo "Version: $dtg_version"

echo
read -p "Enter your search query: " search

curl -s -L -A "Mozilla/5.0" \
    -X POST "$duckduck_go_api" \
    --data-urlencode "q=$search" \
    -o results.html

echo "HTTP request finished."
echo "Results saved in results.html"
