# Description fonctionnelle

Le client va dans le cinéma, un billet lui est donné par la bietterie, chaque salle à son film et le client se trouve affilié à la salle ou le films visée s'y trouve.

## Ce que la base doit permettre

elle doit permetre au client de choisir un filme est que la bietterie donne un billet qui lui attribura la salle ou le films si trouve

## Entités et règles métier

Cinéma, Client, Salle de projection, films, bietterie

regle metier :

le cinéma a un nom, une addresse, plusieur salles;

Les salles appartiennes au cinéma, un nom, une capacité d'acceuil

Le film a un titre, un genre, une durée une anné de sortie

<!-- Une règle par ligne, écrite comme un gérant de cinéma la dirait. -->

## Hypothèses

Mon modele reste simple, il n'a pas a gerer les reservations ni la différence d'age, les cartes de fidelité etc..

<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une
     phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les
     doubles programmes sont hors sujet. » -->

## Limites connues

La bietterie doit pouvoir donné un billet à chaque client qui choisira un film

une ceance à un prix limit

un films pour une salle et inversement


<!-- Ce que votre modèle ne gère pas (encore). -->
