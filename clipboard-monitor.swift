import AppKit
import Foundation

let pasteboard = NSPasteboard.general

let saveDirectory = URL(
    fileURLWithPath: NSHomeDirectory()
).appendingPathComponent("Pictures/Screenshots")

try? FileManager.default.createDirectory(
    at: saveDirectory,
    withIntermediateDirectories: true
)

let videoExtensions = [
    "mov", "mp4", "m4v", "avi", "mkv"
]

let screenshotPrefixes = [
    "screenshot",
    "screen shot"
]

let recordingPrefixes = [
    "screen recording"
]

func uniqueURL(_ name: String) -> URL {
    var url = saveDirectory.appendingPathComponent(name)

    if !FileManager.default.fileExists(atPath: url.path) {
        return url
    }

    let ext = url.pathExtension
    let base = url.deletingPathExtension().lastPathComponent

    var index = 1

    repeat {
        let filename = "\(base)-\(index).\(ext)"
        url = saveDirectory.appendingPathComponent(filename)
        index += 1
    } while FileManager.default.fileExists(atPath: url.path)

    return url
}

func processClipboard() {
    // Check copied files (Finder)
    if let urls = pasteboard.readObjects(
        forClasses: [NSURL.self],
        options: [.urlReadingFileURLsOnly: true]
    ) as? [URL] {

        for source in urls {
            let filename = source.lastPathComponent
            let lower = filename.lowercased()
            let ext = source.pathExtension.lowercased()

            let isVideo = videoExtensions.contains(ext)

            let isScreenshot = screenshotPrefixes.contains {
                lower.hasPrefix($0)
            }

            let isRecording = recordingPrefixes.contains {
                lower.hasPrefix($0)
            }

            guard isVideo || isScreenshot || isRecording else {
                continue
            }

            let destination = uniqueURL(filename)

            do {
                try FileManager.default.copyItem(
                    at: source,
                    to: destination
                )

                print("Saved: \(destination.path)")
            } catch {
                print("Error: \(error)")
            }
        }
    }

    // Check copied screenshot/image data
    if let pngData = pasteboard.data(forType: .png) {
        let destination = uniqueURL(
            "Screenshot-\(Int(Date().timeIntervalSince1970)).png"
        )

        do {
            try pngData.write(to: destination)
            print("Screenshot saved: \(destination.path)")
        } catch {
            print("Error: \(error)")
        }
    }
}

print("Clipboard monitor started.")
print("Saving captures to: \(saveDirectory.path)")

var lastChangeCount = pasteboard.changeCount

while true {
    if pasteboard.changeCount != lastChangeCount {
        lastChangeCount = pasteboard.changeCount
        processClipboard()
    }

    Thread.sleep(forTimeInterval: 0.5)
}
