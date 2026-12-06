vape-component-vape-success = Du hast an der E-Zigarette gezogen.
vape-component-vape-success-forced = { PROPER($user) ->
    [true] { $user }
   *[false] { CAPITALIZE(DE-ARTICLE($user, "nominative")) } { DE-NAME($user, "nominative", "weak") }
    } { ATTRIB($user, "number") ->
    [plural] haben
   *[other] hat
    } dich gezwungen, an der E-Zigarette zu ziehen.
vape-component-vape-success-user-forced = Du hast { PROPER($target) ->
    [true] { $target }
   *[false] { DE-ARTICLE($target, "accusative") } { DE-NAME($target, "accusative", "weak") }
    } dazu gezwungen, an der E-Zigarette zu ziehen.
vape-component-try-use-vape-forced = { PROPER($user) ->
    [true] { $user }
   *[false] { CAPITALIZE(DE-ARTICLE($user, "nominative")) } { DE-NAME($user, "nominative", "weak") }
    } { ATTRIB($user, "number") ->
    [plural] versuchen
   *[other] versucht
    }, dich dazu zu bringen, an der E-Zigarette zu ziehen.
vape-component-try-use-vape-forced-user = Du versuchst, { PROPER($target) ->
    [true] { $target }
   *[false] { DE-ARTICLE($target, "accusative") } { DE-NAME($target, "accusative", "weak") }
    } dazu zu bringen, an der E-Zigarette zu ziehen.
vape-component-try-use-vape = Du versuchst, an der E-Zigarette zu ziehen.
vape-component-vape-empty = Die E-Zigarette ist leer!

vape-component-verb-text = Ziehen
vape-component-verb-description-enabled = An { DE-ARTICLE($item, "dative") } { DE-NAME($item, "dative", "weak") } ziehen.
vape-component-verb-description-empty = { CAPITALIZE(THE($item)) } ist leer!
