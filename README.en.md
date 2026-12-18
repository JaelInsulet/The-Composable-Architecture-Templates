# TCA · Xcode Templates

[Español](README.md) · **English**

Press **⌘N** to create a feature, a SwiftUI view, or unit tests. To build the generated code, add [Composable Architecture](https://github.com/pointfreeco/swift-composable-architecture) to your project.

## Install

1. Quit Xcode with **⌘Q**. Clone the repository from Bitbucket or download and unzip it.
2. Open Terminal in the repository root (the folder containing `File Templates`) and run:

```bash
dest="$HOME/Library/Developer/Xcode/Templates/File Templates/TCA"
mkdir -p "$(dirname "$dest")" &&
  mkdir "$dest" &&
  cp -R "File Templates/TCA/"*.xctemplate "$dest/"
```

3. Open your project in Xcode, press **⌘N**, and search for **TCA**.

> **Seeing `File exists`?** Installation stopped without overwriting anything. In Finder, press **⇧⌘G** and open `~/Library/Developer/Xcode/Templates/File Templates/`. Move the existing `TCA` folder or symbolic link somewhere safe as a backup, then repeat step 2.

## Choose a template

Enter `Counter` in **Feature Name**, without the `Feature` suffix. Each component gets its own matching folder, for example `CounterFeature/CounterFeature.swift`.

- **TCA FEATURE** → `CounterFeature/`
- **TCA FEATURE + View** → `CounterFeature/`, `CounterView/`, and `CounterStore/`
- **TCA Parent + Child** → `CounterFeature/` (parent) and `CounterChildFeature/` (child)
- **TCA Test** → `CounterFeatureTests.swift` without a subfolder. Select your test target and enter your app’s module name in **App Module Name**.

## Update or uninstall

Quit Xcode and move only the four templates from this repository out of the `TCA` folder. To update, copy the new versions into that folder and reopen Xcode.

Use local copies. Xcode may skip the symbolic link created by `install.sh`, and both `install.sh` and `uninstall.sh` can delete the entire `TCA` folder.

Created by **Jael Ruvalcaba** · [Changelog](CHANGELOG.md)
