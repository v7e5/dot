# Dotfiles

These are dotfiles for my [Arch Linux](https://archlinux.org/) /
[bspwm](https://github.com/baskerville/bspwm) setup. Also included are scripts
and configurations for other daily-driver tools.

<figure>
  <img src='./screencast.gif' alt='scratchpad demo'>
  <figcaption><i>Demo of scratchpad pane in bspwm running tmux inside a zutty
terminal; scratchpad toggle is bound to<code>Ctrl-/</code>,
<code>Ctrl-Alt-/</code> cycles through different panel sizes. Check out <a
href='./home/config/bspwm/scratchy.sh'>scratchy.sh</a> to see how this
works.</i></figcaption>
</figure>

- [ZSH](https://wiki.archlinux.org/title/Zsh) is my default shell everywhere.
Few simple tips and tricks:
  - Use `zcompile -M` to compile your zsh scripts to .zwc bytecode files. This
can speed up stuff which seldom need updates, such as zshrc, other zsh
configuration and plugin scripts.
  - Put this little snippet in your `zshrc` for easier directory navigation
using `..` and `...`
    ```shell
     # .. is like an alias for cd, e.g ".. some_directory"
     # standalone .. moves up one level i.e. cd ..
      ..() {
        [[ -z "$1" ]] && cd ../ || cd "$1"
      }
  
     # ... number moves up that many levels
     # e.g: if you're in /usr/local/bin/abc and type ... 3, you'll move up 3 levels and land in /usr
     # ... without any arguments works like "cd -", i.e. goes to previous working directory
     ...() {
        [[ -z "$1" ]] && cd - || cd $(repeat ${1} printf '../')
     }
    ```

- [rxvt-unicode](https://wiki.archlinux.org/title/Rxvt-unicode) in daemon mode
(urxvtd) was my terminal for a long time. These days I use the excellent [Zutty
terminal](https://tomscii.sig7.se/zutty/). Xresources configuration for both
are located [here](./home).
- My [nvim dotfiles](./usr/share/nvim) include sysinit.vim, custom colors and a
few plugins.
- [w3m](https://en.wikipedia.org/wiki/W3m) configuration, keymaps and CGI
scripts are [here](./usr/local/bin/w3m).
- [MSYS2](https://www.msys2.org/) dotfiles can be found in a separate repo
[here](https://github.com/v7e5/msys2-dotfiles).
- See next section for full list.

## Tree of Contents

<pre>
├── efi_boot_create.sh <strong># script for creating UEFI boot entries using efibootmgr</strong>
├── ThinkPad_E14_Gen_2__N140HGA-EA1__edid.bin <strong># EDID file for my ThinkPad_E14_Gen_2 display (Innolux N140HGA-EA1)</strong>
├── <strong><a href='./etc'>etc</a></strong>
│   ├── <strong><a href='./etc/fonts'>fonts</a> # fontconfig rule symlinks</strong>
│   │   ├── conf.d
│   │   │   └── x.sh
│   │   └── fonts.conf
│   ├── <strong><a href='./etc/iwd'>iwd</a></strong>
│   │   └── main.conf
│   ├── <strong><a href='./etc/lf'>lf</a> # lf file manager</strong>
│   │   ├── lfrc
│   │   ├── lfrc_radio
│   │   └── lfrc_rf
│   ├── <strong><a href='./etc/mkinitcpio.d'>mkinitcpio.d</a></strong>
│   │   └── linux-lts.preset
│   ├── <strong><a href='./etc/rg'>rg</a> # ripgrep</strong>
│   │   └── rgrc
│   ├── <strong><a href='./etc/tuned'>tuned</a></strong>
│   │   └── tuned-main.conf
│   ├── <strong><a href='./etc/udev'>udev</a></strong>
│   │   ├── <strong><a href='./etc/udev/hwdb.d'>hwdb.d</a></strong>
│   │   │   └── 50-remap.hwdb <strong># CAPS to Ctrl key remap and other early remappings</strong>
│   │   ├── <strong><a href='./etc/udev/rules.d'>rules.d</a></strong>
│   │   │   ├── 81-wifi-powersave.rules
│   │   │   └── 99-backlight_clamp.rules <strong># turn off all leds, thinkpad red led on lid</strong>
│   │   ├── iocost.conf
│   │   └── udev.conf
│   ├── <strong><a href='./etc/X11'>X11</a></strong>
│   │   ├── <strong><a href='./etc/X11/xinit'>xinit</a></strong>
│   │   │   ├── <strong><a href='./etc/X11/xinit/xinitrc.d'>xinitrc.d</a></strong>
│   │   │   │   └── 50-systemd-user.sh
│   │   │   ├── xinitrc
│   │   │   └── xserverrc
│   │   └── <strong><a href='./etc/X11/xorg.conf.d'>xorg.conf.d</a></strong>
│   │       ├── 00-monitor.conf
│   │       ├── 20-keyboard.conf
│   │       └── 30-touchpad.conf
│   ├── <strong><a href='./etc/xdg'>xdg</a></strong>
│   │   └── picom.conf
│   ├── <strong><a href='./etc/zsh'>zsh</a> # ZSH global config (I use zcompile -M to compile these raw scripts into .zwc files and use them instead)</strong>
│   │   ├── <strong><a href='./etc/zsh/autoenv'>autoenv</a></strong>
│   │   │   ├── <strong><a href='./etc/zsh/autoenv/lib'>lib</a></strong>
│   │   │   │   └── varstash
│   │   │   ├── autoenv.plugin.zsh
│   │   │   ├── autoenv.zsh
│   │   │   ├── en
│   │   │   ├── ex
│   │   │   └── init.zsh
│   │   ├── <strong><a href='./etc/zsh/fzf'>fzf</a></strong>
│   │   │   ├── key-bindings.zsh
│   │   │   └── zsh_fzf.sh
│   │   ├── zprofile
│   │   ├── zshenv
│   │   └── zshrc
│   ├── chromium-flags.conf <strong># ungoogled-chromium global config</strong>
│   ├── locale.conf
│   ├── makepkg.conf
│   ├── mkinitcpio.conf
│   ├── pacman.conf
│   ├── resolvconf.conf
│   ├── sudoers
│   ├── thinkfan.yaml
│   ├── tmux.conf <strong># tmux global config</strong>
│   └── vconsole.conf
├── <strong><a href='./home'>home</a></strong>
│   ├── <strong><a href='./home/config'>config</a></strong>
│   │   ├── <strong><a href='./home/config/bspwm'>bspwm</a> # BSPWM, lemonbar and scratchpad</strong>
│   │   │   ├── bspwmrc 
│   │   │   ├── file_choose.sh
│   │   │   ├── panel <strong># lemonbar</strong>
│   │   │   ├── panel_bar <strong># lemonbar</strong>
│   │   │   └── scratchy.sh <strong># scratchpad script</strong>
│   │   ├── <strong><a href='./home/config/feh'>feh</a></strong>
│   │   │   └── keys
│   │   ├── <strong><a href='./home/config/gh'>gh</a> # github cli config</strong>
│   │   │   └── config.yml
│   │   ├── <strong><a href='./home/config/git'>git</a> # user-level git config and ignore</strong>
│   │   │   ├── config
│   │   │   └── ignore
│   │   ├── <strong><a href='./home/config/sxhkd'>sxhkd</a> # SXHKD</strong>
│   │   │   └── sxhkdrc
│   │   └── user-dirs.dirs
│   ├── xinitrc
│   ├── Xresources.dark <strong# set Zutty config and terminal colors</strong>
│   └── Xresources.light
└── <strong><a href='./usr'>usr</a></strong>
    ├── <strong><a href='./usr/local'>local</a></strong>
    │   └── <strong><a href='./usr/local/bin'>bin</a> # bunch of personal scripts and ad hoc tools</strong>
    │       ├── <strong><a href='./usr/local/bin/w3m'>w3m</a> # w3m text browser</strong>
    │       │   └── ...
    │       ├── <strong><a href='./usr/local/bin/fmt'>fmt</a> # custom scripts for javascript/JSX formatting</strong>
    │       │   └── ...
    │       └── ...
    └── <strong><a href='./usr/share'>share</a></strong>
        ├── <strong><a href='./usr/share/nvim'>nvim</a> # neovim/nvim </strong>
        │   └── ...
        ├── <strong><a href='./usr/share/gtk-3.0'>gtk-3.0</a></strong>
        │   ├── gtk.css <strong># GTK titlebar styles </strong>
        │   └── settings.ini
        ├── <strong><a href='./usr/share/themes'>themes</a></strong>
        │   └── <strong><a href='./usr/share/themes/Emacs'>Emacs</a></strong>
        │       └── <strong><a href='./usr/share/themes/Emacs/gtk-3.0'>gtk-3.0</a></strong>
        │           └── gtk-keys.css <strong># key remap for GTK UI like chromium, CTRL-h for backspace etc.</strong>
        └── <strong><a href='./usr/share/X11'>X11</a></strong>
            └── <strong><a href='./usr/share/X11/xkb'>xkb</a></strong>
                └── <strong><a href='./usr/share/X11/xkb/symbols'>symbols</a> # xkb key remap, set ISO_Level3_Shift key</strong>
                    ├── pc
                    └── us
