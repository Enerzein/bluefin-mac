<div align="center">

# 🦖 bluefin-mac

**[Bluefin](https://projectbluefin.io/) avec le Wi-Fi Broadcom qui fonctionne sur les vieux MacBook**

[![build](https://github.com/Enerzein/bluefin-mac/actions/workflows/build.yml/badge.svg)](https://github.com/Enerzein/bluefin-mac/actions/workflows/build.yml)
[![image](https://img.shields.io/badge/ghcr.io-bluefin--mac-2496ED?logo=docker&logoColor=white)](https://github.com/Enerzein/bluefin-mac/pkgs/container/bluefin-mac)
![base](https://img.shields.io/badge/base-bluefin%3Astable-51A2DA?logo=fedora&logoColor=white)

</div>

---

## Pourquoi ?

Beaucoup de MacBook (vers 2012–2014) embarquent une puce Wi-Fi Broadcom qui a besoin du pilote propriétaire `wl`. Sur un système atomique, autant l'intégrer directement à l'image : le pilote suit les mises à jour, sans rien à réinstaller.

## Ce que contient l'image

- La base officielle `ghcr.io/ublue-os/bluefin:stable`
- `broadcom-wl` et `kmod-wl`, issus des [akmods Universal Blue](https://github.com/ublue-os/akmods), assortis au noyau de la base

## Installation

Depuis un système Bluefin (ou autre image Fedora atomique avec GNOME) déjà installé, avec une connexion filaire ou un partage USB tant que le Wi-Fi ne fonctionne pas :

```bash
sudo bootc switch ghcr.io/enerzein/bluefin-mac:latest
systemctl reboot
```

Les mises à jour arrivent ensuite comme sur une Bluefin classique.

### Revenir en arrière

```bash
sudo bootc rollback      # déploiement précédent
systemctl reboot
```

Pour quitter définitivement l'image :

```bash
sudo bootc switch ghcr.io/ublue-os/bluefin:stable
```

## Tags

| Tag | Contenu |
|---|---|
| `latest` | Dernière image construite |
| `AAAAMMJJ` | Image d'un jour précis |

## Construction

GitHub Actions construit et publie l'image chaque jour à 5h17 UTC, à chaque push sur `main`, ou à la demande.

Le script `build.sh` lit la version du noyau et de Fedora dans la base, puis choisit le tag akmods correspondant. La construction échoue si le module `wl` est absent.

Pour construire en local (Podman requis) :

```bash
git clone https://github.com/Enerzein/bluefin-mac
cd bluefin-mac
./build.sh
```

## Avertissement

Projet personnel, non affilié à Universal Blue, au projet Bluefin ni à Apple. L'image n'est pas signée. À utiliser à tes risques.

## Licence

Les fichiers de ce dépôt sont sous licence Apache 2.0. Les logiciels inclus dans l'image, dont le pilote propriétaire Broadcom `wl`, gardent leur propre licence.
