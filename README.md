# BloodRUN

See everything that starts by itself on your Linux system, in one table: desktop autostart
apps, systemd services and timers, cron jobs and Docker containers.

![The BloodRUN window with a sortable table of autostart entries](docs/screenshot.png)

- One list with search, filters and sorting, in a window or in the terminal.
- Shows what you added yourself and what came with the system.
- Shows the command that turns each entry off.
- Read-only: it never changes anything.

Written in [Blood](https://github.com/anomalyco/blood), which is pre-alpha. Expect rough edges.

## Usage

    ./bloodrun-gui             open the window
    ./bloodrun                 open the table in the terminal
    ./bloodrun --list          print the list as text (tab-separated columns)
    ./bloodrun --list --mine   print only what was added after the system install

## Window

Click a header to sort, click again to reverse. Click a row to see its details and the command that
turns it off.

| Key | Action |
|---|---|
| `Ctrl+F` | Search |
| Arrows, PageUp, PageDown, Home, End, mouse wheel | Move |
| `F5` | Reload |
| `Esc` | Clear the search and the filters |
| `Ctrl+Q` | Quit |

## Terminal keys

| Key | Action |
|---|---|
| `/` | Search by name, command or description |
| `s` | Show only your entries, or all |
| `t` | Switch the type filter |
| `1` to `6`, or click a header | Sort by that column. Repeat to reverse the order |
| Arrows, PageUp, PageDown, Home, End, mouse wheel | Move |
| `r` | Reload |
| `Esc` | Clear the search and the filters |
| `q` | Quit |

The letter keys also work in the Russian keyboard layout.

## Columns

- **Origin**: `mine` means the entry was added after the system install. Its file belongs to no
  package, or to a package that is not in `/var/log/installer/initial-status.gz`. Packages
  installed as dependencies count as `mine` too. Your own autostart files, your crontab and
  Docker containers are always `mine`. `system` means the entry came with the install.
  `package` means the file belongs to a package, but the system keeps no list of what the
  installer added, so BloodRUN cannot tell the two apart. `unknown` means no supported package
  manager was found.
- **On**: whether the entry starts by itself. A stopped `unless-stopped` container shows `no`,
  because Docker does not start it again.
- **Now**: the current state. Cron jobs show their schedule here. `unknown` means the command is
  inline shell code, so it cannot be matched to a process.

## Requirements

A 64-bit x86 Linux with systemd, glibc 2.34 or newer, and a CPU with AVX2. Cron and Docker are
optional. Alpine and other musl systems are not supported.

The terminal program needs only glibc. The window also needs a Vulkan driver, FreeType, HarfBuzz,
Fontconfig and wgpu-native.

Package owners are read from dpkg, rpm or pacman. Only systems installed with the Ubuntu
installer keep the list that separates `mine` from `system`. On other systems, packaged entries show
`package`.

It is used on Ubuntu 22.04. The terminal program was also tried in Debian 12, Arch and Fedora 45
containers, with simulated systemd answers.

## Build

You need [Blood](https://github.com/anomalyco/blood#get-started) 0.0.26 and Clang 19 or newer, with
`clang` in your `PATH`. The first build downloads Blood's packages.

### Terminal program only

    ./build.sh --tui

Install the packages from step 1 below first: the tests cover the window too.

### Terminal program and window

1. Install the development packages. On Debian and Ubuntu:

       sudo apt install libwayland-dev libxcb1-dev libxkbcommon-dev libfreetype-dev libharfbuzz-dev libfontconfig-dev

2. Install wgpu-native v29 into `/usr/local`:

       curl -fLO https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-x86_64-release.zip
       unzip wgpu-linux-x86_64-release.zip -d wgpu
       sudo cp -r wgpu/include/webgpu /usr/local/include/
       sudo cp wgpu/lib/libwgpu_native.so /usr/local/lib/
       sudo ldconfig

3. Build both programs:

       ./build.sh

To keep wgpu-native in another folder, set `BLOOD_CC` to a Clang wrapper, as Blood's `ui` package
describes.

## Code

- `core`: finds and describes the entries
- `term`: the terminal program
- `gui`: the window

## License

[MIT](LICENSE)
