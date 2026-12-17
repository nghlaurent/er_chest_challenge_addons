# ER Chest Challenge — Addons

[🇬🇧 Read in English](README.md)

Un ensemble de mods complémentaires pour **ELDEN RING — Chest Challenge**, créé par [Zoodle](https://www.twitch.tv/zoodle). Ce pack combine des restrictions de butin, des marqueurs sur la carte du jeu et un overlay de suivi personnalisable. Les trois composants peuvent être chargés séparément ou ensemble pour profiter d'une expérience Chest Challenge complète.

## Contenu

| Composant | Version | Fonctionnalité |
| --- | :---: | --- |
| ER Chest Challenge | V4.20.0 | Applique les restrictions de butin du challenge et modifie l'équipement de départ de l'Indigent |
| ER Chest Markers — Sully / Zoodle | V1.3.4 | Affiche l'emplacement des coffres et des boss sur la carte du jeu. Choisir une seule variante |
| ER Overlay | V1.5.0 (modifiée) | Affiche la progression, le temps de jeu, les tentatives, le record personnel et les listes par région |
| Weapon Tracker | — | 	Vérifie si la seed contient une arme ou un autre équipement répertorié dans une sélection de coffres de début de partie |

## 1. ER Chest Challenge

L'objectif est d'obtenir son équipement et son butin principalement dans les coffres au lieu de ramasser les objets habituels au sol ou les récompenses d'ennemis. La DLL applique automatiquement les restrictions liées à la provenance du butin ; les marqueurs et l'overlay ne font pas appliquer ces règles.

### Démarrer une partie

- Créer un **nouvel Indigent** : le mod retire ses armes de départ et lui fournit **99 Clés-lames de pierre** à la création du personnage.
- Les autres classes et les personnages existants ne sont pas modifiés par ce patch d'équipement de départ.
- La DLL fournie n'a pas besoin d'un `regulation.bin` supplémentaire pour appliquer ces modifications de départ.

### Règles du challenge

| Autorisé / conservé | Bloqué |
| --- | --- |
| Coffres classiques et coffres des caravanes | Objets au sol et butin sur les cadavres |
| Achats auprès des marchands | Récompenses d'objets ordinaires des boss et PNJ |
| Fabrication d'objets et Quick Upgrade | Butin des ennemis |
| Torrent, fioles et améliorations des fioles | Récolte de matériaux naturels |
| Bénédictions de Fia et Grandes Runes restaurées | Butin des crânes, pousses et statues destructibles |

Le challenge est centré sur les coffres, mais ne bloque pas systématiquement toutes les acquisitions hors coffre : les provenances inconnues peuvent être autorisées. Les boss vaincus comptent toujours dans la progression, même lorsque leurs récompenses d'objets ordinaires sont bloquées.

## 2. ER Chest Markers

Un complément à la carte du jeu, dérivé de Map for Goblins et recentré sur les coffres physiques et les rencontres de boss.

- **210 coffres suivis**, dont les coffres manquables (« Missable ») et les entrées identifiées comme coffres de la Tarnished Edition dans les tables fournies.
- **207 rencontres de boss suivies** (165 entrées du jeu de base et 42 du DLC).
- Trois catégories de marqueurs de coffres : classiques, manquables et Tarnished Edition.
- L’icône originale à côté de « Carte » est conservée.
- Les marqueurs disparaissent lorsque le coffre correspondant est récupéré ou le boss vaincu.
- Les noms et les infobulles permettent d'identifier les cibles ; les marqueurs ne révèlent pas le contenu des coffres.
- Deux variantes de DLL sont proposées : **Sully** et **Zoodle**. Ne charger qu'une seule des deux. Il s’agit de variantes de nommage pour le même challenge. L’archive ne documente pas précisément les différences de nommage entre les deux.

### Configuration des marqueurs

Modifier [`mods/er_chest_markers.ini`](mods/er_chest_markers.ini), situé à côté de la DLL de marqueurs choisie :

```ini
[Markers]
show_chests = true
show_bosses = true
```

| `show_chests` | `show_bosses` | Résultat |
| :---: | :---: | --- |
| `true` | `true` | Coffres et boss |
| `true` | `false` | Coffres uniquement |
| `false` | `true` | Boss uniquement |
| `false` | `false` | Aucune catégorie |

Redémarrer le jeu après toute modification du fichier INI. Les deux catégories sont activées par défaut.

## 3. ER Overlay

ER Overlay inclus dans ce pack est une **version modifiée de [ER Dynamic Overlay v1.5.0](https://github.com/Sully-/ER_DynamicOverlay/tree/main)**, développé à l’origine par [Sully](https://www.twitch.tv/sully2v) et adapté pour ER Chest Challenge. Il ne s’agit pas de la version originale non modifiée.

L'overlay inclus propose un HUD dédié au Chest Challenge et des listes par région, grâce aux tables anglaises et françaises fournies. Il permet de suivre une partie en jouant ou en streamant.

### Indicateurs du HUD

| Indicateur | Description |
| --- | --- |
| IGT | Temps de jeu (In-Game Time) |
| Tentatives | Nombre de tentatives suivies par le mode Challenge |
| Coffres | Progression des coffres/checks, avec affichage du maximum |
| Boss | Progression des boss vaincus, avec affichage du maximum |
| PB | Record personnel : plus grand nombre de boss vaincus dans la limite de morts configurée |

Par défaut, le mode Challenge utilise une limite de **0 mort**, un PB maximisant le nombre de boss vaincus et un event flag de début de partie `100`. Cette configuration est prévue pour les runs deathless. Elle peut être modifiée dans `er_overlay.toml` et dans le layout sélectionné, indépendamment des restrictions de butin appliquées par la DLL du challenge.

### Raccourcis clavier

| Touche | Action |
| :---: | --- |
| `F6` | Afficher ou masquer le panneau des checks |
| `F7` | Afficher ou masquer la liste des boss |
| `F8` | Changer de section de layout |
| `F9` | Afficher ou masquer l'ensemble de l'overlay |

Le HUD est placé par défaut en haut à droite ; les deux panneaux de suivi sont fermés au démarrage. Les layouts anglais et français fournis définissent actuellement les mêmes indicateurs dans leurs sections minimaliste et étendue.

### Langue et disposition

Modifier [`overlay/er_overlay.toml`](overlay/er_overlay.toml).

HUD anglais (par défaut) et tables anglaises :

```toml
layout_file = "layouts/chest_challenge_EN.toml"
boss_locale = "en"
```

HUD français et tables françaises :

```toml
layout_file = "layouts/chest_challenge_FR.toml"
boss_locale = "fr"
```

Utiliser `boss_locale = "auto"` pour suivre la langue du jeu sur Steam dans les listes de suivi. Le layout du HUD est sélectionné indépendamment avec `layout_file`. Remplacer les paramètres existants plutôt que d'ajouter des clés TOML en double.

Il est également possible de personnaliser l'overlay grâce à `layout_editor.html`, `layouts/template.toml`, `layouts/` et `assets/icons/`. Ouvrir l'éditeur dans un navigateur web pour créer ou adapter les layouts.

Les tables contiennent **210 entrées de coffres** et **207 entrées de boss** dans chaque langue (417 entrées au total pour une langue). Elles indiquent les emplacements et, selon les entrées, les conditions, les récompenses vanilla ou des informations sur les boss. Les récompenses vanilla des tables restent des informations de référence et ne garantissent pas le butin d'une partie randomisée.

## 4. Weapon Tracker

Weapon Tracker est un outil autonome et facultatif destiné aux runs Randomizer. Il permet de vérifier, avant de lancer une partie avec l'Indigent sans arme, si une arme est potentiellement récupérable dans les coffres de début de partie, afin de limiter le risque de devoir affronter des boss à mains nues.

### Fonctionnement

- Analyse les Spoiler Logs (`.txt`) du Randomizer sans modifier le jeu ni la seed.
- Recherche des correspondances entre 409 noms d'équipements prédéfinis et 25 emplacements de coffres en Nécrolimbe, à Voilorage (Stormhill), dans la Péninsule larmoyante et au Bastion de la Table ronde.
- Affiche un résultat `YES` ou `NO` dans la console, sans révéler directement les noms et emplacements détectés.
- Enregistre les lignes correspondantes dans `spoiler_weapon_info.txt` (fichier écrasé à chaque exécution réussie du script).

### Utilisation

1. Générer une seed avec le Randomizer et récupérer son Spoiler Log au format `.txt`.
2. Retirer les anciens Spoiler Logs et tout fichier d'exemple du dossier `input_spoiler_logs/`, puis y copier uniquement celui de la seed actuelle.
3. Depuis le dossier du script, lancer `weapon_tracker.exe`.
4. Lire le résultat affiché avant de décider de conserver ou de régénérer la seed.

| Résultat affiché | Signification |
| --- | --- |
| `Do you have a weapon in Limgrave? YES` | Au moins un équipement répertorié a été détecté dans les coffres sélectionnés. |
| `Do you have a weapon in Limgrave? NO, GO RESET` | Aucune correspondance détectée dans cette sélection. Il est possible de régénérer la seed et de relancer le script. |

> **Attention aux spoilers :** le fichier `spoiler_weapon_info.txt` révèle les équipements détectés et leur emplacement. Pour garder la surprise, se limiter au résultat de la console.

### Liste des armes détectées

| Types | Tracker |
| --- | :---: |
| `Dagues` | ✅ |
| `Épées droites` | ✅ |
| `Espadons` | ✅ |
| `Épées colossales` | ✅ |
| `Épées d'estoc` | ✅ |
| `Épées d'estoc lourdes` | ✅ |
| `Épées courbées` | ✅ |
| `Espadons courbés` | ✅ |
| `Katanas` | ✅ |
| `Lames doubles` | ✅ |
| `Haches` | ✅ |
| `Grandes haches` | ✅ |
| `Marteaux` | ✅ |
| `Marteaux de guerre` | ✅ |
| `Fléau d'armes` | ✅ |
| `Lances` | ✅ |
| `Grandes lances` | ✅ |
| `Hallebardes` | ✅ |
| `Fauchards` | ✅ |
| `Poings` | ✅ |
| `Griffes` | ✅ |
| `Armes colossales` | ✅ |
| `Arcs courts` | ❌ |
| `Arcs` | ❌ |
| `Arcs longs` | ❌ |
| `Arbalètes` | ❌ |
| `Balistes` | ❌ |
| `Bâtons d'éclat` | ❌ |
| `Sceaux sacré` | ❌ |
| `Petit boucliers` | ✅ |
| `Boucliers` | ✅ |
| `Pavois` | ✅ |
| `Fouets` | ✅ |
| `Torches` | ✅ |
| `Tools` | ❌ |
| `Combat rapproché` | ✅ |
| `Flacons de parfum` | ✅ |
| `Boucliers d'estoc` | ✅ |
| `Lames de lancer` | ✅ |
| `Lame-revers` | ✅ |
| `Espadons légers` | ✅ |
| `Grands katanas` | ✅ |
| `Griffes bestiales` | ✅ |

## Installation (Mod Engine 2)

### Prérequis

- ELDEN RING sur PC (Windows / Steam).
- Mod Engine 2 installé séparément. La version du challenge a été testée avec le jeu en **1.17.2** et **Mod Engine 2.1.0.0**.
- Utiliser les mods hors ligne et sauvegarder ses sauvegardes avant de commencer. La compatibilité avec d'autres versions du jeu n'est pas garantie.

### Installation

1. Extraire l'archive dans un dossier dédié au sein de l'installation de Mod Engine 2 (par exemple `ER_Chest_Challenge_Addons/`). Conserver les dossiers `mods/` et `overlay/` avec leur contenu.
2. Ouvrir la configuration de Mod Engine 2 utilisée pour lancer le jeu (généralement `config_eldenring.toml`).
3. Ajouter les DLL souhaitées à la liste `external_dlls` existante, dans la section `[modengine]`. L'exemple ci-dessous charge les trois composants avec la variante Sully des marqueurs. Adapter les chemins à l'emplacement réel d'extraction.
4. En cas d’utilisation du Randomizer, configurer `regulation_path` dans `overlay/er_overlay.toml` avant le lancement (voir [configuration obligatoire pour les checks des coffres randomisés](#configuration-obligatoire-pour-les-checks-des-coffres-randomisés)).
5. Lancer le jeu via Mod Engine 2. Créer un nouvel Indigent pour bénéficier de l'équipement de départ prévu.

```toml
[modengine]
external_dlls = [
    "ER_Chest_Challenge_Addons/mods/er_chest_challenge_VX.X.X.dll",
    "ER_Chest_Challenge_Addons/mods/er_chest_markers_VX.X.X_Sully.dll",
    "ER_Chest_Challenge_Addons/overlay/er_overlay.dll",
]
```

> **Important:** Le DLL Sully est destiné à ceux qui préfèrent utiliser l'overlay de Sully.

Pour l'overlay de base Chest Challenge, remplacez simplement le DLL Sully par le DLL Zoodle.
Les noms des marqueurs seront basés sur les checks présentes le site web du challenge.

```text
ER_Chest_Challenge_Addons/mods/er_chest_markers_VX.X.X_Zoodle.dll
```

Fusionner ces entrées avec la configuration existante, sans écraser les autres paramètres ni les DLL nécessaires déjà présentes. Il est possible de ne charger que les composants souhaités. Conserver les fichiers de configuration, les layouts, les tables, les icônes et l'extracteur à leurs emplacements relatifs d'origine.

## Compatibilité Randomizer

Le pack ne contient **ni le Randomizer, ni une seed, ni un `regulation.bin`, ni un preset de progression personnalisé**. Prévoir le placement des objets nécessaires à la progression dans les coffres via la configuration du Randomizer afin d'éviter les blocages liés aux restrictions de butin du challenge.

### Configuration obligatoire pour les checks des coffres randomisés

> **Obligatoire avec le Randomizer :** il faut configurer `regulation_path` pour que les checks des coffres soient correctement suivis par ER Overlay pour la seed actuelle. Les flags d’acquisition peuvent changer d’une seed à l’autre.

1. Ouvrir [`overlay/er_overlay.toml`](overlay/er_overlay.toml).
2. Remplacer le chemin d’exemple par celui du **fichier `regulation.bin` randomisé réellement chargé par le jeu**. Par exemple :

```toml
regulation_path = "C:/chemin/vers/votre/randomizer/regulation.bin"
```

3. Enregistrer le fichier TOML et redémarrer le jeu via Mod Engine 2.

L'overlay peut alors utiliser l'extracteur fourni `companion/er_checks_extractor.exe` pour retrouver les flags d'acquisition de la seed et générer `lot_flags.toml` à côté de `er_overlay.dll`. L'extracteur est détecté automatiquement si l'arborescence d'origine est conservée. Un chemin absolu est recommandé ; les chemins relatifs sont résolus depuis le dossier contenant `er_overlay.dll`. Laisser `regulation_path` vide ou non défini uniquement pour le suivi vanilla.

**Pour chaque nouvelle seed :** vérifier que `regulation_path` pointe vers le `regulation.bin` actif de cette seed. Si le Randomizer écrase le même fichier au même emplacement, il n’est pas nécessaire de modifier le chemin. Si le fichier se trouve dans un autre dossier, adapter le chemin avant de lancer le jeu. L’extracteur résout automatiquement les flags d’acquisition actuels ; il n’est pas nécessaire de modifier `lot_flags.toml` manuellement. Sans la bonne regulation, les checks des coffres risquent d’utiliser des flags incorrects ou de ne pas se mettre à jour.

## Arborescence du pack

```text
ER_Chest_Challenge_Addons/
├── README.md
├── README_FR.md
├── mods/
│   ├── er_chest_challenge_VX.X.X.dll
│   ├── er_chest_markers.ini
│   ├── er_chest_markers_VX.X.X_Sully.dll
│   └── er_chest_markers_VX.X.X_Zoodle.dll
├── overlay/
│   ├── er_overlay.dll
│   ├── er_overlay.toml
│   ├── layout_editor.html
│   ├── assets/icons/
│   ├── companion/
│   ├── layouts/
│   └── tables/
│       ├── en/
│       └── fr/
└── script/
    ├── input_spoiler_logs/
    └── weapon_tracker.exe
```

## Dépannage

- **Aucun marqueur :** vérifier le chemin de la DLL de marqueurs, les deux options INI et redémarrer le jeu.
- **HUD absent :** vérifier le chargement de `overlay/er_overlay.dll` et appuyer sur `F9`. Activer `log_enabled = true` dans `er_overlay.toml` pour générer `overlay/logs/er_overlay.log`.
- **Suivi incorrect des checks randomisés :** vérifier `regulation_path` et les fichiers de l'extracteur dans `overlay/companion/`.
- **Butin inattendu ou problème de démarrage :** vérifier la version du jeu, retirer les doublons ou DLL obsolètes de la configuration et consulter le journal du challenge (`er_chest_challenge.log`, s'il est généré).

## Crédits

- **[Kurokiiro](https://www.twitch.tv/kurokiirotv)** — Auteur de ces mods complémentaires.
- **[Zoodle](https://www.twitch.tv/zoodle)** — Créateur du Chest Challenge
- **[Sully](https://www.twitch.tv/sully2v)** — Auteur du projet original [ER Dynamic Overlay](https://github.com/Sully-/ER_DynamicOverlay/tree/main), dont la version v1.5.0 sert de base à l’overlay modifié inclus dans ce pack.
- **[thefifthmatt](https://www.twitch.tv/thefifthmatt)** — ELDEN RING Item and Enemy Randomizer (externe, non inclus).
- **Map for Goblins** — Mod original des marqueurs de carte.
- **FromSoftware** — ELDEN RING et ses ressources originales.

Ce pack de mods est un projet non officiel réalisé par des fans. Il n'est pas affilié à FromSoftware. Les composants et ressources tiers restent soumis aux conditions de leurs auteurs respectifs ; aucun fichier de licence n'est fourni dans cette archive.
