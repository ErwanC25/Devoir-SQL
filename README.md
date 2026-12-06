# Projet SQL — Bars de Dijon

Module SQL, CODA, 1re année. Projet individuel.

## Le besoin

Un site recense les bars de Dijon et le prix de leurs bières. Il doit
répondre à des questions comme « où boire l'IPA la moins chère ? » ou
« quels bars n'ont rien à moins de 6 € ? ».

Vous concevez la base : le modèle, les contraintes, les données, puis les
requêtes. Le modèle est libre. Seules trois vues sont imposées (le
« contrat » plus bas) : c'est par elles que vos résultats sont vérifiés.

## Règles métier

- Un bar a un nom unique, une adresse et appartient à un quartier.
  Un quartier peut n'avoir aucun bar.
- Une bière a un nom (qui l'identifie), une brasserie, un degré et un style
  (IPA, Stout, Blanche...). Le style n'est pas la bière.
- Un bar propose une bière dans un format : un conditionnement (pression,
  bouteille, canette) et un volume en cl. C'est une **offre**.
- Une offre a un prix normal, connu ou **à confirmer** (inconnu). Une offre
  à prix inconnu reste une offre : la bière est à la carte. Une bière
  absente de la carte n'a pas d'offre.
- Une offre peut avoir un prix happy hour, inférieur au prix normal.
  Pas de happy hour sans prix normal connu.
- Une offre est valable à partir d'une date de début, jusqu'à une date de
  fin facultative (exclue). On garde l'historique des anciens prix.

## Définitions utilisées par les questions

- **Date de référence** : le 15 janvier 2027.
- **Offre en vigueur** : `date_debut <= '2027-01-15'` et (`date_fin` vide
  ou `date_fin > '2027-01-15'`).
- **Prix au litre** : `prix * 100 / volume_cl`, sur le prix normal (jamais
  le prix happy hour).
- **Prix inconnu** : exclu des calculs de prix ; l'offre compte comme
  « proposée ».

## Les questions (fichier `queries.sql`)

| | Question | Colonnes, dans cet ordre |
|---|---|---|
| Q1 | Pour **chaque quartier**, le prix moyen au litre des offres en vigueur à prix connu. Moyenne simple : chaque offre compte une fois. Arrondi à 2 décimales. Un quartier sans offre apparaît avec une valeur vide (NULL). | `quartier, prix_litre_moyen` |
| Q2 | L'offre IPA en vigueur la moins chère au litre, **avec tous les ex æquo**. Prix au litre arrondi à 2 décimales. | `bar, biere, volume_cl, prix_litre` |
| Q3 | Les bières proposées (offre en vigueur, prix connu ou non) dans **au moins 5 bars différents**, triées par nombre de bars décroissant puis par nom. | `biere, nb_bars` |
| Q4 | Les bars qui n'ont **aucune** offre en vigueur à un prix normal inférieur à 6 €, **y compris les bars sans aucune offre**. | `bar` |
| Q5 | Les 3 bars qui proposent le plus de bières différentes (offres en vigueur), **ex æquo de la 3e place compris**. | `bar, nb_bieres` |

## Le contrat : trois vues obligatoires (dans `schema.sql`)

| Vue | Colonnes | Une ligne = |
|---|---|---|
| `v_quartier` | `quartier` | un quartier |
| `v_bar` | `bar`, `quartier` | un bar |
| `v_offre` | `bar`, `biere`, `style`, `volume_cl`, `prix`, `prix_happy_hour`, `date_debut`, `date_fin` | une offre (anciennes et futures comprises) |

Vos requêtes Q1 à Q5 peuvent utiliser vos tables ou ces vues.

## Ce que vos données doivent contenir

Pas besoin de volume : il faut des cas qui piègent les requêtes fausses.
Au moins 8 bars, 10 bières, 3 styles, et :

- un quartier sans bar, un bar sans offre ;
- une offre à prix inconnu, une offre avec happy hour ;
- une offre terminée avant la date de référence, une offre qui commence après ;
- une même bière dans deux volumes dans un même bar ;
- une bière dans au moins 5 bars ;
- deux offres IPA ex æquo au prix au litre le plus bas.

## Livrables (ce dépôt, sur la branche `main`)

| Fichier | Contenu |
|---|---|
| `docs/description.md` | Description fonctionnelle, règles, **hypothèses** et limites |
| `docs/diagramme.md` | Diagramme entité-relation (Mermaid) et cardinalités |
| `schema.sql` | Tables, contraintes, les trois vues |
| `seed.sql` | Données |
| `queries.sql` | Q1 à Q5, une requête par marqueur `-- Qn` |
| `tests.sql` | Au moins 6 contre-exemples `-- @refuse` et des exemples `-- @accepte` |
| `docs/ia.md` | Une proposition d'IA que vous avez vérifiée, corrigée ou rejetée |
| `README.md` | Ce fichier ; ajoutez en bas vos nom, prénom et groupe |

## Vérifier avant de rendre

```bash
bash .verif/verifier.sh
```

Le script démarre un PostgreSQL 18 jetable dans Docker, exécute
`schema.sql` puis `seed.sql` (arrêt à la première erreur), vos
contraintes et vos contre-exemples, les cas métier présents dans vos
données, puis Q1 à Q5 : chaque requête doit s'exécuter et rendre les
colonnes demandées. La même vérification tourne à chaque `git push`
(onglet Actions de GitHub). Si un fichier n'est pas commité, elle le dit.

Ce script vous donne un score provisoire sur 4. La justesse de Q1 à Q5 et
deux des cas métier sont vérifiés à la correction : les résultats attendus
sont alors recalculés sur **vos** vues et **vos** données, et comparés à ce
que rendent vos requêtes. Une requête qui s'exécute n'est donc pas
forcément juste : testez-la sur vos cas limites.

Pour tester vos fichiers à la main dans l'environnement du cours :

```sql
-- depuis psql, dans une base vide (CREATE DATABASE projet; \c projet)
\i schema.sql
\i seed.sql
\i queries.sql
```

## Barème (20 points)

**Automatique, 10 points** (le script vous en donne 4 ; les 6 autres sont calculés à la correction) :

| Points | Vérification |
|---|---|
| 1 | `schema.sql` s'exécute sans erreur |
| 1 | `seed.sql` s'exécute sans erreur |
| 1 | Contraintes : clé primaire sur chaque table, au moins 3 FK, 3 CHECK, 2 UNIQUE |
| 1 | `tests.sql` : au moins 6 contre-exemples refusés, exemples valides acceptés |
| 1 | Au moins 8 des 10 cas métier présents dans les données |
| 5 | Q1 à Q5 justes (1 point chacune) |

**Enseignant, 10 points** :

| Points | Critère |
|---|---|
| 3 | Description : règles claires, hypothèses explicites et justifiées |
| 2 | Diagramme cohérent avec le schéma, cardinalités justes et justifiées |
| 2 | Choix du schéma expliqués (types, contraintes, ce qui n'est pas contraint et pourquoi) |
| 2 | `docs/ia.md` : vérification réelle, erreur ou limite identifiée et corrigée |
| 1 | Lisibilité : noms, commentaires utiles, dépôt propre |

Un score automatique de 10 ne garantit pas une bonne note : un modèle
incohérent avec des vues « arrangées » se voit à la lecture.

## Nom, prénom, groupe

<!-- à compléter -->
