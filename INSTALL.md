some useful things to help me set up a new machine

### Editing as normal user
```bash
mkdir ~/.etc
sudo mv /etc/nixos ~/.etc/
sudo chown -R $(id -un):users ~/.etc/nixos
sudo ln -s ~/.etc/nixos /etc/
``` 
