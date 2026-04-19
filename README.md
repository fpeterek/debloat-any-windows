# debloat-any-windows

Inspired by [Raphire's Win11Debloat](https://github.com/Raphire/Win11Debloat), but in many ways
improved. This project will not only work with any version of Microslop Windows, but also includes
basic support for Linux.

## Debloating Windows

You will have to boot into Linux, run `debloat-win.sh` as root, and provide the partition where
Windows is installed as the very first argument of the script.

Notes:
  * You can use `lsblk` to list all available drives, if you don't remember the name of your Windows
    partition.
  * It does not matter whether the partition is mounted, either is fine.

```sh
sudo ./debloat-win.sh /dev/wherever_windows_is_installed
```

## Debloating Linux

Once again, you have to be inside Linux. Run `debloat-linux.sh` as root, and the script will do
everything for you. This time, you don't even have to provide any arguments.

```sh
sudo ./debloat-linux.sh
```

## Debloating Windows and Linux

You can also debloat both at the same time by running `debloat.sh` as root. The first argument of
the script has to be the Windows partition.

```sh
sudo ./debloat.sh /dev/wherever_windows_is_installed
```

## Debloating Your Home

Add the `--life-debloat` option anywhere after the Windows partition name to stop getting nagged
at home constantly, so you can finally focus on what matters -- rewriting GNU coreutils in Electron.
This option works with `debloat.sh` and `debloat-win.sh`. It is unsupported by the Linux debloat
script. 

