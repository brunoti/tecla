# tecla

Types text into windows where pasting is blocked, such as a corporate VM in Microsoft's Windows App on macOS.
Written in Blood 0.0.22. Interface text is Brazilian Portuguese. Code, comments and commits are English.
Based on the idea of [ArbenP/TypeClipboard](https://github.com/ArbenP/TypeClipboard) (MIT). No code from it.

## The flow

1. ⌃⌥V anywhere opens a small panel over the current app and makes tecla the active app. FluidVoice pastes
   dictation into the active app, so a panel that only floats would not get it.
2. The field is empty. Enter with an empty field types what is on the clipboard. The panel says how many
   characters that is and never shows them, because it may be a password. Text dictated, pasted or typed into
   the field is typed instead of the clipboard.
3. Enter hides the panel, gives the previous app its focus back, waits until it is in front, and types.
4. Typing stops when another app comes to the front, or on ⌃⌥V again. It waits for held modifier keys and refuses to
   start with Caps Lock on.

## Why the obvious way fails

ArbenP posts every character on key code 0 with the character attached. A remote desktop client in its default
Scancode mode reads the key code, and key code 0 is the A key, so the VM gets `aaaa` (its issue #5). So:

- Each character goes out on the key that writes it on the active Mac layout.
- Shift is pressed as a key of its own, not only set as a flag.
- Option is never used to write a character. Windows reads it as Alt, so Option+C would open a menu, not write ç.
  Characters the layout doesn't hold go out as Windows Alt codes to a remote client, and attached to the event
  to a Mac app.
- If one character can't be typed, nothing is typed.

## Who owns what

| File | Holds | State |
|---|---|---|
| `keys/keys.blood` | The types. Fixed contract. | none |
| `keys/plan.blood` | `keys.plan(text, layout, reach) -> Vec<Event>`. Pure. | none |
| `app/keyboard.blood` | `Keyboard`, everything macOS offers for layouts and key events | none |
| `app/typer.blood` | Plays a plan, one event per timer tick | none of its own |
| `app/state.blood` | The one `State` of the running app | parts, previous app, phase, plan |
| `app/panel.blood`, `menu.blood`, `main.blood`, `sys.blood` | The app | none of their own |
| `probe/main.blood` | A command line for tests: the same `keyboard` and `plan`, no window | none |

Never logged, saved or sent: the text.
