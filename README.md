# Appare

**See your iPhone and iPad app run on Windows, beside your conversation with Claude Code. No Mac needed.**

Appare is a plugin for Claude Code. It runs SwiftUI apps on a simulated iPhone or iPad: you use the app with mouse and
keyboard, and Claude opens it, looks at it, taps through it and checks its own work. *Appare* means "it appears" in Italian,
and "well done!" in Japanese.

![The example app on an iPhone, in dark and light, and on an iPad](docs/small-orbits.png)

- **Live beside the chat.** On Windows the app runs in the browser pane of the Claude desktop app. In a cloud session it is an
  artifact in which the app runs by itself.
- **Edit and see.** A saved change reloads the app and keeps you on the screen you were on.
- **Tools for the agent.** Screenshots, the tree of the interface, taps, drags, typing, navigation and diagnostics.
- **Six iPhones and four iPads**, portrait and landscape, light and dark, every text size, with zoom.
- **Many languages**: 67 locales, right to left, fonts for the scripts of the world and for emoji.

## Install

### In the Claude app and in cloud sessions
1. On claude.ai open *Customize → Plugins*, then *Add → Add marketplace*.
2. Enter `nicola0890-glitch/appare` and install **Appare**.
3. Start a new session: a session that was already open does not see it.

### In the terminal
Inside Claude Code:
```text
/plugin marketplace add nicola0890-glitch/appare
/plugin install appare@appare
```

## Try it
Open [`examples/SmallOrbits.swiftpm`](examples/SmallOrbits.swiftpm) in Claude Code and write:
```text
open the app
```
Then ask for a change, for example *"add a fifth planet called Stretch"*, and watch it appear. In your own project Claude opens the
app by itself when it works on it.

## What to expect
Appare is an approximation of iOS, not Apple's simulator: it draws SwiftUI on its own. Use it to build and to try an app. To
publish on the App Store you still need Xcode, on a Mac or in the cloud. Expect these:
- **Grey placeholders** for maps, UIKit views, web content, media players and the views of remote packages.
- **Animations** mostly show only their final state.
- **No network**: a request fails, as on a phone that is offline.
- **Fonts and icons** are open equivalents, so widths and shapes differ a little from an iPhone.
- **The Windows program is not code-signed yet**: Windows or an antivirus may warn about it.

If a screen looks wrong, open an issue with a small piece of code that shows it.

## What is in this repository
`plugins/appare` is the plugin, ready to use, with its programs for Windows and for cloud sessions (Linux). The source code of
the programs is not in this repository.

## Credits
Appare is based on [SwiftPeek](https://github.com/Michalogene/swiftpeek) by Michalogene and its contributors, under the MIT and
Apache 2.0 licenses, which still apply to it. The interpreter, the layout, the renderer and the first MCP server are their work:
thank you.

Appare adds the app of a whole project beside the chat, the plugin with everything inside, cloud sessions, iPads, zoom, apps in
their own languages, and much faster redrawing.

It also contains free fonts (Inter, Noto), icons (Phosphor, Lucide), Unicode data and many Rust libraries. They are all in
[THIRD_PARTY_NOTICES.md](plugins/appare/THIRD_PARTY_NOTICES.md), with the [licenses of their authors](plugins/appare/licenses).

## License
Appare is free to use, also for paid work, and the apps you make with it are yours. It is not to be sold, or distributed
elsewhere: to pass it on, share the link to this page. The terms are in the [Appare License](LICENSE.md).

The example app in `examples` may be copied and changed by anybody.

Appare is an independent project. It is not affiliated with or endorsed by SwiftPeek's authors, Apple Inc. or Anthropic. Swift,
SwiftUI, iPhone, iPad and Xcode are trademarks of Apple Inc., and Claude is one of Anthropic, used here only to describe
compatibility. Appare ships no Apple fonts, symbols or device images.
