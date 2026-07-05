run the below command in the project root -

```zsh
sudo nix flake update ; sudo nixos-rebuild switch --impure --show-trace --flake .
```


To update only home-manager flake - 

```zsh
sudo nix flake lock --update-input nixpkgs --update-input home-manager
```

```zsh
sudo mount -o remount,rw /nix/store
sudo rm -rf /etc/systemd/system/home-manager-raj.service
```
