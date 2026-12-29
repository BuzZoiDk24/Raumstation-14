
gun-selected-mode-examine = Der Feuermodus ist auf [color={$color}]{$mode}[/color] eingestellt.
gun-fire-rate-examine = Die Feuerrate beträgt [color={$color}]{$fireRate}[/color] Schuss pro Sekunde.
gun-selector-verb = Auf {$mode} umstellen
gun-selected-mode = {$mode} ausgewählt
gun-disabled = Du kannst keine Schusswaffen benutzen!
gun-set-fire-mode-examine = Auf [color=yellow]{$mode}[/color] eingestellt.
gun-set-fire-mode-popup = Auf {$mode} umgestellt
gun-magazine-whitelist-fail = Das passt nicht in die Waffe!
gun-magazine-fired-empty = Keine Munition mehr!

# SelectiveFire
gun-SemiAuto = Einzelfeuer
gun-Burst = Feuerstoß
gun-FullAuto = Dauerfeuer

# BallisticAmmoProvider
gun-ballistic-cycle = Durchladen
gun-ballistic-cycled = Durchgeladen
gun-ballistic-cycled-empty = Durchgeladen (leer)
gun-ballistic-transfer-invalid = { CAPITALIZE(DE-ARTICLE($ammoEntity, "nominative")) } { DE-NAME($ammoEntity, "nominative", "weak") } passt nicht in { DE-ARTICLE($targetEntity, "accusative") } { DE-NAME($targetEntity, "accusative", "weak") }!
gun-ballistic-transfer-empty = { CAPITALIZE(DE-ARTICLE($entity, "nominative")) } { DE-NAME($entity, "nominative", "weak") } enthält keine Munition.
gun-ballistic-transfer-target-full = { CAPITALIZE(DE-ARTICLE($entity, "nominative")) } { DE-NAME($entity, "nominative", "weak") } ist bereits vollständig geladen.

# CartridgeAmmo
gun-cartridge-spent = Diese Patrone wurde [color=red]bereits abgefeuert[/color].
gun-cartridge-unspent = Diese Patrone wurde [color=lime]noch nicht abgefeuert[/color].

# BatteryAmmoProvider
gun-battery-examine = Die Ladung reicht für [color={$color}]{$count}[/color] Schuss.

# CartridgeAmmoProvider
gun-chamber-bolt-ammo = Der Verschluss ist nicht geschlossen.
gun-chamber-bolt = Der Verschluss ist [color={$color}]{$bolt}[/color].
gun-chamber-bolt-closed = Geschlossener Verschluss
gun-chamber-bolt-opened = Offener Verschluss
gun-chamber-bolt-close = Verschluss schließen
gun-chamber-bolt-open = Verschluss öffnen
gun-chamber-bolt-closed-state = offen
gun-chamber-bolt-open-state = geschlossen
gun-chamber-rack = Durchladen

# MagazineAmmoProvider
gun-magazine-examine = Enthält noch [color={$color}]{$count}[/color] Schuss.

# RevolverAmmoProvider
gun-revolver-empty = Der Revolver ist leer
gun-revolver-full = Der Revolver ist voll geladen
gun-revolver-insert = Eingesetzt
gun-revolver-spin = Trommel drehen
gun-revolver-spun = Trommel gedreht
gun-speedloader-empty = Der Schnelllader ist leer

# GunSpreadModifier
examine-gun-spread-modifier-reduction = Die Streuung wurde um [color=yellow]{$percentage} %[/color] verringert.
examine-gun-spread-modifier-increase = Die Streuung wurde um [color=yellow]{$percentage} %[/color] erhöht.
gun-access-locked = Die Bedienung { DE-ARTICLE($target, "genitive") } { DE-NAME($target, "genitive", "weak") } ist gesperrt!
gun-toggle-on = { CAPITALIZE(DE-ARTICLE($target, "nominative")) } { DE-NAME($target, "nominative", "weak") } schaltet sich ein.
gun-toggle-off = { CAPITALIZE(DE-ARTICLE($target, "nominative")) } { DE-NAME($target, "nominative", "weak") } schaltet sich aus.
gun-not-anchored = { CAPITALIZE(DE-ARTICLE($target, "nominative")) } { DE-NAME($target, "nominative", "weak") } ist nicht am Boden verankert!
gun-network-ammo-examine = Der ausgewählte Projektiltyp ist [color=yellow]{$ammo}[/color].

gun-magazine-no-magazine = Kein Magazin!
