# bluefun

![My Bluefun desktop](./screenshot.png)

- Custom images built on:
  - `ghcr.io/ublue-os/bazzite-dx-nvidia-gnome:stable`
  - `ghcr.io/ublue-os/bluefin-dx:stable`
- [Bazzite Developer eXperience](https://dev.bazzite.gg/)
- [Bluefin Developer Mode](https://docs.projectbluefin.io/bluefin-dx/)
- atop
- distrobox-assemble templates for Fedora, Ubuntu, and Void Linux, with opinionated `additional_packages`
- incus
- prometheus-node-exporter

The `ghcr.io/hyperreal64/bluefun:latest` image is for use on my gaming/workstation machine, while the `ghcr.io/hyperreal64/bluefun-bluefin:latest` is for my laptop.

This is a work-in-progress: I'll be adding, removing, breaking, and fixing various things as I go along.

## Rebase from a Bazzite or Bluefin Classic installation

```bash
# bluefun (Bazzite)
sudo rpm-ostree rebase ostree-unverified-registry:ghcr.io/hyperreal64/bluefun:latest

# bluefun-bluefin (Bluefin Classic)
sudo rpm-ostree rebase ostree-unverified-registry:ghcr.io/hyperreal64/bluefun-bluefin:latest
```

Reboot. Then rebase to the signed image.

```bash
# bluefun (Bazzite)
sudo rpm-ostree rebase ostree-image-signed:docker://ghcr.io/hyperreal64/bluefun:latest

# bluefun-bluefin (Bluefin Classic)
sudo rpm-ostree rebase ostree-image-signed:docker://ghcr.io/hyperreal64/bluefun-bluefin:latest
```
