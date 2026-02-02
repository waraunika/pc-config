# enable rpm fusion free and non free
sudo dnf install https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm
sudo dnf install https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm


# use pipewire
sudo dnf install pipewire pipewire-pulse pipewire-alsa wireplumber

# audio codecs
sudo dnf install gstreamer1-plugins-{bad,good,ugly} gstreamer1-plugin-openh264 gstreamer1-libav
sudo dnf install lame-libs opus-libs flac-libs vorbis-tools --skip-unavailable

# mp3 support
sudo dnf install gstreamer1-plugins-{bad-free,good,ugly} gstreamer1-plugin-openh264 gstreamer1-libav --allowerasing

# amd drivers
sudo dnf install mesa-va-drivers mesa-vdpau-drivers

# nvidia support
sudo dnf install akmod-nvidia xorg-x11-drv-nvidia-cuda

# ffmpeg
sudo dnf install ffmpeg --allowerasing --skip-broken
sudo dnf install ffmpeg-libs --allowerasing --skip-broken

# libavcodec
sudo dnf install libavcodec-freeworld

# packages
sudo dnf install vlc mpv celluloid rhythmbox