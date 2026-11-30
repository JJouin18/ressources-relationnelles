-- (RE)Sources Relationnelles - schéma issu du MLD (PostgreSQL 16)

CREATE TABLE role (
    id_role SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE categorie (
    id_categorie SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE type_ressource (
    id_type_ressource SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE type_relation (
    id_type_relation SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE utilisateur (
    id_utilisateur SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    pseudo VARCHAR(50) NOT NULL UNIQUE,
    departement CHAR(3),
    actif BOOLEAN NOT NULL DEFAULT TRUE,
    email_verifie BOOLEAN NOT NULL DEFAULT FALSE,
    date_creation TIMESTAMP NOT NULL,
    id_role INT NOT NULL,
    FOREIGN KEY (id_role) REFERENCES role(id_role)
);

CREATE TABLE ressource (
    id_ressource SERIAL PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    contenu TEXT NOT NULL,
    langue CHAR(2) NOT NULL DEFAULT 'fr',
    visibilite VARCHAR(20) NOT NULL,
    statut VARCHAR(20) NOT NULL,
    motif_refus VARCHAR(255),
    date_creation TIMESTAMP NOT NULL,
    date_publication TIMESTAMP,
    id_ressource_origine INT,
    id_utilisateur_auteur INT NOT NULL,
    id_utilisateur_validateur INT,
    id_type_ressource INT NOT NULL,
    id_categorie INT NOT NULL,
    FOREIGN KEY (id_ressource_origine) REFERENCES ressource(id_ressource),
    FOREIGN KEY (id_utilisateur_auteur) REFERENCES utilisateur(id_utilisateur),
    FOREIGN KEY (id_utilisateur_validateur) REFERENCES utilisateur(id_utilisateur),
    FOREIGN KEY (id_type_ressource) REFERENCES type_ressource(id_type_ressource),
    FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie),
    CHECK (visibilite IN ('PRIVEE','PARTAGEE','PUBLIQUE')),
    CHECK (statut IN ('BROUILLON','EN_ATTENTE','PUBLIEE','REFUSEE','SUSPENDUE')),
    CHECK ((statut = 'REFUSEE') = (motif_refus IS NOT NULL)),
    CHECK (statut <> 'PUBLIEE' OR date_publication IS NOT NULL)
);

CREATE TABLE commentaire (
    id_commentaire SERIAL PRIMARY KEY,
    contenu TEXT NOT NULL,
    date_commentaire TIMESTAMP NOT NULL,
    statut_moderation VARCHAR(20) NOT NULL,
    id_commentaire_parent INT,
    id_utilisateur INT NOT NULL,
    id_ressource INT NOT NULL,
    FOREIGN KEY (id_commentaire_parent) REFERENCES commentaire(id_commentaire),
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    FOREIGN KEY (id_ressource) REFERENCES ressource(id_ressource),
    CHECK (statut_moderation IN ('PUBLIE','MASQUE','SUPPRIME'))
);

CREATE TABLE activite (
    id_activite SERIAL PRIMARY KEY,
    date_debut TIMESTAMP NOT NULL,
    statut VARCHAR(20) NOT NULL,
    id_utilisateur INT NOT NULL,
    id_ressource INT NOT NULL,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    FOREIGN KEY (id_ressource) REFERENCES ressource(id_ressource),
    CHECK (statut IN ('EN_COURS','TERMINEE'))
);

CREATE TABLE message (
    id_message SERIAL PRIMARY KEY,
    contenu TEXT NOT NULL,
    date_envoi TIMESTAMP NOT NULL,
    id_utilisateur INT NOT NULL,
    id_activite INT NOT NULL,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    FOREIGN KEY (id_activite) REFERENCES activite(id_activite)
);

CREATE TABLE evenement (
    id_evenement SERIAL PRIMARY KEY,
    type_evenement VARCHAR(20) NOT NULL,
    date_evenement TIMESTAMP NOT NULL,
    departement CHAR(3),
    id_ressource INT,
    FOREIGN KEY (id_ressource) REFERENCES ressource(id_ressource)
);

CREATE TABLE concerner (
    id_ressource INT NOT NULL,
    id_type_relation INT NOT NULL,
    PRIMARY KEY (id_ressource, id_type_relation),
    FOREIGN KEY (id_ressource) REFERENCES ressource(id_ressource) ON DELETE CASCADE,
    FOREIGN KEY (id_type_relation) REFERENCES type_relation(id_type_relation) ON DELETE CASCADE
);

CREATE TABLE progresser (
    id_ressource INT NOT NULL,
    id_utilisateur INT NOT NULL,
    favori BOOLEAN NOT NULL DEFAULT FALSE,
    exploitee BOOLEAN NOT NULL DEFAULT FALSE,
    mise_de_cote BOOLEAN NOT NULL DEFAULT FALSE,
    date_maj TIMESTAMP NOT NULL,
    PRIMARY KEY (id_ressource, id_utilisateur),
    FOREIGN KEY (id_ressource) REFERENCES ressource(id_ressource) ON DELETE CASCADE,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE
);

CREATE TABLE partager (
    id_ressource INT NOT NULL,
    id_utilisateur INT NOT NULL,
    PRIMARY KEY (id_ressource, id_utilisateur),
    FOREIGN KEY (id_ressource) REFERENCES ressource(id_ressource) ON DELETE CASCADE,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE
);

CREATE TABLE participer (
    id_activite INT NOT NULL,
    id_utilisateur INT NOT NULL,
    statut_invitation VARCHAR(20) NOT NULL,
    date_invitation TIMESTAMP NOT NULL,
    PRIMARY KEY (id_activite, id_utilisateur),
    FOREIGN KEY (id_activite) REFERENCES activite(id_activite) ON DELETE CASCADE,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE,
    CHECK (statut_invitation IN ('EN_ATTENTE','ACCEPTEE','REFUSEE'))
);

CREATE TABLE signaler (
    id_commentaire INT NOT NULL,
    id_utilisateur INT NOT NULL,
    motif VARCHAR(255) NOT NULL,
    date_signalement TIMESTAMP NOT NULL,
    PRIMARY KEY (id_commentaire, id_utilisateur),
    FOREIGN KEY (id_commentaire) REFERENCES commentaire(id_commentaire) ON DELETE CASCADE,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE
);
