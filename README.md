# KraftAttak: Enhanced [1.21.1]

Create-Modpack für Minecraft 1.21.1 mit NeoForge 21.1.269 (58 Mods, Shader Complementary Unbound). Aktualisiert sich bei jedem Start selbst, gepflegt mit [packwiz](https://packwiz.infra.link/).

Seite mit Anleitung: https://skriptzip.github.io/mcpack/

## Installation für Spieler

1. [Prism Launcher](https://prismlauncher.org/download/) installieren.
2. In Prism "Instanz hinzufügen", "Importieren" und diesen Link einfügen:

       https://skriptzip.github.io/mcpack/KraftAttak%EA%9E%89%20Enhanced%20%5B1.21.1%5D.zip

3. Instanz starten. Der erste Start lädt alle Mods.

## Pflege (Admin)

Ordner `pack/` ist das packwiz-Pack, `hosted/` enthält die selbst gehostete Megaton-Jar. Das Tool `packwiz.exe` liegt lokal (nicht im Repo).

    cd pack
    ..\packwiz.exe update --all
    ..\packwiz.exe refresh
    git add -A; git commit -m "update"; git push

Nützlich: `packwiz modrinth add <slug>`, `packwiz pin <mod>`, `packwiz remove <mod>`.

Hinweise:
- Complementary Unbound ist gepinnt. Bei einem Update den Dateinamen in `pack/config/iris.properties` anpassen.
- `servers.dat` und `config/iris.properties` sind `preserve`: werden nur beim ersten Start geschrieben.
- 10 Mods kommen von CurseForge (`metadata:curseforge`). Sperrt ein Autor API-Downloads, bricht der Installer ab (so bei Megaton, daher dort Direkt-URL).

## Server

Mit `itzg/minecraft-server`: `TYPE: NEOFORGE`, `VERSION: "1.21.1"`, `NEOFORGE_VERSION: "21.1.269"` und `PACKWIZ_URL: "https://skriptzip.github.io/mcpack/pack/pack.toml"`.

## Instanz-ZIP neu bauen

ZIP mit `instance.cfg`, `mmc-pack.json`, `icon.png` und `minecraft/packwiz-installer-bootstrap.jar`. Prism nimmt den Instanznamen aus dem Dateinamen der ZIP (daher der Unicode-Doppelpunkt im Namen).
