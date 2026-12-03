# macOS Clipboard Monitor

A lightweight macOS utility written in Swift that automatically captures screenshots and video recordings copied to your clipboard and saves them to a designated folder.

Runs silently in the background and automatically starts when you log into your Mac.

## Features

- **Automatic Screenshot Capture** — Saves PNG images copied to the clipboard.
- **Video Detection** — Detects copied video files.
- **Screen Recording Detection** — Recognizes macOS screenshots and screen recordings by filename.
- **Automatic Startup** — Launches automatically when you log into macOS.
- **Background Operation** — Runs without requiring an open Terminal window.
- **Crash Recovery** — Automatically restarts if the monitoring process exits.
- **Duplicate Protection** — Generates unique filenames to prevent overwriting existing files.
- **Native Implementation** — Built with Swift and macOS native APIs. No external dependencies.

## Requirements

- macOS
- Swift / Xcode Command Line Tools (required for installation and compilation)

## Installation

1. Visit the repository's [Releases](../../releases) page.
2. Download the latest `installation.sh`.
3. Download the latest `uninstall.sh` if you want to keep it available for later.
4. Place `installation.sh` in the same directory as `clipboard-monitor.swift`.
5. Open Terminal in that directory.
6. Run:

```bash
chmod +x installation.sh
./installation.sh
```

The installer automatically:

- Creates the required directories.
- Compiles the Swift source code.
- Creates and configures a macOS LaunchAgent.
- Registers the LaunchAgent.
- Starts the clipboard monitor.

No manual configuration is required.

## Storage Location

By default, captured files are saved to:

```text
~/Pictures/Screenshots/
```

The directory is automatically created during installation if it doesn't exist.

## Supported Formats

| Category | Formats |
|---|---|
| Images | PNG |
| Videos | MOV, MP4, M4V, AVI, MKV |
| Screenshots | Files with screenshot-related filenames |
| Screen Recordings | Files with screen recording-related filenames |

## Background Operation

The application uses a macOS LaunchAgent to manage its background process.

| Behavior | Description |
|---|---|
| Startup | Automatically starts at user login |
| Restart | Restarts if the process exits |
| Terminal | Does not require an open Terminal window |
| Logging | Maintains standard output and error logs |

### Log Files

```text
~/Library/Logs/clipboard-monitor.log
~/Library/Logs/clipboard-monitor-error.log
```

## Uninstallation

To remove the application:

1. Download `uninstall.sh` from the latest GitHub Release.
2. Open Terminal in the directory containing the script.
3. Run:

```bash
chmod +x uninstall.sh
./uninstall.sh
```

The uninstaller removes the LaunchAgent and compiled executable.

Previously captured screenshots and recordings are preserved.

## How It Works

The monitor uses macOS's native `NSPasteboard` API to detect clipboard changes.

When a change is detected, it checks for:

1. Copied file URLs.
2. Screenshot and screen recording filenames.
3. PNG image data.

Matching content is saved to the configured destination.

## Limitations

- The monitor must be running to capture clipboard changes.
- Previously copied clipboard content cannot be recovered.
- Video detection relies on copied file URLs.
- Image detection currently focuses on PNG clipboard data.
- Clipboard formats vary between applications, so not every copied image or video is guaranteed to be detected.
- The LaunchAgent starts after user login, not at the macOS login screen.

## License

This project is open-source. Feel free to use, modify, and contribute.
