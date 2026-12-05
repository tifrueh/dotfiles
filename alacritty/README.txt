
                                   alacritty

                                      ---

This module contains all configuration concerning the alacritty terminal. There
are two peculiarities that are worth noting:

* The main 'alacritty.toml' loads the file 'local.toml' placed in the same
  directory, so any machine-local configuration can be done there.

* The 'if.toml' configuration is never loaded by default, but it can be used as
  a replacement configuration for playing text adventures or the like in alacritty.

For everything to work correctly, the following two fonts need to be installed:

* SauceCodePro Nerd Font
* VT323 (only necessary for 'if.toml')
