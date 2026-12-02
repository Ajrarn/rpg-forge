// translate uses the current language, falls back to English, then to the key.
#import "/lib/i18n/i18n.typ": translate, set-language, update-translation

#set-language("fr")
#context assert.eq(translate("npc"), "PNJ")

#update-translation((fr: (npc: "Personnage non joueur"), xx: (npc: "Custom")))
#context assert.eq(translate("npc"), "Personnage non joueur")

#set-language("xx")
#context assert.eq(translate("npc"), "Custom")
#context assert.eq(translate("clue"), "Clue")

#set-language("de")
#context assert.eq(translate("contents"), "Contents")
#context assert.eq(translate("unknown-key"), "unknown-key")
