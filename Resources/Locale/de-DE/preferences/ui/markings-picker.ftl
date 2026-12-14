markings-search = Suchen
markings-selection = { $selectable ->
    [0] Du kannst keine weiteren Merkmale auswählen.
    [one] Du kannst noch ein Merkmal auswählen.
   *[other] Du kannst noch { $selectable } weitere Merkmale auswählen.
}
markings-limits = { $required ->
    [true] { $count ->
        [-1] Wähle mindestens ein Merkmal aus.
        [0] Du musst ein Merkmal auswählen, aber es stehen keine zur Verfügung. Das ist ein Fehler.
        [one] Wähle ein Merkmal aus.
       *[other] Wähle mindestens ein und höchstens {$count} Merkmale aus. { markings-selection }
    }
   *[false] { $count ->
        [-1] Du kannst beliebig viele Merkmale auswählen.
        [0] Du kannst keine Merkmale auswählen.
        [one] Wähle höchstens ein Merkmal aus.
       *[other] Wähle höchstens {$count} Merkmale aus. { markings-selection }
    }
}
markings-reorder = Reihenfolge der Merkmale ändern

humanoid-marking-modifier-respect-limits = Anzahlbegrenzungen beachten
humanoid-marking-modifier-respect-group-sex = Einschränkungen für Gruppe und Körper beachten
humanoid-marking-modifier-base-layers = Basisebenen
humanoid-marking-modifier-enable = Aktivieren
humanoid-marking-modifier-prototype-id = Prototyp-ID:

# Kategorien

markings-organ-Torso = Oberkörper
markings-organ-Head = Kopf
markings-organ-ArmLeft = Linker Arm
markings-organ-ArmRight = Rechter Arm
markings-organ-HandRight = Rechte Hand
markings-organ-HandLeft = Linke Hand
markings-organ-LegLeft = Linkes Bein
markings-organ-LegRight = Rechtes Bein
markings-organ-FootLeft = Linker Fuß
markings-organ-FootRight = Rechter Fuß
markings-organ-Eyes = Augen

markings-layer-Special = Besonderheiten
markings-layer-Tail = Schwanz
markings-layer-Tail-Moth = Flügel
markings-layer-Hair = Haare
markings-layer-FacialHair = Bart
markings-layer-UndergarmentTop = Unterhemd
markings-layer-UndergarmentBottom = Unterhose
markings-layer-Chest = Brust
markings-layer-Head = Kopf
markings-layer-Snout = Schnauze
markings-layer-SnoutCover = Schnauzenbedeckung
markings-layer-HeadSide = Kopfseiten
markings-layer-HeadTop = Oberkopf
markings-layer-Eyes = Augen
markings-layer-RArm = Rechter Arm
markings-layer-LArm = Linker Arm
markings-layer-RHand = Rechte Hand
markings-layer-LHand = Linke Hand
markings-layer-RLeg = Rechtes Bein
markings-layer-LLeg = Linkes Bein
markings-layer-RFoot = Rechter Fuß
markings-layer-LFoot = Linker Fuß
markings-layer-Overlay = Überlagerung
markings-layer-TailOverlay = Schwanzüberlagerung

markings-layer-OverEyes = Über den Augen
