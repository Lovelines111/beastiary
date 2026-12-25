#Choose what you want to installi automatically.
KEYBOARD=1
STARSHIP=1 #with zsh
TMUX=1

#keyboard section
if [ "$KEYBOARD" -eq 1 ]; then
  echo "Installing Keyboard-Fix"
  cp ./ch-ABNT.kbd /usr/share/vt/keymaps/ch-ABNT.kbd
  sysrc keymap="ch-ABNT"
else
  echo "Skipping Keyboard"
fi

#Starship section
if [ "$STARSHIP" -eq 1 ]; then
  echo "Installing Starship+Zsh"
  pkg install -y starship zsh 
  cp ./starship.toml /usr/local/etc/starship.toml
  cp ./zshrc /usr/local/etc/zshrc
else
  echo "Skipping Starship"
fi
#Tmux section
if [ "$TMUX" -eq 1 ]; then
  echo "Installing Tmux config"
  pkg install -y tmux
  cp ./tmux.conf /usr/local/etc/tmux.conf
else
  echo "Skipping Tmux"
fi
