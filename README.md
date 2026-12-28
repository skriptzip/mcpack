# KraftAttak: Enhanced [1.21.1]

![live version](https://img.shields.io/badge/dynamic/toml?url=https%3A%2F%2Fskriptzip.github.io%2Fmcpack%2Fpack%2Fpack.toml&query=%24.version&label=live%20version&color=e3b869&cacheSeconds=300)

Create-based modpack for Minecraft 1.21.1 on NeoForge 21.1.269 (79 mods, Complementary Unbound shader). It updates itself on every launch and is maintained with [packwiz](https://packwiz.infra.link/).

Landing page with instructions (German): https://skriptzip.github.io/mcpack/

## Install (players)

1. Install [Prism Launcher](https://prismlauncher.org/download/).
2. In Prism choose *Add Instance*, *Import* and paste this link:

       https://skriptzip.github.io/mcpack/KraftAttak%EA%9E%89%20Enhanced%20%5B1.21.1%5D.zip

3. Start the instance. The first launch downloads all mods.

## Maintain (admin)

`pack/` is the packwiz pack, `hosted/` holds the self-hosted Megaton jar. `packwiz.exe` lives locally and is not in the repo.

    cd pack
    ..\packwiz.exe update --all
    ..\packwiz.exe refresh
    git add -A; git commit -m "feat(mods): ..."; git push

Useful: `packwiz modrinth add <slug>`, `packwiz pin <mod>`, `packwiz remove <mod>`.

- **Version badge:** it reads `version` from `pack/pack.toml` on the live site. Bump it when you release a change, otherwise it keeps showing the old number.
- **Mod count and list:** the landing page and this README are generated from `pack/mods/*.pw.toml` by `update-info.ps1`. A GitHub Action runs it on every push that touches `pack/mods/` and commits the result, so run `git pull` before your next push. Locally: `.\update-info.ps1`.
- **Commits:** [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `docs:`, `chore:`).
- Complementary Unbound is pinned. When updating it, adjust the file name in `pack/config/iris.properties`.
- `servers.dat` and `config/iris.properties` are marked `preserve`: they are written on first launch only.
- 10 mods come from CurseForge (`metadata:curseforge`). If an author blocks API downloads the installer fails (this happened with Megaton, hence the direct URL).

## Server

Use `itzg/minecraft-server` with `TYPE: NEOFORGE`, `VERSION: "1.21.1"`, `NEOFORGE_VERSION: "21.1.269"` and `PACKWIZ_URL: "https://skriptzip.github.io/mcpack/pack/pack.toml"`. Client-only mods are marked `side = "client"` and are skipped on the server. MOTD and icon are set with the `MOTD` and `ICON` environment variables of that image.

## Rebuild the instance ZIP

A ZIP containing `instance.cfg`, `mmc-pack.json`, `icon.png` and `minecraft/packwiz-installer-bootstrap.jar`. Prism takes the instance name from the ZIP file name (hence the Unicode colon in it).
