#!/bin/bash

chmod +x html.sh

nohup ./html.sh >/tmp/htmlserver.log 2>&1 &

echo "Server is running on http://localhost:8080"
echo "Logs: /tmp/htmlserver.log"
