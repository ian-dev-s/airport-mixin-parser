#!/bin/bash
# Restart the Clash Parser service

LAUNCH_AGENTS="$HOME/Library/LaunchAgents"
PLIST_FILE="com.clashparser.plist"

echo "Stopping service..."
launchctl unload "$LAUNCH_AGENTS/$PLIST_FILE" 2>/dev/null

echo "Starting service..."
launchctl load "$LAUNCH_AGENTS/$PLIST_FILE"

echo "Service restarted!"
echo "Check status with: launchctl list | grep clashparser"
