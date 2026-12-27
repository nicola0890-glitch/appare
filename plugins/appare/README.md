# Appare plugin, with the program inside

Runs the iOS or iPadOS app of the project you work on, without a Mac: the agent opens it, uses it
and looks at it with the tools of this plugin. Nothing else has to be installed.

- On Windows, in the Claude desktop app, the running app shows in the browser pane.
- In a cloud session the agent makes a page of it: an artifact in which the app runs by itself, with the
  engine in `server/page/`, to use with mouse and keyboard beside the conversation. `server/appare.gz` is
  the program of these sessions; `server/start` unpacks it and starts it.
- `server/fonts` has free fonts for the scripts of the world, and for emoji, compressed.

`appare setup claude` adds the same server from an installed program: use one or the other.
Appare is based on SwiftPeek by Michalogene (https://github.com/Michalogene/swiftpeek), and is an independent project: it is
not affiliated with SwiftPeek's authors, with Apple or with Anthropic.

Appare is free to use, also for paid work, and the apps you make are yours. It is not to be sold or copied elsewhere: share the link
https://github.com/nicola0890-glitch/appare instead. The terms are in `LICENSE.md`; the work of others is listed in `THIRD_PARTY_NOTICES.md`, with its
licenses in `licenses/`.
