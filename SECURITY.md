# Security Policy

## Supported versions

Security fixes are made for the latest released version of TaskMinder only. Please update to the latest release before reporting a problem.

| Version | Supported |
| --- | --- |
| Latest release | Yes |
| Older releases | No |

## Reporting a vulnerability

Please do not report security problems in public issues, discussions or pull requests.

Report them privately through GitHub:

1. Open the Security tab of this repository.
2. Choose Report a vulnerability.
3. Describe the problem and submit the report.

Only the maintainers can see a report sent this way.

Please include:

- the TaskMinder version (Settings, About page) and your macOS version;
- what you did, what you expected and what happened instead;
- the steps needed to reproduce the problem;
- the impact you believe it has;
- any proof of concept, screenshots or logs that help.

## What to expect

- Reports are reviewed as soon as possible. TaskMinder is maintained by a small team, so a first reply can take several days.
- If the problem is confirmed, a fix is prepared and published as a new release.
- You will be told when the fix is released. With your agreement, you are credited in the release notes.
- Please give the maintainers reasonable time to release a fix before making details public.

## Scope

In scope:

- the TaskMinder application published in the releases of this repository;
- the TaskMinder website.

Out of scope:

- problems that require an attacker who already controls your Mac or your user account;
- problems in macOS itself or in other software;
- copies of TaskMinder that were modified or obtained from anywhere other than this repository.

## How TaskMinder handles your data

- TaskMinder has no account, no analytics and no advertising.
- Tasks, reminders and timers are stored only on your Mac, in `~/Library/Application Support/TaskMinder/data.json`.
- Sync with Reminders is off until you turn it on. When it is on, new reminders are also saved to Apple Reminders on your Mac, and TaskMinder does not read the reminders you created elsewhere.
- The only network request is the update check, which asks GitHub for the latest release number of this repository. No personal data is sent. It can be turned off in Settings, on the Updates page.
- TaskMinder does not download or install updates by itself. It only opens the release page in your browser.
- The global shortcuts use the standard macOS hot key service. TaskMinder does not ask for Accessibility, Screen Recording or Input Monitoring permission and does not read your keystrokes.

## Verifying your copy

Download TaskMinder only from the Releases section of this repository. Releases are signed for local use and are not notarized by Apple, so macOS asks you to confirm the first launch, as described in the README.

Copyright © 2026 CDAV.IO. All rights reserved.
