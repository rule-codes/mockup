# mockup

Use this package when a film drawn as pictures of picture needs things on screen that a viewer reads as an interface: a window's chrome, an editor's highlighted code, a checklist and its boxes, a pointer and its press, a progress ring.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/mockup", branch: "main")`
- `.product(name: "Mockup", package: "mockup")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Mockup` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Mockup

- `Mockup` (enum)
- `Mockup.Checkbox` (struct)
- `Mockup.Checkbox.Moment` (struct)
- `Mockup.Checkbox.Style` (struct)
- `Mockup.Checklist` (struct)
- `Mockup.Checklist.Item` (struct)
- `Mockup.Checklist.Layout` (struct)
- `Mockup.Checklist.Moment` (struct)
- `Mockup.Checklist.Row` (struct)
- `Mockup.Checklist.Row.Moment` (struct)
- `Mockup.Checklist.Row.Style` (struct)
- `Mockup.Editor` (struct)
- `Mockup.Editor.Moment` (struct)
- `Mockup.Editor.Moment.Line` (struct)
- `Mockup.Editor.Style` (struct)
- `Mockup.Editor.Style.Band` (struct)
- `Mockup.Editor.Style.Caret` (struct)
- `Mockup.Editor.Style.Gutter` (struct)
- `Mockup.Pointer` (struct)
- `Mockup.Pointer.Drag` (struct)
- `Mockup.Pointer.Drag.Moment` (struct)
- `Mockup.Pointer.Drag.Style` (struct)
- `Mockup.Pointer.Moment` (struct)
- `Mockup.Pointer.Style` (struct)
- `Mockup.Spinner` (struct)
- `Mockup.Spinner.Moment` (struct)
- `Mockup.Spinner.Style` (struct)
- `Mockup.Spinner.Style.Arc` (struct)
- `Mockup.Spinner.Style.Track` (struct)
- `Mockup.Window` (struct)
- `Mockup.Window.Moment` (struct)
- `Mockup.Window.Style` (struct)
- `Mockup.Window.Style.Lights` (struct)
