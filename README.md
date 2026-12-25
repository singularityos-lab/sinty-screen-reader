# sinty-screen-reader

The screen reader of Singularity Desktop. It speaks the control in focus, the
window in front, what is typed and where the caret moves, in every program that
speaks AT-SPI: sit, GTK, Qt, Firefox and Chromium.

The voice comes from [sinty-speechd](https://github.com/singularityos-lab/sinty-speechd),
where its speed, pitch and volume are set.

## Use

Turn on *Settings, Accessibility, Screen Reader*. The desktop starts the reader
and stops it with the same switch. To run it by hand:

    sinty-screen-reader

It says the name, the role and the state of a control, and its position in a
list. Characters, words and lines are read as the caret moves over them. The
characters of a password field are never spoken: each one is read as "star".

## Settings

The schema is `dev.sinty.screen-reader`.

| Key | Meaning |
| --- | --- |
| `verbosity` | `brief`, or `verbose` for the position and the description |
| `punctuation` | which symbols are spoken: `all`, `most`, `some` or `none` |
| `character-echo` | say each character as it is typed |
| `word-echo` | say each word when it is finished |

## Commands

The reader owns `dev.sinty.ScreenReader1` on the session bus. The object
`/dev/sinty/ScreenReader1` has these methods, without arguments:

| Method | Effect |
| --- | --- |
| `Stop` | silence |
| `SayFocus` | the control in focus, with every detail |
| `SayWindow` | the window in front |
| `SayLine` | the line of the caret |

For example:

    busctl --user call dev.sinty.ScreenReader1 /dev/sinty/ScreenReader1 dev.sinty.ScreenReader1 SayWindow

## Build

Foundation 1.7, Meson and gettext are needed.

    meson setup build --prefix=/usr
    meson install -C build
    foundation test .

`core` holds what is said and is tested on its own. `sinty-screen-reader`
follows the accessibility bus and speaks.

## License

GPL-3.0-only.
