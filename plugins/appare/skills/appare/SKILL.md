---
name: appare
description: Run an iOS or iPadOS app live beside the conversation, without a Mac, with the Appare MCP tools (open_project, app_page, screenshot, get_ui_tree, tap, get_diagnostics, check_types). In a cloud session, "open the app" means an artifact in which the person uses it (app_page), not a picture. Use in any project with a SwiftUI app, as soon as work on it starts - writing, changing, fixing or reviewing Swift or SwiftUI, opening or trying the app, asking what a screen looks like, whether a flow works or whether code compiles - and when an Android, Windows or web app is ported to iOS. Not for projects without an iOS app.
---

# Checking SwiftUI work with Appare

Appare interprets SwiftUI and shows it on a simulated iPhone or iPad, without a Mac. It is an
approximation of iOS: trust it for structure, state, navigation and layout, not for pixel-exact
fonts or for code outside SwiftUI. A screen that renders may still fail to build: `check_types`
asks Swift's own compiler.

## Start the app, beside the conversation
When the project holds an iOS app, do this at the start of the work, without waiting to be asked:
1. `open_project {}` starts the app of the working directory (its `@main`), on the device it is made
   for. Pass `path` for another folder or a GitHub address, `app` when the answer lists several.
2. When the answer has `live` and there is a browser pane beside the conversation (a tool such as
   `preview_start` that takes a `url`), open that address in it once, whole, with what follows `#`;
   show the pane if it is hidden. Never write the address in a file, a commit or a message to others.
3. Leave it open. The page follows by itself: saved files, other screens, other devices, a restart.
   The person sees what you tap and type, and can use the app too: read the tree again before you
   act if some time has passed.
4. No browser pane: the app is in a window of its own, or only in your screenshots. Carry on.

## In a cloud session: the app in a page
There the person cannot see what you open: no live page, no window, and a `127.0.0.1` address is of no use to
them. "Open the app", "show me", "try it" mean: give them the app itself, in a page that runs it. A screenshot in
the conversation is not an answer to that.
1. `open_project {}` starts the app for you and writes its page: the answer holds `page.file`, one HTML file.
2. Publish that file as it is, at once, with the tool for artifacts (`Artifact` in Claude Code; if it is not among your
   tools yet, search for it). It opens beside the conversation; the person taps, scrolls and types in it.
   The file is megabytes long and compressed: the engine, the same in every page, and the files of the project,
   which you can read in the project. Do not rewrite or shorten it. If the tool takes files only from some
   folder, copy it there under the same name, outside what `git` follows.
   It holds the project's source: leave it private, and say so if they want to share it.
3. Tell them that the app is open beside the conversation and that they can use it with mouse and keyboard.
4. After each change that shows, `app_page {}` and publish the same file again, which updates the same artifact.
   Do it after every such change, not once at the end: the page reloads by itself and the app goes on where the
   person was, with the new code. Before that, check the change yourself (the loop below): same screen, `screenshot`,
   `get_diagnostics`. If the change is on another screen, say how to get there.
5. The page is the person's copy: you do not see what they do in it, and they do not see your taps. To look
   yourself, use `screenshot` and the other tools as always. When they report something, repeat their steps.
6. `left_out` in the answer lists files that are not in the page (keys, very large ones).
No tool for artifacts: `screenshot {file: true}` and send them the file it returns (a tool such as
`SendUserFile`), with a line on what to look at.

In a project without an iOS app, leave Appare alone.

## Turning an Android, Windows or web app into an iOS one
1. Read the original first: its screens, navigation, texts, colors, data. Agree on the scope.
2. Make the iOS project in a folder of its own (`ios/`, or a `Name.swiftpm`), with an `@main` app and one
   real screen in SwiftUI, then `open_project {path}` at once: the person sees it grow from there.
3. Port one screen at a time. Compare each with the original (its preview or a picture, when there is one)
   in structure, texts and states; use iOS controls and navigation, not copies of the other platform's.
4. Walk each flow with the tools, then `check_types`, before the next screen.
5. Say what has no counterpart yet (services, permissions, native libraries) instead of hiding it.

