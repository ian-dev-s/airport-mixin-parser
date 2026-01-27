#!/bin/bash
# Restart the Clash Parser service

echo "Stopping service..."
launchctl unload ~/Library/LaunchAgents/com.clashparser.plist

echo "Starting service..."
launchctl load ~/Library/LaunchAgents/com.clashparser.plist

echo "Service restarted!"
echo "Check status with: launchctl list | grep clashparser"
