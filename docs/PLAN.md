# rpg-forge — Plan de conception (v0.1)

> Plan validé le 2026-12-01. Les recommandations de la section 12 ont été retenues.
> Cible : Typst **0.15.0**, application web synchronisée avec GitHub, **A4 en PDF**.

---

## 1. Objectifs et périmètre

**rpg-forge** est un package Typst pour mettre en page :
- des **suppléments** de jeu de rôle (aides de jeu, bestiaires, règles maison),
- des **scénarios**,
- la **face MJ** d'écrans de jeu personnalisés.

Le rendu change selon un **thème** (Fantasy, Western, Pirates, Pulp, SF, CyberPunk, SteamPunk…), sans toucher au contenu.

### Ce qui est dans la v0.1
- Le cœur du package, les composants sémantiques essentiels et l'internationalisation (i18n).
- 3 thèmes : `plain` (sobre, sans image, sert de base et convient à une imprimante perso), `fantasy` et `cyberpunk`. Les deux derniers sont volontairement opposés, pour vérifier que le système de thèmes tient la route.
- 2 mises en page : `book` (supplément et scénario) et `gm-screen` (écran du MJ).
- A4 uniquement.

### Ce qui vient plus tard
- Les autres thèmes, les autres formats (A5, US Letter, A3), les fonds perdus et traits de coupe pour l'imprimeur, la couverture et la 4ᵉ de couverture, l'index.

---

## 2. Principes directeurs

1. **Écrire ce que c'est, pas à quoi ça ressemble.** L'auteur écrit `#npc(...)` ou `#read-aloud[...]`, jamais « boîte marron ».
2. **Le thème est une donnée.** Un thème est un dictionnaire de réglages (polices, couleurs, fonds, cadres). Il peut aussi remplacer le rendu de certains composants par ses propres fonctions.
3. **Chaque réglage est surchargeable.** L'utilisateur peut modifier n'importe quel réglage d'un thème sans le copier entièrement (fusion profonde).
4. **Tout le code est en anglais** : noms, variables, commentaires. L'i18n concerne uniquement les **libellés générés** par le template.
5. **Aucun système de jeu imposé.** Les fiches de caractéristiques acceptent des paires clé/valeur libres. Pas de D&D figé.
6. **Mêmes conventions que fancy-cookbook** : arborescence `lib/`, validation des paramètres dans `checks/`, exemples, tests tytanic.

---

## 3. Arborescence proposée

```
rpg-forge/
├── typst.toml
├── README.md · CHANGELOG.md · CONTRIBUTING.md · LICENSE (MIT)
├── lib/
│   ├── main.typ              # point d'entrée : exports publics uniquement
│   ├── utils.typ             # deep-merge, helpers
│   ├── theme/
│   │   ├── state.typ         # theme-state, get-theme(), set-theme()
│   │   ├── merge.typ         # fusion thème de base + surcharges utilisateur
│   │   └── schema.typ        # clés attendues et valeurs par défaut (sert aux checks)
│   ├── themes/
│   │   ├── plain/theme.typ
│   │   ├── fantasy/  (theme.typ + assets/*.svg)
│   │   └── cyberpunk/ (theme.typ + assets/*.svg)
│   ├── components/           # composants sémantiques (section 6)
│   ├── layouts/
│   │   ├── book.typ          # supplément et scénario
│   │   └── gm-screen.typ     # écran du MJ
│   ├── frames/               # moteurs de cadres : stroke, nine-slice, svg, tiling
│   ├── i18n/
│   │   ├── i18n.typ          # repris de fancy-cookbook
│   │   └── translations.typ
│   └── checks/               # validation des paramètres, messages d'erreur clairs
├── template/main.typ         # modèle de départ (typst init)
├── examples/                 # un fichier par fonctionnalité, showcase-* : tous les thèmes
└── tests/                    # tytanic : behavior, visual, i18n, checks
```

---

## 4. Utilisation (API visée)

### Supplément ou scénario
```typst
#import "@preview/rpg-forge:0.1.0": *

#show: book.with(
  theme: themes.fantasy,
  title: "La Crypte du Roi-Liche",
  subtitle: "Scénario pour 3 à 5 aventuriers",
  authors: ("Christophe",),
  lang: "fr",            // sinon text.lang, sinon "en"
  columns: 2,
)

= Introduction
#read-aloud[Une brume glacée monte du cimetière…]

#npc(
  name: "Velka la Grise",
  subtitle: "Nécromancienne",
  stats: (FOR: 8, DEX: 12, INT: 17, PV: 24),
)[/ Traits : Rusée, Lâche][Elle ne combat jamais au corps à corps.]

#random-table(dice: "1d6", title: "Rencontres dans la crypte",
  ("Rats géants", "Squelette errant", "Rien", ...))
```

