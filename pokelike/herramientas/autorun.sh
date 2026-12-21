#!/bin/bash
# juega la partida actual hasta el final con autoplay.js
cd "$(dirname "$0")"
timeout ${RUNSEC:-4000} node autoplay.js 2>/dev/null | grep --line-buffered -v "agent-proxy\|^- \|If a host\|Use the Read" | cut -c1-600
