# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid

flowchart TD
    client["Client"]

    subgraph cinema ["Cinéma"]
        entree["Entrée"] --- accueil["Accueil / Billetterie"]
        accueil --- salle["Salle de projection"]
        films["Films"] -->|Sont projetés dans| salle
    end

    client --> entree
    client -->|Choisit un film parmi| films

    classDef accueilStyle fill:#f0fdfa,stroke:#2dd4bf
    classDef projection fill:#fff7ed,stroke:#fb923c
    classDef fondRose fill:#fff1f2,stroke:#fb7185
    class entree,accueil accueilStyle
    class salle projection
    class cinema fondRose
```


![1796996145233](image/diagramme/1796996145233.png)


## Cardinalités

Cinéma -> 1,8 -> Films

Cinéma -> 1,1 <- Billetterie

Cinéma -> 8,8 -> Salle de projection 



Client -> 1,1

-> Cinéma

-> Films

-> Salle de projection

-> billets


Films -> 0,n -> Client

<!-- Lisez chaque relation dans les deux sens, en français. -->

Salle de projection  -> 1,1 <- films


Billets -> 0,n

-> Clients

-> Salles de projection
