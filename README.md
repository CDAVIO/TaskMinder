# TaskMinder

![TaskMinder](docs/taskminder.jpg)

Tasks, reminders and timers for your Mac, in a small window, the menu bar and a glass widget on your desktop.

Native macOS app. Free, with no account and no tracking. Your data stays on your Mac.

## Features

- **Tasks.** Type, press Return, check off when done.
- **Reminders.** Pick a date and time. Snooze by 10 minutes.
- **Timers.** Drag a slider to any length from 1 minute to 3 hours. Run several at once. Pause, restart or add time.
- **Full-screen notifications.** When a timer ends or a reminder is due, one clear message covers the screen. Choose the sound, or turn either off.
- **Apple Reminders sync.** Optional. New reminders are also added to Apple Reminders, so they reach your iPhone, iPad and Apple Watch.
- **Desktop widget.** A glass bar that floats above your windows. Start and control timers without opening the app. Drag it anywhere.
- **Menu bar.** The nearest timer is always visible. Click for a quick panel.

## Install

Download

1. Download `TaskMinder.zip` from the latest release and unzip it.
2. Drag `TaskMinder.app` into Applications and open it.
3. macOS blocks the first launch because the app is not notarized. Open System Settings, go to Privacy & Security and click Open Anyway. This is needed once.

Terminal

```bash
curl -L https://github.com/CDAVIO/TaskMinder/releases/latest/download/TaskMinder.zip -o /tmp/TaskMinder.zip && ditto -x -k /tmp/TaskMinder.zip /Applications && open /Applications/TaskMinder.app
```

Allow notifications when asked, so reminders and finished timers can alert you.

Requires macOS 14 or later on Apple silicon.

## Settings

Open TaskMinder, click the gear and choose Notifications.

- **Full-screen notification** shows or hides the full-screen message.
- **Play a sound** and **Sound** set the alert sound.
- **Sync with Reminders** adds each new reminder to Apple Reminders. macOS asks once for access.

## Shortcuts

| Shortcut | Action |
| --- | --- |
| Control + Option + T | Show or hide TaskMinder |
| Control + Option + W | Show or hide the widget |
| Command + , | Open Settings |

## Updates

TaskMinder checks this repository once a day for a newer release and shows a green dot on the gear button when one exists. To update, download the new zip and replace the app. Your data is kept.

## Uninstall

Turn off Open at login in Settings, quit TaskMinder and move it to the Trash. To remove your data as well, delete `~/Library/Application Support/TaskMinder`.

## Privacy

Everything is stored in one file on your Mac: `~/Library/Application Support/TaskMinder/data.json`. The only network request is the update check, which sends nothing about you and can be turned off.

## Security

Report security problems privately, as described in `SECURITY.md`.

## Support

hello@cdav.io

## License

Free for personal, non-commercial use. Not for sale or resale. The source code is not published. See `LICENSE`.

Copyright © 2026 CDAV.IO. All rights reserved.
