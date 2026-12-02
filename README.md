# (RE)Sources Relationnelles

Conception d'une plateforme publique pour créer, partager et suivre des ressources qui aident les citoyens à améliorer leurs relations (famille, couple, amis, collègues), commandée (de manière simulée) par le Ministère des Solidarités et de la Santé.

Projet collaboratif du Bachelor Concepteur Développeur d'Applications (CESI Orléans), INFCDAAL1, réalisé en groupe au nom de l'agence fictive Aura Digital.
Novembre 2026.

## Périmètre

- **Analyse du besoin** : reformulation de la demande, bête à cornes, pieuvre, besoins des utilisateurs.
- **Exigences** : 27 exigences priorisées en MoSCoW (16 Must, 7 Should, 4 Could).
- **Cadrage** : planning du 02/10/2026 au 29/07/2027 en 5 jalons, budget de 73 350 € HT (88 020 € TTC, sous le plafond de 90 000 €).
- **Modélisation** : MCD et MLD (Merise), cas d'utilisation, séquence et classes (UML), architecture MVC.
- **Protection des données** : RGPD, mots de passe hachés (BCrypt), chiffrement AES-256, HTTPS, durées de conservation.

## Stack retenue

| Couche | Technologie |
| --- | --- |
| Front web (Front-Office et Back-Office) | Spring MVC, vues Thymeleaf, HTML, CSS, JavaScript |
| Application mobile (citoyens) | React Native avec Expo (Android et iOS) |
| Back-end et API REST JSON | Java, Spring Boot, Spring Security, Spring Data JPA |
| Base de données | PostgreSQL 16 |

## Organisation du dépôt

```
docs/
  livrables/        cahier des charges (PDF et Word), support de soutenance
  01-besoin/        bête à cornes, pieuvre, pyramide de Maslow
  02-analyse/       planning (diagramme de Gantt)
  03-fonctionnel/   cas d'utilisation, parcours utilisateurs, arborescence
  04-donnees/       MCD, MLD, dictionnaire de données
  05-architecture/  architecture technique, MVC, diagramme de séquence, diagramme de classes
  maquettes/        wireframes, charte graphique, logo
modelisation/
  uml/              sources PlantUML et draw.io du diagramme de classes
  merise/           script SQL PostgreSQL du MLD
backend/            application Spring Boot : vues web Thymeleaf et API REST JSON (bloc 2)
frontend/           ressources statiques du web : CSS, JS, images (bloc 2)
mobile/             application mobile React Native / Expo (bloc 2)
database/           scripts SQL PostgreSQL (bloc 2)
```

## Évolution au bloc 2 : de la PWA à React Native

Au bloc 1, la version mobile était prévue en PWA, avec le même code que le web. Pour le bloc 2, nous la remplaçons par une application **React Native (Expo)** :

- **Une vraie application pensée « Mobile First ».** Le cahier des charges du ministère demande que l'application mobile « ne représente pas une simple adaptation du contenu desktop ». React Native impose des écrans et une navigation propres au mobile (onglets, piles d'écrans, gestes).
- **Le respect des règles de la plateforme.** Les composants sont natifs Android et iOS, la navigation suit React Navigation, et l'accessibilité passe par `accessibilityLabel` et `accessibilityRole`.
- **Un seul back-end.** L'application mobile consomme l'API REST JSON (`/api/...`) du même back Spring Boot. Les règles métier, la sécurité et les données ne sont donc pas dupliquées.
- **Un périmètre mobile ciblé sur le citoyen**, comme prévu au bloc 1 : consulter et filtrer les ressources, créer un compte et se connecter, gérer ses favoris et sa progression, commenter. Le Back-Office reste uniquement sur le web.
- **Le web reste en Spring MVC avec Thymeleaf** : un MVC complet côté serveur (contrôleurs, modèles JPA, vues Thymeleaf), rendu en HTML, léger et plus simple à rendre conforme au RGAA.

Côté back, cela donne deux familles de contrôleurs :
- des `@Controller`, qui renvoient des vues Thymeleaf pour le site web ;
- des `@RestController` sous `/api`, qui renvoient du JSON pour l'application mobile (authentification par jeton JWT).

Les schémas `docs/05-architecture/architecture.jpg` et `architecture-mvc.png` ont été mis à jour en conséquence. Le cahier des charges et le support de soutenance du bloc 1 (`docs/livrables/`) restent dans leur version rendue.

## Régénérer les diagrammes

```bash
# UML (PlantUML)
java -jar plantuml.jar modelisation/uml/diagramme-classes.puml

# Merise : créer les tables dans PostgreSQL
psql -d ressources_relationnelles -f modelisation/merise/mld.sql
```

## Suite

- Bloc 2 : développement de l'application web (Spring MVC et Thymeleaf), de l'application mobile (React Native avec Expo) et de l'API REST, plan et cahier de tests, PV de recette.
- Bloc 3 : déploiement, maintenance et plan de sécurisation.
