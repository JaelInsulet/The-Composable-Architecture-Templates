# Changelog

## Unreleased

### Changed

- `TCA FEATURE`, `TCA FEATURE + View`, and `TCA Parent + Child` now put each component in a matching subfolder, such as `CounterView/CounterView.swift`. `TCA Test` still creates a single file in the selected directory.

### Fixed

- Xcode 26 ignored every template. `TemplateInfo.plist` used `Xcode.IDEKit.TextSubstitutionFiledTemplateKind` (`Filed` and `IDEKit`). Swift file templates in Xcode 26 use `Xcode.IDEFoundation.TextSubstitutionFileTemplateKind`.
- Generated code kept the macros literally. The files used `___FILEBASENAMEIDENTIFIER___` and `___FILENAMEIDENTIFIER__`, which Xcode does not expand. The macro is `___FILEBASENAMEASIDENTIFIER___`.
- Multi-file templates no longer double the suffix (`CounterFeatureFeature`). Each file’s own type uses `___FILEBASENAMEASIDENTIFIER___`. References to a sibling type use `___VARIABLE_productName:identifier___`.
- `TCA Parent + Child` wrote the parent reducer into both files, so the child type did not exist. The child file is now its own reducer, and the parent composes it with `Scope`.
- `TCA Test` did not compile and never built the store. `TestStore` was not generic, `store` was a `let`, the method was `setup()` instead of `setUp()`, and the reducer closure was missing.
- `uninstall.sh` used the shebang `#!bin/bash`, so the script could not run.
- `install.sh` stopped when `~/Library/Developer/Xcode/Templates/File Templates/TCA` was already a real folder. It now replaces that folder with a symlink to this repo, so the copy Xcode loads and the copy you push stay the same files.

### Added

- Generated Swift files credit Jael Ruvalcaba as the template author below Xcode’s standard header.
- `productName` on every template. Typing `Counter` creates `CounterFeature` (and `CounterView`, `CounterStore`, or `CounterChildFeature` when that template includes them).
- `SupportsSwiftPackage`, `AllowedTypes`, and an empty `Platforms` list so the templates show up for Swift sources, including Swift packages, on every platform.
- `BuildableType` `Test` on `TCA Test`, so that template is offered for test targets.
