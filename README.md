# Tecla

Types text into windows where pasting is blocked, such as a corporate VM in Microsoft's Windows App. A menu bar app
for macOS 15 or later on Apple silicon, written in [Blood](https://github.com/anomalyco/blood). The interface is in
Brazilian Portuguese.

## Use

1. Click where the text should go.
2. Press ⌃⌥V. A small panel opens.
3. Press Enter to type what is on the clipboard. The panel shows how long it is, never what it says. Or dictate, paste
   or type into the field first, and Enter types that.

Shift+Enter breaks the line and Escape closes. ⌃⌥V while it types stops it, and so does another app coming to the
front. If one character can't be typed, nothing is.

macOS asks for the Accessibility permission the first time.

## In the Windows App

- Letters, digits and symbols are pressed as keys of the Mac's active layout. The VM needs the same layout.
- `ã`, `ç` and other characters that aren't on the layout are sent as Windows Alt codes, such as Alt+0227. An emoji
  can't be sent.
- Tecla doesn't start while the Mac's Caps Lock is on, because the VM would turn every letter around. It can't see the
  Caps Lock of the VM.
- If the VM gets wrong characters, try the other mode in Connections > Keyboard Mode.

## Build

Needs Blood 0.0.22 and Apple's command line tools.

```sh
blood check && blood lint && blood test
tools/bundle.sh          # build/Tecla.app
tools/bundle.sh --icon   # after a change to bundle/Tecla.icon, needs Xcode
```

`probe` types from a command line, for tests on a Mac nobody is using. [DESIGN.md](DESIGN.md) says how it works.

The idea comes from [ArbenP/TypeClipboard](https://github.com/ArbenP/TypeClipboard), and the way to build a menu bar app
in Blood from [birror](https://github.com/maria-rcks/birror). Both are MIT, and so is this.
