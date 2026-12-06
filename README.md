# krm-demo/scoop-native

A [Scoop](https://scoop.sh) bucket with native command-line tools of [krm-demo](https://github.com/krm-demo) for
Windows: single `.exe` files made by [GraalVM native-image](https://www.graalvm.org/latest/reference-manual/native-image/),
no Java needed.

```powershell
scoop bucket add krm-demo-native https://github.com/krm-demo/scoop-native
```

| Tool | Install | What it is |
| --- | --- | --- |
| [th-tool](th-tool/README.md) | `scoop install krm-demo-native/th-tool` | renders Thymeleaf templates (Markdown, HTML, any text) with JSON and properties as variables |

Windows x64 only.

## Other channels

- macOS and Linux: [krm-demo/homebrew-native](https://github.com/krm-demo/homebrew-native) (`brew install`)
- Ubuntu, RHEL 9, Amazon Linux 2023: [krm-demo/linux-native](https://github.com/krm-demo/linux-native) (`apt`, `dnf`)

## How the manifests get here

Nobody edits `bucket/` by hand. When a tool is released, its repository sends a `repository_dispatch` event, and
[`.github/workflows`](.github/workflows) writes the manifest from the checksums of the release, installs it with
Scoop on Windows, and commits the manifest only if that works.
