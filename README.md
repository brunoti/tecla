<p align="center">
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="docs/demo.png">
    <img src="docs/demo.webp" width="960" alt="Pasting into a virtual machine is blocked. Control Command V opens Tecla's glass panel, Enter turns it into a pill with a progress bar, and the copied text appears in the machine's Notepad letter by letter, while a creature made of blood presses glass keys.">
  </picture>
</p>

Some corporate virtual machines block pasting. Tecla presses the keys for you instead: a password you copied, a sentence
you dictated. It was made for Microsoft's Windows App and types into other Mac apps too.

It is a small program in the menu bar, written in [Blood](https://github.com/anomalyco/blood), for macOS 15 or later on
Apple silicon. The interface is in Brazilian Portuguese.

## Use

1. Click where the text should go.
2. Press <kbd>⌃</kbd> <kbd>⌘</kbd> <kbd>V</kbd>.
3. Press <kbd>↩</kbd> to type what you copied, or paste or type something else first.

To dictate, press <kbd>⌃</kbd> <kbd>⌘</kbd> <kbd>D</kbd> instead, speak, and press it again.

| Key | In the panel | While typing |
|---|---|---|
| <kbd>⌃</kbd> <kbd>⌘</kbd> <kbd>V</kbd> | closes it | stops |
| <kbd>⌃</kbd> <kbd>⌘</kbd> <kbd>D</kbd> | starts or ends a dictation | stops |
| <kbd>↩</kbd> | types the text | |
| <kbd>⇧</kbd> <kbd>↩</kbd> | breaks the line | |
| <kbd>esc</kbd> | closes it | |

## Dictation

Tecla works with [FluidVoice](https://github.com/altic-dev/FluidVoice), which turns speech into text on the Mac.
<kbd>⌃</kbd> <kbd>⌘</kbd> <kbd>D</kbd> presses FluidVoice's own shortcut for you, so FluidVoice needs a shortcut with a key, not a
modifier alone. What you said is typed as soon as it arrives, without <kbd>↩</kbd>, so a mistake in it is typed too.
Leave FluidVoice's text insertion on Reliable Paste: that is how Tecla knows a dictation from any other paste.

## Made for passwords

- **It never shows what you copied.** The panel only says how long it is.
- **It stops when another app comes to the front,** so the rest of a password doesn't end up in a chat.
- **It types all or nothing.** If one character can't be typed, it says which one and types none.
- **It keeps nothing.** The text is never logged, saved or sent.

## Install

There is no download yet. [Build it](#build), then:

```sh
cp -R build/Tecla.app /Applications/ && open /Applications/Tecla.app
```

The first time, the panel asks for the Accessibility permission. macOS lets no app press keys without it.

## In the Windows App

- **Letters, digits and symbols** are pressed as real keys, so the VM needs the same keyboard layout as the Mac.
- **Accents, `€` and the like** have no key of their own. For them Tecla switches the Windows App to Unicode mode
  (Connections > Keyboard Mode), types, and switches it back.
- **Caps Lock** on the Mac would turn every letter around, so Tecla waits for you to turn it off. It can't see the Caps
  Lock of the VM.

## Build

Needs Blood 0.0.22 and Apple's command line tools.

```sh
blood check && blood lint && blood test
tools/bundle.sh          # build/Tecla.app
tools/bundle.sh --icon   # after a change to bundle/Tecla.icon, needs Xcode
tools/demo.sh            # after a change to docs/demo.html
```

[DESIGN.md](DESIGN.md) says how it works and why the obvious way types `aaaa`. `probe` types from a command line, for
tests on a Mac nobody is using.

## Thanks

To [ArbenP/TypeClipboard](https://github.com/ArbenP/TypeClipboard) for the idea, and to
[birror](https://github.com/maria-rcks/birror) for showing how to build a menu bar app in Blood. Both are MIT, and so is
[Tecla](LICENSE).
