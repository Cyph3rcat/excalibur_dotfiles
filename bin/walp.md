instructions for walp, 
basically, make sure to 

walp.sh should allow user to select wallpaper, run swww, and then run pywall
ig that requires alacritty.toml to change

resetwalp.sh should only have one function which is to set the config to catpuccin-mocha
the catpuccin mocha config file is available in the same directory as the other configs in .config

okay new strategy. the only thing that needs tinkering is really alacritty.toml. 
when walp is run, 
make the import from the pywall cache file. when reset is run, switch it to 



    Import the desired flavour config in your alacritty.toml:

    general.import = [
      # uncomment the flavour you want below:
      "~/.config/alacritty/catppuccin-latte.toml"
      # "~/.config/alacritty/catppuccin-frappe.toml"
      # "~/.config/alacritty/catppuccin-macchiato.toml"
      # "~/.config/alacritty/catppuccin-mocha.toml"
    ]

and get rid of the color.toml from pywall