# Gestion de Relevés Bancaires XML

Ce projet permet de gérer et visualiser des relevés bancaires stockés au format XML. Il inclut la validation de structure (DTD, XSD) et la transformation en HTML via XSLT.

## Fichiers Principaux

*   **`releve.xml`** : Exemple de relevé bancaire.
*   **`releve.dtd`** : Définition de type de document (DTD).
*   **`releve.xsd`** : Schéma XML (XSD) pour une validation stricte.
*   **`releve.xsl`** : Feuille de style pour afficher le relevé complet avec totaux.
*   **`releve_credit.xsl`** : Feuille de style filtrant uniquement les opérations de CRÉDIT.

## Visualisation

### 1. Relevé Complet
Affiche toutes les opérations et calcule les totaux (Débit/Crédit).
*   Fichier à ouvrir : `releve_style.xml`

![Relevé Complet](resultat_complet.png)

### 2. Opérations de Crédit
Affiche uniquement les opérations de type "CREDIT".
*   Fichier à ouvrir : `releve_credit_style.xml`

![Crédits Uniquement](resultat_credit.png)

## Utilisation
Pour visualiser les résultats, ouvrez les fichiers `*_style.xml` dans un navigateur.
> **Note** : En raison des restrictions de sécurité des navigateurs (CORS), il est recommandé d'utiliser un serveur local (ex: `python -m http.server`).
