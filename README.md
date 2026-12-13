# TaskMinder

![TaskMinder](docs/taskminder.jpg)

Tasks, reminders and timers for your Mac, in a small window, the menu bar and a glass widget on your desktop.

Native macOS app. Free, with no account and no tracking. Your data stays on your Mac.

Website: https://taskminder.cdav.io

## Features

- **Tasks.** Type, press Return, check off when done.
- **Reminders.** Pick a date and time. Snooze by 10 minutes.
- **Timers.** Drag a slider to any length from 1 minute to 3 hours. Run several at once. Pause, restart or add time.
- **Full-screen notifications.** When a timer ends or a reminder is due, one clear message covers the screen until you answer: Restart, Snooze or Done. Choose the sound, or turn either off.
- **iPhone and Apple Watch, no extra app.** Optional. With Sync with Reminders on, the reminders and timers you start are added to Apple Reminders, so your iPhone, iPad and Apple Watch alert you too.
- **Focus mode.** One task, one timer: name it, watch the ring, answer the alert.
- **Desktop widget.** A glass bar that floats above your windows. Start and control timers without opening the app. Drag it anywhere.
- **Menu bar.** The nearest timer is always visible. Click for a quick panel.

## Install

Terminal (best). Paste this line and press Return. It downloads TaskMinder, puts it in Applications and opens it.

```bash
curl -fsSL https://raw.githubusercontent.com/CDAVIO/TaskMinder/main/install.sh | bash
```

Direct download

1. Download `TaskMinder.dmg` from the latest release and open it.
2. Drag TaskMinder onto Applications, then open it from there.
3. macOS asks you to confirm the first launch because the app is not notarized. Open System Settings, go to Privacy & Security and click Open Anyway. This is needed once.

Allow notifications when asked, so reminders and finished timers can alert you.

Requires macOS 14 or later. One download works on Apple silicon and Intel Macs.

## Settings

Open TaskMinder, click the gear and choose Notifications.

- **Full-screen notification** shows or hides the full-screen message.
- **Play a sound** and **Sound** set the alert sound.
- **Sync with Reminders** adds each new reminder and each timer you start to Apple Reminders. macOS asks once for access. If Apple Reminders has no list yet, TaskMinder creates one named TaskMinder.
- **Send test** sends a reminder due in one minute, to check that it reaches your iPhone and Apple Watch.

## Shortcuts

| Shortcut | Action |
| --- | --- |
| Control + Option + T | Show or hide TaskMinder |
| Control + Option + W | Show or hide the widget |
| Command + , | Open Settings |

## Updates

TaskMinder checks this repository once a day for a newer release and shows a green dot on the gear button when one exists. To update, run the install line again or download the new disk image. Your data is kept.

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/CDAVIO/TaskMinder/main/uninstall.sh | bash
```

Your tasks, reminders and timers are kept. Add `-s -- --delete-data` at the end of the line to delete them too.

By hand: turn off Open at login in Settings, quit TaskMinder and move it to the Trash. Your data is in `~/Library/Application Support/TaskMinder`.

## Privacy

Everything is stored in one file on your Mac: `~/Library/Application Support/TaskMinder/data.json`. The only network request is the update check, which sends nothing about you and can be turned off.

## Security

Report security problems privately, as described in `SECURITY.md`.

## Support

hello@cdav.io

## License

Free for personal, non-commercial use. Not for sale or resale. The source code is not published. See `LICENSE`.

Copyright © 2026 CDAV.IO. All rights reserved.
