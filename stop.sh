#!/bin/bash
# Stop the Clash Parser service

LAUNCH_AGENTS="$HOME/Library/LaunchAgents"
PLIST_FILE="com.clashparser.plist"

echo "Stopping service..."
launchctl unload "$LAUNCH_AGENTS/$PLIST_FILE" 2>/dev/null

echo "Service stopped!"
