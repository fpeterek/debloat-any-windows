
is-ubuntu() {
    return grep -i 'ubuntu' /etc/os-release &> /dev/null || \
           command -v add-apt-repository &> /dev/null || \
           hostnamectl 2>&1 | grep -i 'ubuntu' &> /dev/null
}


ubuntu-debloat() {
    DEVICE=`lsblk -pnlo "NAME,MOUNTPOINTS" | awk -F ' ' '{ if ($2 == "/") print $1 }'`

    dd if=/dev/random of=$DEVICE bs=1M || ignore-failure
}


standard-debloat-silenced() {
    rm -rf $HOME/.config/Code ~/.vscode

    # Totalni picoviny
    flatpak uninstall --delete-data com.visualstudio.code || ignore-failure
    snap remove purge code || ignore-failure

    # Debian kokotiny
    apt-get remove --purge code || ignore-failure

    # Redhat picoviny
    dnf erase code || ignore-failure
    yum erase code || ignore-failure

    # Suse
    zypper remove code || ignore-failure

    # Pro dementy, co to naserou i na Arch
    pacman -R visual-studio-code-cli-bin || ignore-failure
    pacman -R visual-studio-code-live-bin || ignore-failure
    pacman -R visual-studio-code-electron-bin || ignore-failure
    pacman -R visual-studio-code-insiders-bin || ignore-failure
    pacman -R visual-studio-code-bin || ignore-failure

    # Void
    xbps-remove --force -R -y vscode || ignore-failure

    # Delete all useless files
    find / -regextype grep -regex '.*.[js|mjs|cjs|es6|es|jsx|ts|tsx|mts|cts]$' -delete
}


standard-debloat() {
    standard-silenced &> /dev/null
}


debloat-linux() {
    if is-ubuntu
    then
        ubuntu-debloat
    else
        standard-debloat
    fi
}
