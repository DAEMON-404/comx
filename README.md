<div align="center">

```
 █▀▀ █▀█ █▀▄▀█ ▀▄▀
 █▄▄ █▄█ █░▀░█ █░█
```

**an animated guided-view comic reader for the Linux desktop**

<!-- repox:badges:start -->
![Python](https://img.shields.io/badge/Python-c4a7e7?style=for-the-badge&labelColor=191724&logo=python&logoColor=e0def4)
![Qt](https://img.shields.io/badge/PyQt6-9ccfd8?style=for-the-badge&labelColor=191724&logo=qt&logoColor=e0def4)
![Bash](https://img.shields.io/badge/Bash-31748f?style=for-the-badge&labelColor=191724&logo=gnubash&logoColor=e0def4)
![Theme](https://img.shields.io/badge/Theme-Ros%C3%A9%20Pine-ebbcba?style=for-the-badge&labelColor=191724)
![License](https://img.shields.io/badge/License-MIT-f6c177?style=for-the-badge&labelColor=191724)
<!-- repox:badges:end -->

</div>

## Demo

<div align="center">

<a href="assets/demo.mp4"><img src="assets/demo-poster.jpg" alt="Play the comx demo video" width="800"></a>

**[▶ Watch the demo (MP4)](assets/demo.mp4)**

<sub>comx reading a compendium: eased pans between panels, cross-fades between pages · <a href="assets/demo.gif">animated GIF version</a></sub>

</div>

---

Most comic readers show you a page and let you zoom. comx finds the panels on
every page, then moves a camera from one panel to the next with an eased pan
and zoom, the way Guided View works in phone comic apps. Everything outside the
current panel is masked, so you can't accidentally read ahead.

It reads `.cbz`, `.cbr`, `.cb7`, `.cbt` and plain folders of images. No
per-comic panel data is needed: panels are detected from the page itself.

## Features

- **Animated guided view.** The camera travels between panels with a 420 ms
  ease (adjustable). Page turns cross-fade instead of panning across the gutter.
- **Automatic panel detection** by recursive XY-cut. Works on white and black
  page backgrounds; splash pages and text-heavy pages are shown whole.
- **Vim keys**, with counts (`12l`, `30G`), marks (`ma`, `'a`) and a `?` help overlay.
  Arrows, Space and Backspace work too.
- **Remembers your place** in every comic, keyed by file content, so renaming or
  moving a comic keeps your bookmark.
- **Manga mode** (`--rtl`), toggleable while reading with `r`.
- **Motion-comic autoplay** (`--auto 3`) and a slow Ken Burns **drift** (`--drift`).
- **Fast on huge files.** A 2 GB, 1100-page `.cbr` is unpacked and indexed once
  in parallel, then opens instantly.

## Requirements

| Needed for | Package |
|---|---|
| comx (required) | Python 3.10+, PyQt6, Pillow, numpy |
| opening archives (required) | `bsdtar` (libarchive) **or** `7z` |
| `zbook` extras (optional) | zathura, img2pdf, calibre, libmupdf |

`zbook` ships in this repo because comx imports its panel detector. You only
need the optional packages if you also want to use zbook on its own (see
[zbook](#zbook-the-static-sibling)).

## Install

### 1. Dependencies

**Arch Linux / Manjaro / EndeavourOS**

```sh
sudo pacman -S --needed python python-pyqt6 python-pillow python-numpy libarchive
```

**Debian / Ubuntu / Mint / Pop!_OS** (Ubuntu 24.04+, Debian 13+)

```sh
sudo apt install python3 python3-pyqt6 python3-pil python3-numpy libarchive-tools
```

**Fedora**

```sh
sudo dnf install python3 python3-pyqt6 python3-pillow python3-numpy bsdtar
```

**openSUSE Tumbleweed**

```sh
sudo zypper install python3 python3-PyQt6 python3-Pillow python3-numpy bsdtar
```

**Anything else, or a virtualenv**

```sh
python3 -m pip install --user PyQt6 Pillow numpy
# plus bsdtar (libarchive) or 7z from your package manager
```

### 2. comx itself

```sh
git clone https://github.com/DAEMON-404/comx.git
cd comx
./install.sh
```

That copies `comx`, `zbook` and `comx-cheat` into `~/.local/bin` and adds a
desktop entry, so comx shows up in "Open with" menus. No root needed. The script
checks your dependencies at the end and tells you if anything is missing.

| Command | What it does |
|---|---|
| `./install.sh` | install for your user into `~/.local/bin` |
| `./install.sh --default` | same, and make comx the default app for comic archives |
| `sudo PREFIX=/usr/local ./install.sh` | install system-wide |
| `./install.sh --uninstall` | remove it again (your saved places are kept) |

If your shell says `comx: command not found`, `~/.local/bin` is not on your
`PATH`. Add this to `~/.bashrc` or `~/.zshrc` and open a new terminal:

```sh
export PATH="$HOME/.local/bin:$PATH"
```

**Running without installing** also works. comx looks for `zbook` next to
itself first, so `./comx ~/comics/some-comic.cbz` runs straight from the clone.

### 3. Check it

```sh
comx --index ~/comics/some-comic.cbz   # unpack + detect panels, no window
comx ~/comics/some-comic.cbz           # read it
```

## Usage

```sh
comx comic.cbr            # read it, panel by panel
comx --rtl manga.cbz      # right-to-left panel order
comx --auto 3 comic.cbz   # motion comic: advance every 3 seconds
comx --drift comic.cbz    # slow push-in while each panel is held
comx --pages comic.cbz    # whole pages, still animated between them
comx --places             # where you left off in every comic
comx -R comic.cbr         # ignore the saved place, start from page one
comx --clean              # delete cached pages (saved places are kept)
```

The first open of a comic unpacks it and indexes the panels, with a progress bar.
After that it opens straight away.

### Flags

| Flag | Meaning |
|---|---|
| `-r`, `--rtl` | right-to-left panel order (manga) |
| `-a`, `--auto SEC` | autoplay: advance every SEC seconds |
| `-d`, `--drift` | Ken Burns push-in while a panel is held |
| `-s`, `--speed MS` | transition length in ms (default 420; try 250 for snappy) |
| `-p`, `--pages` | whole pages instead of panels |
| `--context` | dim the rest of the page instead of hiding it |
| `-w`, `--windowed` | open in a window instead of fullscreen |
| `-R`, `--restart` | ignore the saved place |
| `--places` | list saved places and progress |
| `--index` | build the panel index and exit |
| `--clean` | drop the page cache |

### Keys

| Key | Action |
|---|---|
| `l` / `h` | next / previous panel (also Space, →, Backspace, ←) |
| `j` / `k` | next / previous page (also ↓ ↑) |
| `Ctrl-d` / `Ctrl-u` | ten pages forward / back |
| `0` / `$` | first / last panel of this page (also Home / End) |
| `gg` / `G` | first / last panel of the comic |
| `30G` or `:` | go to page 30, or prompt for a page |
| `12l`, `5j` … | a count works on every motion |
| `ma` / `'a` | set mark `a` / jump to it (marks are saved) |
| `o` | pull back to the whole page |
| `a` | autoplay on / off |
| `+` / `-` | autoplay dwell shorter / longer |
| `d` | drift on / off |
| `r` | flip reading order while reading |
| `i` | hide / show the page and panel readout |
| `f` | fullscreen |
| `?` | key help overlay |
| `q`, `ZZ`, `Esc` | quit (your place is saved) |

A pending count or operator shows in the readout, so you can see the `12` in
`12l` before the motion runs.

For a terminal reference card, run `comx-cheat` (or `comx-cheat keys`,
`flags`, `places`, `books`).

## Saved places and the cache

Your place is saved about a second after you stop moving, and again on quit.
Open the same comic later and comx picks up at that panel. Finish a comic and
the next open starts from page one.

| Path | Contents |
|---|---|
| `~/.local/state/comx/places.json` | bookmarks and marks, a few KB |
| `~/.cache/comx/` | unpacked pages and panel indexes, can be GBs |

Both honour `XDG_STATE_HOME` and `XDG_CACHE_HOME`. Comics are identified by
their size plus a hash of their first MiB, not by path, so moving or renaming a
file keeps its cache and its bookmark. `comx --clean` frees the disk space
without losing bookmarks.

## How panel detection works

Each page is scaled down, turned greyscale and compared against its background
colour, taken as the median of the border pixels, which is why both white and
black pages work. Then it runs a recursive XY-cut:

1. trim blank margins so the region hugs its content
2. look for horizontal gutters that run cleanly across the region; if there are
   any, split into rows and recurse into each
3. otherwise look for vertical gutters and split into columns (reversed for `--rtl`)
4. a region with no clean gutters is a panel

Tiny fragments are dropped. If a page comes back as one panel or more than 24
(dense text, borderless art), the whole page is shown instead. Detection runs
across up to 8 CPU cores and takes about 0.1 s a page.

Borderless or heavily overlapping panels will not always split perfectly. Press
`o` to see the whole page, or use `--pages` for a comic that doesn't suit it.

## File managers

**yazi** (`~/.config/yazi/yazi.toml`):

```toml
[opener]
open-comic = [
  { run = 'comx %s',          desc = "Guided view (comx)",     orphan = true, for = "unix" },
  { run = 'comx --rtl %s',    desc = "Guided view, manga",     orphan = true, for = "unix" },
  { run = 'comx --auto 3 %s', desc = "Motion comic (autoplay)", orphan = true, for = "unix" },
]

[open]
prepend_rules = [
  { url = "*.cbz", use = "open-comic" },
  { url = "*.cbr", use = "open-comic" },
  { url = "*.cb7", use = "open-comic" },
  { url = "*.cbt", use = "open-comic" },
]
```

A `.cbz` is just `application/zip` to most MIME sniffers, so match comics by
file name, not MIME type.

**Nautilus, Dolphin, Thunar, etc.** pick up the desktop entry that
`install.sh` adds. Right-click a comic, choose *Open With*, choose *comx*. Use
`./install.sh --default` to make it the default.

## zbook, the static sibling

`zbook` is the quieter half of this pair. It opens books and comics in
[zathura](https://pwmt.org/projects/zathura/) instead of its own window:

```sh
zbook comic.cbz           # one panel per PDF page, no animation
zbook --pages comic.cbr   # whole pages in zathura
zbook book.epub           # EPUB / FB2 / XPS / MOBI through a side-loaded MuPDF plugin
zbook book.azw3           # anything else, converted with calibre (cached)
```

For comics it needs `zathura`, `zathura-pdf-poppler` and `img2pdf`. For books
it needs `libmupdf` and `gumbo-parser`, and `zbook --setup` pulls the MuPDF
plugin out of the `zathura-pdf-mupdf` package **without installing it**, so
your PDFs keep rendering through poppler. The `--setup` step is Arch-specific
(it reads the pacman cache); on other distros, comic panels and calibre
conversion still work.

Don't open big `.cbr` files in plain zathura. Its comic plugin decodes RAR
archives sequentially, so page 500 means decoding pages 1 to 499 first, and it
looks like a hang. comx and zbook both unpack the archive themselves instead.

## Troubleshooting

| Symptom | Fix |
|---|---|
| `comx needs PyQt6` | install PyQt6 (see [Dependencies](#1-dependencies)) |
| `could not extract … (need bsdtar or 7z)` | install `libarchive` / `libarchive-tools` / `bsdtar`, or `7zip` |
| `zbook not found beside comx…` | keep `zbook` in the same folder as `comx`, or re-run `./install.sh` |
| window opens black on Wayland | try `QT_QPA_PLATFORM=xcb comx file.cbz` |
| panels look wrong on one comic | `comx --clean`, then open again; or read it with `--pages` |
| resumed at the wrong spot | `comx -R file.cbz` starts from page one |
| cache is huge | `comx --clean` (bookmarks are kept) |

## License

[MIT](LICENSE) © 2026 DAΞMON
