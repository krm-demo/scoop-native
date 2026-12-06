# th-tool from Scoop

```powershell
scoop bucket add krm-demo-native https://github.com/krm-demo/scoop-native
scoop install krm-demo-native/th-tool
th-tool eval '1 + 2'
th-tool --version
```

Since th-tool 21.36, `th-tool --version` names the jars on Maven Central (`io.github.krm-demo:th-tool:<version>`) that
the binary was built from, and the workflow run that built it.

- Update: `scoop update; scoop update th-tool`
- Remove: `scoop uninstall th-tool; scoop bucket rm krm-demo-native`

The manifest, [`bucket/th-tool.json`](../bucket/th-tool.json), downloads `th-tool-<version>-windows-x64.zip` from the
[GitHub release of krm-demo/th-tool-native](https://github.com/krm-demo/th-tool-native/releases) and checks its SHA-256.
The workflow [`th-tool.yml`](../.github/workflows/th-tool.yml) writes it for every release.

How the binaries are made: [krm-demo/th-tool-native](https://github.com/krm-demo/th-tool-native). Documentation of th-tool:
[krm-demo/core-utils/th-tool](https://github.com/krm-demo/core-utils/tree/main/th-tool).
