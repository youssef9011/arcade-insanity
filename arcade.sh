#!/bin/bash
# ARCADE INSANITY - macOS / Linux Launcher
echo "============================================"
echo "   ARCADE INSANITY - 20 ARCADE GAMES"
echo "============================================"
echo ""

# Check for node
if command -v node &> /dev/null; then
    echo "[INFO] Starting arcade server..."
    node server.js &
    SERVER_PID=$!
    sleep 2
    
    echo "[INFO] Opening browser..."
    if [[ "$OSTYPE" == "darwin"* ]]; then
        open http://localhost:3000
    else
        xdg-open http://localhost:3000 2>/dev/null || sensible-browser http://localhost:3000 2>/dev/null || echo "Open http://localhost:3000 in your browser"
    fi
    
    echo ""
    echo "Server running at http://localhost:3000"
    echo "Press Ctrl+C to stop the server."
    echo ""
    wait $SERVER_PID
else
    echo "[INFO] Node.js not found. Opening index.html directly..."
    if [[ "$OSTYPE" == "darwin"* ]]; then
        open index.html
    else
        xdg-open index.html 2>/dev/null || sensible-browser index.html 2>/dev/null || echo "Open index.html in your browser"
    fi
fi
