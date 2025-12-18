# 👁️ Rest your eyes ( Generated with Gemini 1.5 Flash)

A lightweight macOS menu bar application designed to protect your eyes by following the **20-20-20 rule**. It reminds you to take a break every 20 minutes to look at something 20 feet away for 20 seconds.

## ✨ Features
- **Live Countdown:** See exactly how much time you have until your next break.
- **Auto-Start:** Automatically launches every time you start your Mac.
- **Smart Notifications:** Uses macOS system dialogs.

## 🚀 Installation
1. Save the 'setup_eye_rest.sh' file.
2. Run: chmod +x setup_eye_rest.sh && ./setup_eye_rest.sh

## 🗑️ Uninstallation
To remove:
launchctl unload ~/Library/LaunchAgents/com.gozdinlendir.plist
rm ~/Library/LaunchAgents/com.gozdinlendir.plist
rm -rf ~/.scripts/eye_rest_app.py ~/.scripts/eye_rest_env
"""