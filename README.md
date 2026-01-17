# Extension WanaCollect
    
Le click & collect (ou retrait en magasin) est souvent associé à la vente en ligne et permet généralement d’éviter au client les frais de livraison.

Votre site e-commerce gère vraisemblablement un mode de livraison à cet effet (choix du point de collecte…) et les notifications clients (votre commande est disponible…).

Lorsque le client vient retirer son colis, il vous indique une référence (N° de commande, N° de préparation…) ou vous présente un code-barres.

Reste à trouver le colis correspondant !

Si votre application e-commerce ne dispose pas de fonctions à cet effet, cette extension Business Central pourra s’en charger.
    
![Client & Collect](images/ClickAndCollect.png)




### Sommaire
- [Processus](#processus)
  - [Ranger les colis qui ont été préparés (et étiquetés) :](#ranger-les-colis-qui-ont-été-préparés-et-étiquetés-)
  - [Remettre le colis au client](#remettre-le-colis-au-client)
- [Prérequis](#prérequis)
- [Rangement](#rangement)
- [Utilisation d’un smartphone ou d’une tablette](#utilisation-dun-smartphone-ou-dune-tablette)
- [Retrait](#retrait)
  - [Remarques :](#remarques-)
- [Liste des expéditions en attente](#liste-des-expéditions-en-attente)
- [Configuration](#configuration)


## Processus
A l’issue de la préparation, la validation (depuis la **Commande vente** ou le **Prélèvement stock**) génère une **Expédition vente** de façon habituelle.

Au point de collecte, le processus se compose alors de deux sous-processus définis comme suit :

### Ranger les colis qui ont été préparés (et étiquetés) :
* Scanner le colis,
* Scanner l’emplacement où il a été placé.

### Remettre le colis au client
* Scanner (ou saisir) l’identifiant présenté par le client,
* Prendre le colis à l’emplacement indiqué (en vérifiant qu’il correspond bien à celui recherché),
* Valider la transaction pour confirmer la remise au client.

## Prérequis
Cela suppose de disposer de code-barres (1D ou 2D/QR-Code) d’une part sur les colis et d’autre part sur les emplacements.

Il faut donc :

* Imprimer une étiquette colis avec la référence concernée (code-barres) ;
* Apposer des code-barres sur les rayonnages du point de collecte pour identifier les emplacements (ils pourront être imprimés depuis une solution tierce telle que Excel et/ou par les fonctions publipostage de Word) ;
  
## Rangement
![Rangements](images/Rangements.png)

Une simple douchette (de préférence sans fil/Bluetooth) permet de scanner successivement chaque colis et l’emplacement correspondant.

Il faudra cependant rester à proximité de l’écran pour être alerté le cas échéant (problème de lecture du code-barre, **N° expédition** incorrect…)

L’utilisation d’un smartphone ou d’une tablette permet de s’affranchir de cette contrainte.\
Pour un usage intensif, un terminal entrepôt (sous Android) sera plus adapté (moins fragile et disposant d'un scanner plus performant qu'un simple capteur photo).

## Utilisation d’un smartphone ou d’une tablette
Notez que Business Central peut également être utilisé sur un smartphone ou une tablette (une simple connexion Wifi est suffisante, il n’est donc pas nécessaire de souscrite un abonnement auprès d’un opérateur).

L’icône code-barre vous permet d’utiliser la caméra de l’appareil pour scanner un code-barre / QR code:
![SmartPhone](SmartPhone.png)

Vous pouvez simuler ce mode de fonctionnement depuis votre navigateur en ajoutant /phone ou /tablet à l’URL habituelle et en réduisant la fenêtre à un format adapté (de préférence en présentation verticale).

Un profil (rolecenter) dédié est souhaitable pour proposer un affichage épuré.

A défaut, la page **Rangement click & collect** pourra être épinglée pour être facilement accessible.

Notez que l’utilisateur doit disposer d’une licence Business Central (*full* ou *Team Member* selon la nature des modifications), et non d’une licence *Business Central Device*.

## Retrait

![Retrait](Retrait.png)

### Remarques :
* En amont, il faut veiller à ce que point de collecte se situe dans la zone géographique du client.
* La gestion se fait par **Expédition vente** et non par colis. Si une même **Expédition vente** comporte plusieurs colis, il faudra avoir un repère visuel (ex : 1/2 et 2/2) voire annoter sur chaque colis l’emplacement du suivant (chaînage).
* Plusieurs colis peuvent être rangés au même emplacement, mais cela pourrait être source d’erreur.
* Une application dédiée (Power-Apps en particulier) pourrait s’avérer nécessaire pour une utilisation intensive et/ou pour des fonctionnalités avancées (signature, multi colis…).
* La fonction Rangement peut être utilisée pour déplacer des colis afin d’optimiser le rangement (le nouvel emplacement remplace alors le précédent).

## Liste des expéditions en attente
Classée par emplacement, elle permet de vérifier que les colis n’ont pas été déplacés ou remis sans procéder à la mise à jour.

![Expéditions en attente](images/ExpeditionsEnEttente.png)

Cette liste permet également d’identifier les colis en souffrance (ex : le filtre **Date comptabilisation** = *..1S* reprendra ceux qui ont été validés depuis une semaine et plus).

Elle mentionne à cet effet les e-mail et N° téléphone associés à chaque commande en vue de relancer les clients.

## Configuration
Les points de collecte sont définis comme des **Transporteurs** & **Prestations transporteur**.
Il n’est donc pas lié au **Code magasin** (un même magasin peut desservir plusieurs points de collecte).

Une règle associant aux **Conditions de livraison** le **Code transporteur**/**Code prestations transporteur** peut être définie en amont (à prendre en compte lors de l’intégration des commandes web).

Les utilisateurs ayant recours à cette fonctionnalité sont associés au point de collecte (sur le même principe que les **Magasiniers** sont associés à un **Code magasin**) :
![Magasiniers](images/Magasiniers.png)

Si un même utilisateur est associé à plusieurs points de collecte, une sélection préalable lui sera proposée.

Il est possible d’associer au **Code utilisateur** un **N° ressource** qui sera repris sur les **Expéditions enregistrées** lors de la validation, en particulier si cette tâche est confiées successivement à plusieurs ressources partageant une même session (sur le même principe que des serveurs à la caisse d’un restaurant).
