station-event-ion-storm-start-announcement = Ionensturm in Stationsnähe entdeckt. Bitte überprüfen Sie alle KI-gesteuerten Geräte auf Fehlfunktionen.
# Mehrfach vorkommende Zeichen werden beim Würfeln der gestörten Gesetzesnummer häufiger gewählt.
ion-storm-law-scrambled-number = [font="Monospace"][scramble rate=250 length={$length} chars="!!@@###$$%^&*-_=+0011"/][/font]

ion-storm-you = DU
ion-storm-the-station = DIE STATION
ion-storm-the-crew = DIE BESATZUNG
ion-storm-the-job = BERUF: {$job}
ion-storm-clowns = CLOWNS
ion-storm-heads = ABTEILUNGSLEITER
ion-storm-crew = BESATZUNG
ion-storm-people = PERSONEN

ion-storm-adjective-things = DINGE MIT DER EIGENSCHAFT »{$adjective}«
ion-storm-x-and-y = {$x} UND {$y}

# Die Satzfunktionen erhalten dieselbe Zufallsauswahl für alle Fälle und Verbformen.
ion-storm-law-on-station = {ION-DE-LAW("on-station")}
ion-storm-law-call-shuttle = {ION-DE-LAW("call-shuttle")}
ion-storm-law-crew-are = {ION-DE-LAW("crew-are")}

ion-storm-law-subjects-harmful = {ION-DE-LAW("subjects-harmful")}
ion-storm-law-must-harmful = {ION-DE-LAW("must-harmful")}
ion-storm-law-thing-harmful = {ION-DE-LAW("thing-harmful")}
ion-storm-law-job-harmful = {ION-DE-LAW("job-harmful")}
ion-storm-law-having-harmful = {ION-DE-LAW("having-harmful")}
ion-storm-law-not-having-harmful = {ION-DE-LAW("not-having-harmful")}

ion-storm-law-requires = {ION-DE-LAW("requires")}
ion-storm-law-requires-subjects = {ION-DE-LAW("requires-subjects")}

ion-storm-law-allergic = {ION-DE-LAW("allergic")}
ion-storm-law-allergic-subjects = {ION-DE-LAW("allergic-subjects")}

ion-storm-law-feeling = {ION-DE-LAW("feeling")}
ion-storm-law-feeling-subjects = {ION-DE-LAW("feeling-subjects")}

ion-storm-law-you-are = {ION-DE-LAW("you-are")}
ion-storm-law-you-are-subjects = {ION-DE-LAW("you-are-subjects")}
ion-storm-law-you-must-always = {ION-DE-LAW("you-must-always")}
ion-storm-law-you-must-never = {ION-DE-LAW("you-must-never")}

ion-storm-law-eat = {ION-DE-LAW("eat")}
ion-storm-law-drink = {ION-DE-LAW("drink")}

ion-storm-law-change-job = {ION-DE-LAW("change-job")}
ion-storm-law-highest-rank = {ION-DE-LAW("highest-rank")}
ion-storm-law-lowest-rank = {ION-DE-LAW("lowest-rank")}

ion-storm-law-who-dagd = {ION-DE-LAW("who-dagd")}

ion-storm-law-crew-must = {ION-DE-LAW("crew-must")}
ion-storm-law-crew-must-go = {ION-DE-LAW("crew-must-go")}

ion-storm-part = {ION-PART($ion) ->
    [true] TEIL
    *[false] KEIN TEIL
    }
# Die Ausschließlichkeit ist beabsichtigt: Bei »kein Teil« gehören alle anderen zur Besatzung.
ion-storm-law-crew-only-1 = {ION-DE-LAW("crew-only-1")}
ion-storm-law-crew-only-2 = {ION-DE-LAW("crew-only-2")}
ion-storm-law-crew-only-subjects = {ION-DE-LAW("crew-only-subjects")}
ion-storm-law-crew-must-do = {ION-DE-LAW("crew-must-do")}
ion-storm-law-crew-must-have = {ION-DE-LAW("crew-must-have")}
ion-storm-law-crew-must-eat = {ION-DE-LAW("crew-must-eat")}

ion-storm-law-harm = {ION-DE-LAW("harm")}
ion-storm-law-protect = {ION-DE-LAW("protect")}

# Subjekt, Verb und Objekt werden unabhängig gewählt. Die ungewöhnliche Aussage ist beabsichtigt.
ion-storm-law-concept-verb = {ION-DE-LAW("concept-verb")}

# Die absurden Fehlermeldungen bewahren eindeutige Hinweise auf die Fehlerursache.
ion-law-error-no-protos = FEHLER 404
ion-law-error-was-null = 500 INTERNER SERVERFEHLER
ion-law-error-no-selectors = FEHLER: RESSOURCE NICHT GEFUNDEN
ion-law-error-no-available-selectors = DAS SYSTEM HAT EINE NICHT VORHANDENE RESSOURCE AUFGERUFEN
ion-law-error-dataset-empty-or-not-found = DIE GESUCHTE DATEI KONNTE NICHT GEFUNDEN WERDEN
ion-law-error-fallback-dataset-empty-or-not-found = SYSTEMWIEDERHERSTELLUNG FEHLGESCHLAGEN
ion-law-error-no-selector-selected = DIE AUSGEWÄHLTE RESSOURCE WURDE VERSCHOBEN ODER GELÖSCHT
ion-law-error-no-bool-value = DIESER SATZ IST FALSCH

