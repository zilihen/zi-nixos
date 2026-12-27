# Zi NixOS

This is my NixOS Configuration that uses a dendritic pattern. This repo uses two different approaches to build the configuration.
- The flakeless approach.
  - Uses `tack` for dependency pinning, `with-inputs` that mimic `flake` input resolution, `flake-parts` for modulization, and `import-tree` to recursively import all the modules.
- The flake approach
  - Uses `tack` for dependency pinning but it is integrated into `flake.nix` file as a replacement over `flake` normal input resolution. Also, uses `flake-parts` for modulization and `import-tree` to recursively import all the modules.

> `flake-parts` is used in both approaches but itself does not rely on `flake` so experimental feature is not required for the flakeless approach to work.

> [!note] 
> I do not use home-manager for my NixOS setup, I have used it before and found it very frustrating to use. Instead, I use hjem to manage all my dots files stored in `dots` directory which are symlinked by their respective directory in `~/.config`. This makes it easy to set up the configurations in other distro without using home-manager and nix.

## Preparing Installation
First, you need `git` installed to clone this repo. On a fresh system, temporary install `git` on to path. 
```sh 
nix-shell -p git 
``` 
Then clone and `cd`.
```sh
git clone https://github.com/zilihen/zi-nixos.git
cd zi-nixos
```

I have a `shell.nix` in the repo that load the packages needed for installation and building the config. Enter the shell with: 
```sh
nix-shell
``` 
It also enable experimental features such as `nix-command` and `flake`, if you like to go with the second approach. 


### Building, Testing, and Switching

There is a `Justfile` that implement some of the `nh` commands for building, testing, and switching. 

> [!tip]
> All of the command below shows the flakeless approach. If you wish to use the flake approach do `just build-flake` instead of `just build`.

> [!important]
> My config directly imports `/etc/nixos/hardware-configuration.nix` rather than copying into the repo and importing that from the repo itself. I do this because I am lazy and each machine have their own unique `hardware-configuration.nix` file anyways.
> This slightly changes the command for the flake approach since flake expect a `pure` repo where everything is stored inside the repo project that the `flake.nix` file is stored at otherwise it will error. There are two ways to fix this:
> - Pass in the `--impure` flag if you are using the flake approach (e.g. `just build-flake <host-name> --impure`). Pretty sure this is unrecommended butttttt I really do not care. 
> - Or you can just copy the content in `/etc/nixos/hardware-configuration.nix` into this repo, just make sure that you name it `_hardware-configuration.nix` with the underscore so `import-tree` ignore it. Without the underscore `import-tree` will attempt to import that as a `flake-parts` module to `flake-parts` (since we are using `flake-parts`) and would therefore error out. However this also means we need to manually import `_hardware-configuration.nix` ourselves with the `imports = [...];`. See [example](https://github.com/zilihen/zi-nixos/blob/main/modules/core/default.nix). 

For building; build without switching to config. 
```sh 
just build # build the config for the current host
just build <host-name> # build the config for the host <host-name> 
just build <host-name> <flag(s)> # if you wish to pass in certain flag(s) (e.g. just build zilihen --dry performs a dry run of the build for the host zilihen; shows the would be result but does not build it)
```

For testing; build and temporary switch to the config but does not put it as the default boot. 
```sh
just test # build the config for the current host and temp switch to it
just test <host-name> # same thing as above but for the host <host-name> 
just test <host-name> <flag(s)> # if you wish to pass in certain flag(s)
```

For switching; build and switch to the config, would also be the default boot
```sh
just switch # build and switch to the config for the current host and temp switch to it
just switch <host-name> # same thing as above but for the host <host-name> 
just switch <host-name> <flag(s)> # if you wish to pass in certain flag(s)
```

To clean; clean up the nix store and claim space back. 
```sh 
just clean
```

To update `tack` pins. 
```sh 
just update
``` 








