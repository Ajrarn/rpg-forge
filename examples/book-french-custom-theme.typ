#import "@preview/rpg-forge:1.0.0": *

// A French book with a customised plain theme and a custom label.
#show: book.with(
  theme: customize(themes.plain, (
    colors: (primary: rgb("#2a4d14"), secondary: rgb("#5c7a3a")),
    ornaments: (heading-rule: false),
  )),
  title: "La Crypte du Roi-Liche",
  subtitle: "Scénario pour 3 à 5 aventuriers",
  authors: ("Christophe", "Ses joueurs"),
  lang: "fr",
  custom-i18n: (fr: (contents: "Table des matières")),
  columns: 2,
  toc: true,
)

= Introduction
#lorem(150)

== Ce que savent les personnages
#lorem(120)

#full-width(rect(width: 100%, height: 4cm, fill: luma(92%))[Plan de la crypte (pleine largeur)])

= La crypte
=== Salle 1 — L'ossuaire
#lorem(250)
