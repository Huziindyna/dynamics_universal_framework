#!/bin/bash
# Start Appium Inspector for debugging and element inspection
# This script helps identify correct element locators for the mobile app

echo ""
echo "======================================"
echo "Appium Inspector Setup"
echo "======================================"
echo ""
echo "Prerequisites:"
echo "  1. Appium Server must be running"
echo "  2. Android emulator should be started"
echo "  3. App APK should be installed"
echo ""
echo "Usage:"
echo "  1. This script will open Appium Inspector"
echo "  2. Click 'Start Session'"
echo "  3. Load the config from: appium-inspector-config.json"
echo "  4. Use the inspect tool to find element locators"
echo "  5. Update resources/variables.robot with correct locators"
echo ""
echo "Starting Appium Inspector..."
echo ""

appium-inspector

echo ""
echo "Inspector closed. Update your locators in resources/variables.robot"
echo ""