### Personnaliser un thème
```typst
#show: book.with(
  theme: customize(themes.fantasy, (
    colors: (primary: rgb("#2a4d14")),
    fonts: (heading: ("Uncial Antiqua", "Cinzel")),
  )),
)
```

### Écran du MJ
```typst
#show: gm-screen.with(theme: themes.cyberpunk, panels: 4, lang: "fr")

#panel(columns: 3, rows: 4)[
  #cell(colspan: 2, rowspan: 2, random-table(...))
  #cell(reference-table(title: "Difficultés", ...))
  #cell(rowspan: 2, callout(title: "Combat")[...])
]
#panel(...)[...]
```

---

## 5. Système de thèmes

### Le thème est dans un état global
Le thème actif est stocké dans un `state("rpg-forge-theme")` (comme `language-state` dans fancy-cookbook). Les composants le lisent dans un bloc `context`. L'utilisateur n'a donc pas à le passer à chaque appel.

On peut changer de thème en cours de document (pour une annexe, par exemple) avec `#set-theme(themes.plain)`.

### Structure d'un thème
```typst
#let theme = (
  name: "fantasy",
  fonts: (
    body:    ("IM Fell English", "Libertinus Serif"),   // listes de repli
    heading: ("Cinzel", "Libertinus Serif"),
    display: ("Cinzel Decorative", "Cinzel"),           // titre principal, lettrines
    mono:    ("Courier Prime", "DejaVu Sans Mono"),
  ),
  sizes: (body: 10pt, h1: 22pt, h2: 15pt, h3: 12pt),
  colors: (
    ink: ..., paper: ..., primary: ..., secondary: ...,
    accent: ..., muted: ..., table-stripe: ...,
  ),
  page: (
    background: none,         // image | fonction(page) -> contenu
    margin: (...),
    header: auto, footer: auto,
  ),
  frames: (                   // un « style de cadre » par usage
    callout:    (kind: "nine-slice", assets: ...),
    sidebar:    (kind: "stroke", stroke: ..., radius: ...),
    read-aloud: (kind: "svg", ...),
  ),
  ornaments: (separator: ..., heading-deco: ..., drop-cap: true),
  components: (:),            // remplacements facultatifs : (npc: (args) => …)
)
```

### Comment un composant est rendu
1. Si `theme.components` contient une fonction pour ce composant, on l'utilise.
2. Sinon, on utilise le rendu générique, qui se sert de `frames`, `colors` et `fonts`.

Résultat : un thème simple ne contient que des réglages, et un thème riche ne remplace que ce qui doit vraiment changer.

---

## 6. Composants (v0.1)

| Composant | Rôle | Priorité |
|---|---|---|
| `callout(title, kind)` | Encadré générique (règle, conseil, avertissement) | ★★★ |
| `sidebar` | Aparté ou digression, souvent pleine largeur | ★★★ |
| `read-aloud` | Texte à lire aux joueurs | ★★★ |
| `npc` | Fiche de PNJ : nom, sous-titre, blocs de caractéristiques libres, encarts libres | ★★★ |
| `stat-block` | Bloc de caractéristiques générique (créature, véhicule…) | ★★★ |
| `random-table(dice)` | Table aléatoire, plages de dés calculées automatiquement | ★★★ |
| `reference-table` | Tableau de référence stylé (sert aussi aux écrans) | ★★★ |
| Titres `=`, `==`, `===` | Habillés par règles `show` | ★★★ |
| `location` | Lieu numéroté (salle 1, 2…), avec renvoi vers la carte | ★★ |
| `clue` / `handout` | Indice ou document remis aux joueurs | ★★ |
| `timeline` | Chronologie d'événements | ★★ |
| `scene` | Découpage du scénario en scènes ou actes | ★★ |
| `separator`, `drop-cap` | Ornements | ★ |

---

## 7. Mises en page

### `book` (supplément et scénario)
- A4 portrait, 1 ou 2 colonnes (`columns`), titre courant et numéro de page fournis par le thème.
- Page de titre simple en v0.1 (couverture complète plus tard).
- Table des matières en option.
- `columns: 2` avec possibilité de passer un bloc en pleine largeur (`full-width[...]`, via `place(scope: "parent", float: true)`).