## The loop
1. `open_preview {path}` with the absolute path of a file that has a `#Preview`. Read `stale`,
   `diagnostics` and `warnings` in the answer. If the file has no preview, pass
   `view: "ContentView"` rather than adding one the user did not ask for.
2. `screenshot {appearance: "both"}` and look at both images.
3. `get_ui_tree` for exact labels, values, frames and refs (`e12`). Prefer it to reading text
   from a picture.
4. Act: `tap`, `type_text`, `press_key`, `scroll`, `drag`, `navigate_back`. Every action waits
   until the screen is settled and returns a diff; add `screenshot: true` only when you need to
   see the result. Never sleep between calls.
5. `get_diagnostics {severity: "warning"}`. In a large project, filter by `category` or `code`.
6. After editing a file, look again: with `live` the app is already reloaded; otherwise call
   `open_preview` (or `open_project`) again. Values of `@State` are kept when their
   declaration did not change. Call `reset_state` to start from a fresh launch.

## Does it build?
Call `check_types {path}` after a round of edits and before saying that code is done: a file checks
its whole module, a directory everything under it.
- `certainty: "error"`: the code does not build. Fix all of them, then check again.
- `certainty: "unverified"`: Appare does not know that API (another framework, a package, something
  recent). Compare the spelling with what you know, and leave right code alone. Never rewrite, stub or
  remove code only to make an unverified entry disappear.
- No errors means that the types are right. It is not a build: signing, linking, resources and the Swift 6
  concurrency checks are Xcode's. Say "it type checks", not "it builds".
- `compiler.missing`: the optional compiler is not on this machine. Say that types were not checked.

## Choosing a target
- Best: `{"id": "saveButton"}` (an `accessibilityIdentifier`) or `{"text": "Save"}`.
- A ref from the last `get_ui_tree` is precise, but `target.stale-ref` means the view is gone:
  read the tree again.
- `target.ambiguous` lists `candidates`: pick one, do not retry the same target.
- Use `{"point": {"x": 120, "y": 300}}` (points, not pixels) only for canvases and gestures.

## Before saying a screen is done
- Light and dark, and one large text size: `set_environment {dynamic_type: "accessibility3"}`.
- The small phone: `set_environment {device: "iphone-se-3"}`. Put the device and text size back
  afterwards: the person sees the same window.
- `get_diagnostics {category: "hig"}`: touch targets under 44 pt, low contrast, truncated text,
  content under the Dynamic Island.
- The languages of the app (`.xcstrings`, `.strings`): `set_environment {locale: "de_DE"}` for long words,
  `{locale: "ar"}` for right to left. A text that stays as it was is not translated, or is a `String` variable, which
  iOS does not translate either. Put the locale back afterwards.
- Walk the flow you changed (open, type, submit, go back), not only its first screen.

## Reading the result
- A gray labelled box is a placeholder: the diagnostic names the API Appare does not draw
  (`MapKit`, `UIKit`…). The code may be perfectly right. Do not rewrite it to please the
  preview; say that this part could not be checked.
- `symbol.approximated`, `view.approximated` and `font.substituted` describe the preview, not a
  defect of the code.
- `stale: true` means the last save does not parse and the image shows the previous version: fix
  the syntax errors first.
- `runtime.fault` is a real trap (index out of range, force-unwrapped `nil`…) at the given line.
- `capabilities` lists the supported views, modifiers, devices and locales.

## Several screens
`open_preview {path, new_session: true}` opens a second window and returns its `session`; pass it
to the other tools (they default to the session opened last). `list_sessions` shows what is
open. Use `close_session` on the sessions you opened, and leave the person's windows alone.

## If the tools are missing or fail
- No Appare tools: ask the user to run `appare setup claude` (or `cursor`, `codex`) and
  restart the agent. `appare doctor` explains most problems.
- `app.version-mismatch`: an older window app is running; `appare quit`, then retry.
- Without MCP, `appare check <file or folder>` type checks, and `appare render <file.swift> -o out.png --dark --hig` writes a screenshot and
  prints the diagnostics.
