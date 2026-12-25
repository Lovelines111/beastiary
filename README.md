![image](assets/hello.jpg)

This repo contains files that I need on a new FreeBSD installation to use it properly.
Normally I'd save this all in nix, but I can't be bothered to figure out how to use nix on FreeBSD right now.
This repo includes:
1. A Keyboard fix for non ISO/ABNT. (you will not nede this unless you're me)
2. A font for VT that includes proper icons and brail for btop. I combined several fonts for this.
3. A starship config I use with a cool battery thing.
4. A zsh config that includes logic for updating starship every minute or on battery change.
5. A collection of clanker-made scripts that I used for easier font manipulatrion. Theyre horrible but work.
6. A helix theme matching the starship theme.
7. A basic tmux config with cool keybinds and color fix (follows VT colors).
8. Useful rcvars
9. A loader.conf vars for VT theming and other stuff.
10. An install script for all of the above. You can choose what you want installed in the beginning of it.

(some of this will be added later when I'm done with it)

## Keyboard
I use Swiss-German keyboard layout on all my computers. This layout can only work on ISO and ABNT format keyboards.
The laptop I have here has some variant of ANSI keyboard. This means that ><\ key doesn't exist because of a large SHIFT.
This also means that the { symbol is to the left from the ENTER and } is above it in a different row which is cursed as hell.
I have changed this.
Now to type {} you use AltGr+öä This wasnt accupied by anything before.
To type \ use AltGr+$ which is above ENTER and has \ printed on it. Its very convinitent, I like it.
The install script puts `keymap="ch-ABNT.kbd"` into your `rc.conf` if you choose to install it through it, without overrighting your current layout. 
Layouts live in `/usr/share/vt/keymaps`


## Font
will put here later.
the scripts will come with it.

## Starship
The config includes a battery guage that is updated whenevd a life% is changed or whenever charging status changes.
The logic for this is in zshrc though. Without it it'll only update whenevr zsh is redrawn.
Zsh config requires socat to work btw. Install it.
The satrshit config goes into `/usr/local/etc/starship.toml`
And the zshrc lives in `/usr/local/etc/zshrc`

## Helix
For some reason it doesnt have auniversal theme path,
so you'll have to put it into all users' `~/.config/helix/config.toml`
This theme may need some work. I kinda just thew all colors together and went with it.
I didn't wanna add it to the automatic installer because it doesn't have a universal config.

## Tmux
The config rebinds prefix to Ctrl+Y and binds Ctrl+T to creating a new window.
To switch between windows use Ctrl+A/B
Its a very basic config. The weird color thing there is there to pick up the VT colors and make the status bar pretty.
The config lives in `/usr/local/etc/tmux.conf`



