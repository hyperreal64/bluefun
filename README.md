# bluefun

![My Bluefun desktop](./screenshot.png)

* Custom image built on `ghcr.io/ublue-os/bazzite-dx-nvidia-gnome:stable`
* [Bazzite Developer eXperience](https://dev.bazzite.gg/)
* atop
* cockpit (for remote management)
* distrobox-assemble templates for Fedora, Ubuntu, and Void Linux, with opinionated `additional_packages`
* incus
* prometheus-node-exporter

This is a work-in-progress: I'll be adding, removing, breaking, and fixing various things as I go along.

## Rebase from Bazzite

```bash
sudo rpm-ostree rebase ostree-unverified-registry:ghcr.io/hyperreal64/bluefun:latest
```

Reboot. Then rebase to the signed image.

```bash
sudo rpm-ostree rebase ostree-image-signed:docker://ghcr.io/hyperreal64/bluefun:latest
```
