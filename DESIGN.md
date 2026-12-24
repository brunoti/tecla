# tecla

Types text into windows where pasting is blocked, such as a corporate VM in Microsoft's Windows App on macOS.
Written in Blood 0.0.22. Interface text is Brazilian Portuguese. Code, comments and commits are English.
Based on the idea of [ArbenP/TypeClipboard](https://github.com/ArbenP/TypeClipboard) (MIT). No code from it.

## The flow

1. ⌃⌘V anywhere opens a panel over the current app and makes tecla the active app. FluidVoice pastes
   dictation into the active app, so a panel that only floats would not get it.
2. The field is empty. Enter with an empty field types what is on the clipboard. The panel says how many
   characters that is and never shows them, because it may be a password. Text dictated, pasted or typed into
   the field is typed instead of the clipboard.
3. Enter turns the panel into a pill that takes neither keyboard nor mouse, gives the previous app its focus back, waits
   until it is in front, and types.
4. Typing stops when another app comes to the front, or on ⌃⌘V again. It waits for held modifier keys and refuses to
   start with Caps Lock on.

## Dictation

FluidVoice (read at 1.6.16, installed 1.6.15) offers no way in, so Tecla uses what it does anyway:

- It signs what it pastes: `org.nspasteboard.source` is `com.FluidApp.app` while the paste runs. A signed paste that is
  newer than the panel is typed without Enter. An older one is not, or typing one letter would send that letter off.
- ⌃⌘D presses the shortcut found in FluidVoice's preferences, once Tecla is in front and no modifier is held.
- It looks for its text 0.15 s after the paste and complains if it is gone. So the text stays for 0.35 s.
- Catching a dictation that began in the VM is left out: its ⌘V follows at once, so Tecla would have to hold every key.

## The window

`NSGlassEffectView` is looked up by name, because macOS 15 doesn't have it and gets the old blur. The glass draws its own
shadow, so the window is 40 points larger on each side. Once a window has been told to ignore the mouse and then not to,
macOS no longer lets clicks through its clear parts, so a click there closes the panel by hand.

## Why the obvious way fails

ArbenP posts every character on key code 0 with the character attached. A remote desktop client in its default
Scancode mode reads the key code, and key code 0 is the A key, so the VM gets `aaaa` (its issue #5). So:

- Each character goes out on the key that writes it on the active Mac layout.
- Shift is pressed as a key of its own, not only set as a flag.
- Option is never used to write a character. Windows reads it as Alt, so Option+C would open a menu, not write ç.
- A text with a character no key writes, such as ã, needs the Windows App in Unicode mode, where the characters attached
  to the events arrive. Tecla puts it there through its menu, types, and puts it back. In Scancode mode `aB3@ ação €`
  arrived as `ab32 aaao` from events without a real Shift, in Unicode mode complete (measured, Windows App 11.4.0
  against xrdp). Windows Alt codes were tried first: in a real VM they acted as shortcuts.
- If one character can't be typed, nothing is typed.

## Who owns what

| File | Holds | State |
|---|---|---|
| `keys/keys.blood` | The types. Fixed contract. | none |
| `keys/plan.blood` | `keys.plan(text, layout) -> Vec<Event>`. Pure. | none |
| `app/keyboard.blood` | `Keyboard`, everything macOS offers for layouts and key events | none |
| `app/remote.blood` | The Windows App's keyboard mode, through its menu | none |
| `app/shortcut.blood` | ⌃⌘V and ⌃⌘D, through Carbon | none |
| `app/dictation.blood` | `Voice`, everything about FluidVoice | none |
| `app/glass.blood` | What the window is made of | none |
| `app/pill.blood` | What the panel becomes while typing | none of its own |
| `app/typer.blood` | Plays a plan, one event per timer tick | none of its own |
| `app/state.blood` | The one `State` of the running app | parts, previous app, phase, plan, dictation, pill, whether to put the mode back |
| `app/panel.blood`, `menu.blood`, `main.blood`, `sys.blood` | The app | none of their own |
| `probe/main.blood` | A command line for tests: the same `keyboard` and `plan`, no window | none |

Never logged, saved or sent: the text.
