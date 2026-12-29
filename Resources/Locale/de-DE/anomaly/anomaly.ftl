anomaly-component-contact-damage = Die Anomalie versengt deine Haut!

anomaly-vessel-component-anomaly-assigned = Die Anomalie wurde dem Gefäß zugeordnet.
anomaly-vessel-component-not-assigned = Dieses Gefäß ist keiner Anomalie zugeordnet. Versuche, einen Scanner daran zu verwenden.
anomaly-vessel-component-assigned = Dieses Gefäß ist derzeit einer Anomalie zugeordnet.

anomaly-particles-delta = Delta-Partikel
anomaly-particles-epsilon = Epsilon-Partikel
anomaly-particles-zeta = Zeta-Partikel
anomaly-particles-omega = Omega-Partikel
anomaly-particles-sigma = Sigma-Partikel

anomaly-scanner-component-scan-complete = Scan abgeschlossen!

anomaly-scanner-ui-title = Anomaliescanner
anomaly-scanner-no-anomaly = Derzeit ist keine Anomalie erfasst.
anomaly-scanner-severity-percentage = Intensität: [color=gray]{$percent}[/color]
anomaly-scanner-severity-percentage-unknown = Intensität: [color=red]FEHLER[/color]
anomaly-scanner-stability-low = Stabilität: [color=gold]Abnehmend[/color]
anomaly-scanner-stability-medium = Stabilität: [color=forestgreen]Stabil[/color]
anomaly-scanner-stability-high = Stabilität: [color=crimson]Zunehmend[/color]
anomaly-scanner-stability-unknown = Stabilität: [color=red]FEHLER[/color]
anomaly-scanner-point-output = Punkteertrag: [color=gray]{$point}[/color]
anomaly-scanner-point-output-unknown = Punkteertrag: [color=red]FEHLER[/color]
anomaly-scanner-particle-readout = Analyse der Partikelreaktionen:
anomaly-scanner-particle-danger = - [color=crimson]Gefahrenpartikel:[/color] {$type}
anomaly-scanner-particle-unstable = - [color=plum]Instabilitätspartikel:[/color] {$type}
anomaly-scanner-particle-containment = - [color=goldenrod]Eindämmungspartikel:[/color] {$type}
anomaly-scanner-particle-transformation = - [color=#6b75fa]Umwandlungspartikel:[/color] {$type}
anomaly-scanner-particle-danger-unknown = - [color=crimson]Gefahrenpartikel:[/color] [color=red]FEHLER[/color]
anomaly-scanner-particle-unstable-unknown = - [color=plum]Instabilitätspartikel:[/color] [color=red]FEHLER[/color]
anomaly-scanner-particle-containment-unknown = - [color=goldenrod]Eindämmungspartikel:[/color] [color=red]FEHLER[/color]
anomaly-scanner-particle-transformation-unknown = - [color=#6b75fa]Umwandlungspartikel:[/color] [color=red]FEHLER[/color]
anomaly-scanner-pulse-timer = Zeit bis zum nächsten Puls: [color=gray]{$time}[/color]
anomaly-scanner-doafter-examine = { DE-GENDER($user) ->
    [male] Er
    [masculine] Er
    [female] Sie
    [feminine] Sie
    [neuter] Es
   *[other] Diese Person
} [color=plum]scannt eine Anomalie[/color].

anomaly-gorilla-core-slot-name = Anomaliekern
anomaly-gorilla-charge-none = Darin befindet sich kein [bold]Anomaliekern[/bold].
anomaly-gorilla-charge-limit = Es {$count ->
    [one]ist
   *[other]sind
} noch [color={$count ->
    [3]green
    [2]yellow
    [1]orange
    [0]red
   *[other]purple
}]{$count} {$count ->
    [one]Ladung
   *[other]Ladungen
}[/color] übrig.
anomaly-gorilla-charge-infinite = Es sind [color=gold]unbegrenzte Ladungen[/color] verfügbar. [italic]Vorerst...[/italic]

anomaly-sync-connected = Die Anomalie wurde erfolgreich gekoppelt
anomaly-sync-disconnected = Die Verbindung zur Anomalie wurde unterbrochen!
anomaly-sync-no-anomaly = Keine Anomalie in Reichweite.
anomaly-sync-examine-connected = Das Gerät ist mit einer Anomalie [color=darkgreen]gekoppelt[/color].
anomaly-sync-examine-not-connected = Das Gerät ist mit keiner Anomalie [color=darkred]gekoppelt[/color].
anomaly-sync-connect-verb-text = Anomalie koppeln
anomaly-sync-connect-verb-message = Eine nahe Anomalie mit { DE-ARTICLE($machine, "dative") } { DE-NAME($machine, "dative", "weak") } koppeln.
anomaly-sync-disconnect-verb-text = Anomalie trennen
anomaly-sync-disconnect-verb-message = Die gekoppelte Anomalie von { DE-ARTICLE($machine, "dative") } { DE-NAME($machine, "dative", "weak") } trennen.

anomaly-generator-ui-title = Anomaliegenerator
anomaly-generator-fuel-display = Brennstoff:
anomaly-generator-cooldown = Abklingzeit: [color=gray]{$time}[/color]
anomaly-generator-no-cooldown = Abklingzeit: [color=gray]Abgelaufen[/color]
anomaly-generator-yes-fire = Status: [color=forestgreen]Bereit[/color]
anomaly-generator-no-fire = Status: [color=crimson]Nicht bereit[/color]
anomaly-generator-generate = Anomalie erzeugen
anomaly-generator-charges = {$charges ->
    [one] {$charges} Ladung
   *[other] {$charges} Ladungen
}
anomaly-generator-announcement = Eine Anomalie wurde erzeugt!


# Hinweis am unteren Fensterrand
anomaly-generator-flavor-left = Die Anomalie kann im Bedienpersonal entstehen.
anomaly-generator-flavor-right = v1.1

anomaly-behavior-unknown = [color=red]FEHLER. Daten nicht lesbar.[/color]

anomaly-behavior-title = Analyse der Verhaltensabweichungen:
anomaly-behavior-point = [color=gold]Die Anomalie erzeugt {$mod}% der üblichen Punkte[/color]

anomaly-behavior-safe = [color=forestgreen]Die Anomalie ist äußerst stabil. Pulse treten nur sehr selten auf.[/color]
anomaly-behavior-slow = [color=forestgreen]Pulse treten deutlich seltener auf.[/color]
anomaly-behavior-light = [color=forestgreen]Die Stärke der Pulse ist deutlich verringert.[/color]
anomaly-behavior-balanced = Keine Verhaltensabweichungen festgestellt.
anomaly-behavior-delayed-force = Pulse treten deutlich seltener auf, sind dafür aber stärker.
anomaly-behavior-rapid = Pulse treten deutlich häufiger auf, sind dafür aber schwächer.
anomaly-behavior-reflect = Eine schützende Hülle wurde festgestellt.
anomaly-behavior-nonsensivity = Eine schwache Reaktion auf Partikel wurde festgestellt.
anomaly-behavior-sensivity = Eine verstärkte Reaktion auf Partikel wurde festgestellt.
anomaly-behavior-invisibility = Eine Verzerrung von Lichtwellen wurde festgestellt.
anomaly-behavior-secret = Störungen festgestellt. Einige Daten sind nicht lesbar
anomaly-behavior-inconstancy = [color=crimson]Wechselhaftes Verhalten festgestellt. Die Partikeltypen können sich mit der Zeit ändern.[/color]
anomaly-behavior-fast = [color=crimson]Pulse treten erheblich häufiger auf.[/color]
anomaly-behavior-strength = [color=crimson]Die Stärke der Pulse ist erheblich erhöht.[/color]
anomaly-behavior-moving = [color=crimson]Instabile Positionsdaten festgestellt.[/color]
anomaly-secret-admin = [color=red](FEHLER)[/color]

anomaly-behavior-critical-instability = [color=crimson]Beim nächsten Puls wird die Anomalie überkritisch! Ändere SOFORT ihr Verhalten![/color]
anomaly-behavior-critical-instability-announcement = Eine Anomalie ist kritisch instabil. Standort: {$location}
