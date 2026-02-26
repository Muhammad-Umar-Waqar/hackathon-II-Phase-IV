#!/bin/sh
# Wrapper script to ensure Next.js runs on port 3000
export PORT=3000
export HOSTNAME=0.0.0.0
exec node server.js
