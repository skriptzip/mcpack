# KraftAttak: Modpack-Auto-Update via packwiz + Prism

Pack: NeoForge 21.1.269, Minecraft 1.21.1 (Ordner `pack/`, wird gehostet).

## CurseForge-Mods
11 Mods stammen von CurseForge (mode = metadata:curseforge): ars_technica, buildinggadgets2, ftb-library, ftb-ultimine, Kiloton, KilotonEscalation, Megaton, micfa, music_disc_maker, saturnxcore, thaumaturge.
Falls ein Autor API-Downloads sperrt, bricht der Installer mit einem Link zum manuellen Download ab. Dann Mod beim Autor erlauben lassen oder die Datei selbst hosten.

## Du: Pack aktualisieren
    cd pack
    ..\packwiz.exe update --all
    ..\packwiz.exe refresh
    git add -A; git commit -m "update"; git push

## Hosting
`pack/` in ein GitHub-Repo (Pages aktivieren). URL dann z.B. https://NAME.github.io/REPO/pack.toml
(Repo-Root = Inhalt von `pack/`, sonst /pack/pack.toml anhängen.)

## Freunde (einmalig)
1. Prism-Instanz: NeoForge 21.1.269, MC 1.21.1 anlegen.
2. `client/packwiz-installer-bootstrap.jar` in den `minecraft`-Ordner der Instanz kopieren.
3. Instanz, Einstellungen, Benutzerdefinierte Befehle, Pre-Launch-Befehl:
   "$INST_JAVA" -jar packwiz-installer-bootstrap.jar -g URL_ZUR_pack.toml
Alternativ: du richtest das einmal ein und exportierst die Instanz als ZIP.