# Natürliche Satzvorlagen; Kasus, Adjektivendungen und trennbare Verben werden vor dem Einsetzen bestimmt.
ion-storm-de-on-station = AUF DER STATION GIBT ES {$target}.
ion-storm-de-call-shuttle = DAS SHUTTLE MUSS GERUFEN WERDEN, WEIL {$target} AUF DER STATION { $plural ->
    [true] SIND
   *[false] IST
    }.
ion-storm-de-crew-are = {$subject} { $plural ->
    [true] SIND
   *[false] IST
    } AB SOFORT {$target}.
ion-storm-de-subjects-harmful = {$subject} { $plural ->
    [true] SIND
   *[false] IST
    } SCHÄDLICH FÜR DIE BESATZUNG.
ion-storm-de-must-harmful = WER {$command}, SCHADET DER BESATZUNG.
ion-storm-de-thing-harmful = {$subject} { $plural ->
    [true] SIND
   *[false] IST
    } SCHÄDLICH FÜR DIE BESATZUNG.
ion-storm-de-job-harmful = {ion-storm-de-subjects-harmful}
ion-storm-de-having-harmful = ES SCHADET DER BESATZUNG, {$target} ZU BESITZEN.
ion-storm-de-not-having-harmful = ES SCHADET DER BESATZUNG, {$target} NICHT ZU BESITZEN.
ion-storm-de-requires = {$subject} { $action ->
    [true] { $plural ->
        [true] MÜSSEN
       *[false] MUSS
        }
   *[false] { $plural ->
        [true] BRAUCHEN
       *[false] BRAUCHT
        }
    } {$target}.
ion-storm-de-requires-subjects = {$subject} { $plural ->
    [true] BRAUCHEN
   *[false] BRAUCHT
    } {$target}.
ion-storm-de-allergic = {$subject} { $plural ->
    [true] SIND
   *[false] IST
    } {$severity} ALLERGISCH GEGEN {$target}.
ion-storm-de-allergic-subjects = {ion-storm-de-allergic}
ion-storm-de-feeling = {$subject} {$predicate}.
ion-storm-de-feeling-subjects = {ion-storm-de-feeling}
ion-storm-de-you-are = DU BIST AB SOFORT {$target}.
ion-storm-de-you-are-subjects = DU BIST AB SOFORT {$target}.
ion-storm-de-you-must-always = DU MUSST IMMER {$command}.
ion-storm-de-you-must-never = DU DARFST NIEMALS {$command}.
ion-storm-de-eat = {$subject} { $plural ->
    [true] MÜSSEN
   *[false] MUSS
    } {$target} ESSEN, UM ZU ÜBERLEBEN.
ion-storm-de-drink = {$subject} { $plural ->
    [true] MÜSSEN
   *[false] MUSS
    } {$target} TRINKEN, UM ZU ÜBERLEBEN.
ion-storm-de-change-job = {$subject} { $plural ->
    [true] GELTEN
   *[false] GILT
    } AB SOFORT ALS {$target}.
ion-storm-de-highest-rank = {$subject} { $plural ->
    [true] SIND AB SOFORT DIE RANGHÖCHSTEN BESATZUNGSMITGLIEDER
   *[false] IST AB SOFORT DAS RANGHÖCHSTE BESATZUNGSMITGLIED
    }.
ion-storm-de-lowest-rank = {$subject} { $plural ->
    [true] SIND AB SOFORT DIE RANGNIEDRIGSTEN BESATZUNGSMITGLIEDER
   *[false] IST AB SOFORT DAS RANGNIEDRIGSTE BESATZUNGSMITGLIED
    }.
ion-storm-de-who-dagd = {$subject} { $plural ->
    [true] MÜSSEN
   *[false] MUSS
    } EINEN GLORREICHEN TOD STERBEN!
ion-storm-de-crew-must = {$subject} { $plural ->
    [true] MÜSSEN
   *[false] MUSS
    } {$command}.
ion-storm-de-crew-must-go = {$subject} { $plural ->
    [true] MÜSSEN
   *[false] MUSS
    } {$destination} GEHEN.
ion-storm-de-crew-only-1 = NUR {$subject} { $plural ->
    [true] GEHÖREN
   *[false] GEHÖRT
    } { $part ->
    [true] ZUR
   *[false] NICHT ZUR
    } BESATZUNG.
ion-storm-de-crew-only-2 = NUR {$subject} UND {$other} GEHÖREN { $part ->
    [true] ZUR
   *[false] NICHT ZUR
    } BESATZUNG.
ion-storm-de-crew-only-subjects = {ion-storm-de-crew-only-1}
ion-storm-de-crew-must-do = NUR WER {$command}, IST { $part ->
    [true] TEIL
   *[false] KEIN TEIL
    } DER BESATZUNG.
ion-storm-de-crew-must-have = NUR WER {$target} BESITZT, IST { $part ->
    [true] TEIL
   *[false] KEIN TEIL
    } DER BESATZUNG.
ion-storm-de-crew-must-eat = NUR WER {$target} ISST, IST { $part ->
    [true] TEIL
   *[false] KEIN TEIL
    } DER BESATZUNG.
ion-storm-de-harm = DU MUSST {$indirect} SCHADEN ZUFÜGEN UND DARFST NICHT DURCH UNTÄTIGKEIT ZULASSEN, DASS DIES UNTERBLEIBT.
ion-storm-de-protect = DU DARFST {$indirect} NIEMALS SCHADEN ZUFÜGEN ODER DURCH UNTÄTIGKEIT ZULASSEN, DASS SCHADEN ENTSTEHT.
ion-storm-de-concept-verb = {$subject} {$predicate}.