### `gm-screen` (écran du MJ)
- **Un volet = une page A4 paysage.** C'est le plus simple à imprimer chez Bureau Vallée puis à coller sur du carton.
- Une option `panels: 3 | 4` contrôle le nombre de pages, avec un avertissement si le nombre de volets ne correspond pas.
- Chaque volet est une grille `panel(columns, rows)` dont les cellules `cell(colspan, rowspan)` contiennent n'importe quel composant.
- Pas de réduction automatique du texte en v0.1. En revanche, un **mode debug** (`debug: true`) dessine la grille et signale les cellules qui débordent (détection via `measure` et `layout`).
- Plus tard : un mode « bande continue » sur A3 avec repères de pliure.

---

## 8. Internationalisation

- On reprend le mécanisme de fancy-cookbook : `language-state`, `translations` (state), `translate(key)` et `update-translation()` pour les surcharges utilisateur.
- La langue est choisie dans cet ordre : le paramètre `lang` du layout, sinon `text.lang`, sinon `"en"`.
- Libellés concernés : `contents`, `npc`, `traits`, `stats`, `location`, `clue`, `handout`, `timeline`, `scene`, `roll`, `result`, `page-numbering`…
- **v0.1 : `en` et `fr`.** Les autres langues sont ajoutées par la communauté ou à la demande (fancy-cookbook en a déjà plusieurs à recopier en partie).
- Le texte de droite à gauche (arabe, hébreu) est à garder en tête : utiliser `start` et `end` plutôt que `left` et `right` dans les composants.

---

## 9. Contraintes et risques identifiés

| Sujet | Risque | Réponse |
|---|---|---|
| **Polices** | Un package Typst ne peut **pas fournir de polices** au compilateur (à revérifier en 0.15). Dans l'application web, il faut que la police existe dans la bibliothèque de l'application ou qu'elle soit déposée dans le projet. | Listes de repli dans chaque thème. Le README liste les polices OFL de chaque thème avec leur lien. Le modèle `template/` prévoit un dossier `fonts/`. |
| **Cadres ornementés** | Pas d'équivalent au `border-image` du CSS pour étirer un cadre. | Moteur « nine-slice » (grille 3×3 : coins fixes, bords répétés avec `tiling`). Prototype prioritaire, c'est le point le plus risqué. |
| **Images de fond** | Poids du PDF et droits d'auteur. | Assets en SVG faits main ou générés, sous licence compatible MIT. Les textures matricielles seront compressées et optionnelles. |
| **Débordement dans les écrans** | Typst ne réduit pas le texte pour qu'il tienne dans une case. | Mode debug, puis plus tard une option `fit` expérimentale. |
| **Impression** | Les couleurs écran (RVB) ne sont pas les couleurs imprimées (CMJN). | v0.1 en RVB. Plus tard, une option `print: true` (fonds atténués, fonds perdus de 3 mm). |
| **Texte autour des images** | Pas natif dans Typst. | Hors v0.1. Le package `wrap-it` pourra servir si besoin. |

---

## 10. Tests

Mêmes conventions que fancy-cookbook, avec **tytanic** :
- `tests/behavior` : fusion des thèmes, choix de la langue, plages de dés de `random-table`.
- `tests/checks` : erreurs claires pour les paramètres invalides.
- `tests/visual` : un rendu de référence par composant et par thème (72 ppi).
- `tests/examples` : chaque fichier de `examples/` doit compiler.

---

## 11. Jalons

1. **M0 — Squelette** : `typst.toml`, arborescence, i18n (en/fr), état du thème, fonction de fusion, thème `plain`, layout `book` minimal. ✅
2. **M1 — Composants ★★★** dans le thème `plain`, avec leurs tests. ✅
3. **M2 — Prototype des cadres** (nine-slice et SVG) puis thème `fantasy`. ✅
4. **M3 — Thème `cyberpunk`**, pour vérifier que l'abstraction tient avec un style opposé. ✅
5. **M4 — Layout `gm-screen`** et mode debug. ✅
6. **M5 — Composants ★★**, README, modèle de départ, exemples ✅. Reste : vignette du modèle et tag v0.1.0.
7. Ensuite : autres thèmes, formats, options pour l'imprimeur, publication sur Typst Universe.

---

## 12. Décisions (validées)

1. Personnalisation : `customize(theme, overrides)`.
2. Écran : un volet par page A4 paysage.
3. Fiches de caractéristiques entièrement libres, sans préréglage par système.
4. Assets : uniquement du vectoriel produit pour le projet.
5. Liste de composants : celle de la section 6, à compléter au fil de l'eau.
