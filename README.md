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
| Front-end | HTML, CSS, JavaScript (PWA) |
| API | Java, Spring Boot, Spring Data JPA |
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
backend/            API Java Spring Boot (bloc 2)
frontend/           application web (bloc 2)
database/           scripts SQL PostgreSQL (bloc 2)
```

## Régénérer les diagrammes

```bash
# UML (PlantUML)
java -jar plantuml.jar modelisation/uml/diagramme-classes.puml

# Merise : créer les tables dans PostgreSQL
psql -d ressources_relationnelles -f modelisation/merise/mld.sql
```

## Suite

- Bloc 2 : développement de l'application, cahier de tests.
- Bloc 3 : déploiement, maintenance et plan de sécurisation.
