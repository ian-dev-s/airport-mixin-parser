#!/bin/bash
# Reinstall the Clash Parser service

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLIST_FILE="com.clashparser.plist"
LAUNCH_AGENTS="$HOME/Library/LaunchAgents"

echo "=== Reinstalling Clash Parser Service ==="
echo ""

# Stop and unload existing service
echo "1. Stopping existing service..."
launchctl unload "$LAUNCH_AGENTS/$PLIST_FILE" 2>/dev/null || echo "   (Service not currently loaded)"

# Copy plist file
echo "2. Installing service configuration..."
cp "$SCRIPT_DIR/$PLIST_FILE" "$LAUNCH_AGENTS/"

# Load and start service
echo "3. Starting service..."
launchctl load "$LAUNCH_AGENTS/$PLIST_FILE"

# Wait a moment for service to start
sleep 2

# Check status
echo ""
echo "=== Service Status ==="
if launchctl list | grep -q "com.clashparser"; then
    echo "Service is running"
    launchctl list | grep clashparser
else
    echo "Service failed to start"
    echo "Check logs at: $SCRIPT_DIR/parser.error.log"
fi

IP=$(ipconfig getifaddr en0 2>/dev/null || echo "localhost")
echo ""
echo "Endpoints:"
echo "  Main:   http://$IP:8000/api?source=devsttwf&parser=devsttwf"
echo "  Router: http://$IP:8000/api?source=devsttwf-router&parser=devsttwf-router"
