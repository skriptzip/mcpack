# Aktualisiert Mod-Anzahl und Modliste in index.html und README.md aus pack/mods/*.pw.toml.
# Aufruf im Repo-Root: .\update-info.ps1
$root = $PSScriptRoot
$mods = Get-ChildItem "$root/pack/mods/*.pw.toml" | ForEach-Object {
    $t = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8)
    [pscustomobject]@{
        Name   = [regex]::Match($t, '(?m)^name = "(.*)"').Groups[1].Value
        Client = $t -match '(?m)^side = "client"'
    }
}
# Ordinal sortieren (Leerzeichen vor Doppelpunkt), unabhängig von Plattform und Kultur
$mods = [Collections.Generic.List[object]]@($mods)
$mods.Sort([Comparison[object]]{ param($a, $b) [string]::CompareOrdinal($a.Name.ToLowerInvariant(), $b.Name.ToLowerInvariant()) })
$n = @($mods).Count
$items = ($mods | ForEach-Object {
    $name = $_.Name -replace '&', '&amp;' -replace '<', '&lt;' -replace '>', '&gt;'
    $tag = if ($_.Client) { ' <span class="tag">Client</span>' } else { '' }
    "<li>$name$tag</li>"
}) -join "`n"

$utf8 = New-Object System.Text.UTF8Encoding($false)
$f = "$root/index.html"
$h = [IO.File]::ReadAllText($f, $utf8)
$h = $h -replace '<dd>\d+</dd></dl>', "<dd>$n</dd></dl>"
$h = $h -replace 'Alle \d+ Mods', "Alle $n Mods"
$h = [regex]::Replace($h, '(?s)(<ul class="mods">\n).*?(\n</ul>)', { param($m) $m.Groups[1].Value + $items + $m.Groups[2].Value })
[IO.File]::WriteAllText($f, $h, $utf8)

$f = "$root/README.md"
$r = [IO.File]::ReadAllText($f, $utf8)
[IO.File]::WriteAllText($f, ($r -replace '\(\d+ mods', "($n mods"), $utf8)
"$n Mods eingetragen."
