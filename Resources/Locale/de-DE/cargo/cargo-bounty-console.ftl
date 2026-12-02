bounty-console-menu-title = Lieferauftragskonsole
bounty-console-label-button-text = Etikett drucken
bounty-console-skip-button-text = Überspringen
bounty-console-time-label = Zeit: [color=orange]{$time}[/color]
bounty-console-reward-label = Vergütung: [color=limegreen]${$reward}[/color]
bounty-console-manifest-label = Frachtliste: [color=orange]{$item}[/color]
bounty-console-manifest-entry =
    { $amount ->
        [1] {$item}
        *[other] {$item} x{$amount}
    }
bounty-console-manifest-reward = Vergütung: ${$reward}
bounty-console-description-label = [color=gray]{$description}[/color]
bounty-console-id-label = ID#{$id}

bounty-console-flavor-left = Lieferaufträge von örtlichen Händlern ohne Skrupel.
bounty-console-flavor-right = v1.4

bounty-manifest-header = [font size=14][bold]Offizielle Frachtliste zum Lieferauftrag[/bold] (ID#{$id})[/font]
bounty-manifest-list-start = Frachtliste:

bounty-console-tab-available-label = Verfügbar
bounty-console-tab-history-label = Verlauf
bounty-console-history-empty-label = Keine bisherigen Lieferaufträge gefunden
bounty-console-history-notice-completed-label = [color=limegreen]Erfüllt[/color]
bounty-console-history-notice-skipped-label = [color=red]Übersprungen[/color] von {$id}

bounty-console-claim-button-text = Übernehmen
bounty-console-claimed-by-none = Niemandem
bounty-console-claimed-by-unknown = Unbekannt
bounty-console-claimed-by-label = Übernommen von: {$claimers}
bounty-console-status-label = Status: {$status ->
        [OnShuttle] [color=limegreen]Auf dem Shuttle[/color]
        [Waiting] Ausstehend
        [Undelivered] [color=orange]Nicht ausgeliefert[/color]
        *[other] {$status}
    }
bounty-console-status = {$status ->
        [OnShuttle] Auf dem Shuttle
        [Waiting] Ausstehend
        [Undelivered] Nicht ausgeliefert
        *[other] {$status}
    }
bounty-console-status-tooltip = {$status ->
        [OnShuttle] Die Waren für diesen Auftrag liegen auf dem Shuttle und können zur Handelsstation geliefert werden.
        [Waiting] Dieser Auftrag wartet auf seine Erfüllung.
        [Undelivered] Die Waren für diesen Auftrag wurden noch nicht zur Auslieferung abgeschickt.
        *[other] {$status}
    }
