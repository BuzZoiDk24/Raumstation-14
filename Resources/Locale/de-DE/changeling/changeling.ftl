# antag selection
roles-antag-changeling-name = Changeling
roles-antag-changeling-objective = Nutze Gestaltwandlung und Mutationen, um dich unter die Besatzung zu mischen und unbemerkt Besatzungsmitglieder zu verschlingen.

# devour
changeling-devour-attempt-failed-cannot-devour = Das können wir nicht verschlingen!
changeling-devour-attempt-failed-already-devoured = Diesen Körper haben wir bereits verschlungen!
changeling-devour-attempt-failed-devoured-recently = Dieser Körper ist zu stark verstümmelt, um ihn zu verschlingen!
changeling-devour-attempt-failed-not-dead = Dieser Körper lebt noch! Wir können ihn nicht lebendig verschlingen!
changeling-devour-attempt-failed-rotting = Diese Leiche enthält nur noch verrottete Biomasse.
changeling-devour-attempt-failed-protected = Die Biomasse dieses Opfers ist durch eine Rüstung geschützt!
changeling-devour-attempt-failed-no-space = Wir können uns keine weiteren Tarnidentitäten merken!

changeling-devour-begin-windup-self = Unser unheimliches Maul öffnet sich mit übernatürlichem Hunger.
changeling-devour-begin-windup-others = Das unheimliche Maul von { DE-NAME($user, "nominative", "weak") } öffnet sich mit übernatürlichem Hunger.
changeling-devour-begin-consume-self = Unser unheimliches Maul gräbt sich tief in sein Opfer.
changeling-devour-begin-consume-others = Das unheimliche Maul von { DE-NAME($user, "nominative", "weak") } gräbt sich tief in sein Opfer.
changeling-devour-consume-complete-self = { $slotsLeft ->
    [1] Biomasse verschlungen. Wir müssen gespeicherte Identitäten vergessen, bevor wir weitere aufnehmen können.
   *[other] Unser unheimliches Maul zieht sich zurück. Die Biomasse ist verschlungen.
    }
changeling-devour-consume-complete-others = Das unheimliche Maul von { DE-NAME($user, "nominative", "weak") } zieht sich zurück.

changeling-devour-doafter-windup = [color=red]Das Gesicht von { DE-NAME($user, "nominative", "weak") } reißt auf. Gleich beginnt das Festmahl![/color]
changeling-devour-doafter = [color=red]{ DE-NAME($user, "nominative", "weak") } reißt das Fleisch von { DE-NAME($target, "nominative", "weak") } auf![/color]

# transformation
changeling-transform-attempt-self = Unsere Knochen brechen, unsere Muskeln reißen. Unser Fleisch nimmt eine andere Gestalt an.
changeling-transform-attempt-others = Die Knochen von { DE-NAME($user, "nominative", "weak") } brechen, Muskeln reißen. Der Körper nimmt eine andere Gestalt an.

changeling-transform-doafter = [color=red]Die Haut von { DE-NAME($user, "nominative", "weak") } schmilzt und nimmt eine andere Form an.[/color]

# transformation BUI
changeling-transform-bui-select-entity = {$entity}
changeling-transform-bui-drop-identity-menu = Vergiss eine durch Verschlingen aufgenommene Identität.
changeling-transform-bui-drop-identity-entity = {$entity} vergessen
changeling-transform-bui-drop-identity-entity-popup = Wir haben {$entity} aus unserem Gedächtnis gelöscht.
changeling-transform-bui-drop-identity-cannot-drop = Wir können unsere derzeitige Identität nicht vergessen.

# voice mimicry
changeling-voice-mimic-window-title = Stimmenimitation

# flesh clothing
changeling-flesh-clothing-removed-popop = {CAPITALIZE(THE($item))} zerfällt in fleischige Überreste!
changeling-flesh-clothing-examine-wearer = [color=crimson]Dieser Gegenstand ist ein getarnter Teil unseres Körpers. Er verschwindet, wenn wir ihn ablegen![/color]
changeling-flesh-clothing-alert-name = Fleischkleidung
changeling-flesh-clothing-alert-desc = Zeigt an, ob die Verwandlung der Kleidung aktiv ist. Zum Umschalten anklicken.

# biodegrade
changeling-biodegrade-used-popup = { DE-NAME($user, "nominative", "weak") } erbricht Säure auf { DE-ARTICLE($restraint, "accusative") } { DE-NAME($restraint, "accusative", "weak") }!
changeling-biodegrade-used-popup-self = Wir erbrechen Säure auf { DE-ARTICLE($restraint, "accusative") } { DE-NAME($restraint, "accusative", "weak") }!

# last resort
changeling-takeover-not-dead = Dieser Körper lebt noch! Wir können ihn nicht lebendig übernehmen.
changeling-takeover-is-changeling = Dieser Körper wehrt unseren Übernahmeversuch ab!
changeling-takeover-start-others = { DE-NAME($user, "nominative", "weak") } beginnt, in die Leiche hineinzukriechen!
changeling-takeover-doafter = [color=red]{ DE-NAME($user, "nominative", "weak") } kriecht in den Körper von { DE-NAME($target, "nominative", "weak") }![/color]

# stings
changeling-sting-success = Wir stechen { DE-ARTICLE($target, "accusative") } { DE-NAME($target, "accusative", "weak") } unbemerkt!

# mindshield
changeling-fake-mindshield-enabled = Wir senden vorgetäuschte Gedankenschildsignale aus.
changeling-fake-mindshield-disabled = Wir senden keine vorgetäuschten Gedankenschildsignale mehr aus.

# chemicals
changeling-not-enough-chemicals = Wir haben nicht genug Chemikalien.

# other
changeling-action-fail-generic = Das können wir gerade nicht tun.
changeling-paused-map-name = Speicherbereich für Changeling-Identitäten
changeling-cocoon-success = Wir schließen { DE-ARTICLE($target, "accusative") } { DE-NAME($target, "accusative", "weak") } in ein Fleischgrab ein.
changeling-cocoon-doafter = [color=red]{ DE-NAME($user, "nominative", "weak") } umhüllt { DE-ARTICLE($target, "accusative") } { DE-NAME($target, "accusative", "weak") } mit einer fleischigen Masse![/color]

changeling-sting-hemotoxin = Du spürst einen stechenden Schmerz in der Brust!

changeling-horror-alert-time-name = Verbleibende Zeit
changeling-horror-alert-time-desc = Sobald dieser Zähler 0 erreicht, sind unsere Kräfte erschöpft.
changeling-horror-force-transform-self = Unsere Kräfte sind erschöpft. Wir können diese Form nicht länger aufrechterhalten.
changeling-horror-force-transform-others = Das Fleisch von { DE-NAME($user, "nominative", "weak") } schrumpft rasch zusammen und stirbt ab.
changeling-horror-transform-fail = Wir haben nicht genug DNA gespeichert, um unsere wahre Gestalt zu offenbaren.

changeling-fleshtomb-not-dead = Wir können nur eine Leiche einhüllen.
changeling-rapid-recovery-dead = Wir sind nicht stark genug.
changeling-rapid-recovery-in-horror-form = Unsere Gestalt heilt bereits sehr schnell.
changeling-rapid-recovery-doafter = [color=red]Das Fleisch von { DE-NAME($user, "nominative", "weak") } windet sich und zuckt![/color]

changeling-adaptive-camouflage-in-horror-form = Wir haben es nicht nötig, uns zu verstecken!

changeling-action-fail-on-fire = Das können wir nicht tun, solange wir brennen!
