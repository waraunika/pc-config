# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

alias terminal='ptyxis'

# for flatpaks
alias brave='flatpak run com.brave.Browser'
alias dejadup='flatpak run org.gnome.DejaDup'
alias vescord='flatpak run dev.vencord.Vesktop'
alias gearlever='flatpak run it.mijorus.gearlever'
alias obsidian='flatpak run md.obsidian.Obsidian'

# for appimages
alias musescore='/home/waraunika/AppImages/musescore_studio_4.6_portable.appimage'
alias musescore-studio='/home/waraunika/AppImages/musescore_studio_4.6_portable.appimage'

# directory shortcuts
alias myappimages='cd /home/waraunika/AppImages'
alias myflatpaks='flatpak list --app'

# Function to update all flatpaks
flatpak-update() {
    echo "Updating Flatpaks..."
    flatpak update -y
    echo "Flatpak update complete!"
}

# Function to list all aliases
myapps() {
    echo "=== Available Application Commands ==="
    echo "Browser:        brave"
    echo "Backup:         dejadup"
    echo "Discord:        vesktop, vescord"
    echo "WhatsApp:       gearlever"
    echo "Notes:          obsidian"
    echo "Music Scoring:  musescore, musescore-studio"
    echo ""
    echo "=== Utility Commands ==="
    echo "Update apps:    flatpak-update"
    echo "List apps:      myflatpaks"
    echo "Go to AppImages: myappimages"
    echo "Show this:      myapps"
}
