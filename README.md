# TP1 - Application JEE avec Servlets HTTP

## Synthèse du TP

Ce projet implémente une application web JEE complète démontrant tous les concepts des servlets HTTP et de la sécurité web.

## 📋 Fonctionnalités Implémentées

### 1. ✅ Application de Base (HTML + Servlet)

- **Fichier**: `greetings.html`, `GreetingServlet.java`
- Formulaire HTML permettant la saisie d'un nom
- Servlet traitant les requêtes GET et POST
- Génération aléatoire de gains de loterie (0-10 millions)

### 2. ✅ Intégration Base de Données MySQL avec JDBC

- **Fichiers**: `LotteryDAO.java`, `LotteryWinner.java`, `schema.sql`
- Connexion à MySQL via JDBC
- Stockage des gains dans la table `lottery_winners`
- Affichage de l'historique des gains par utilisateur
- Calcul du total cumulé des gains

**Configuration**:

```java
DB_URL: jdbc:mysql://localhost:3306/lottery_db
DB_USER: root
DB_PASSWORD: (à configurer)
```

### 3. ✅ Sécurité Basée sur les Rôles

- **Configuration**: `web.xml` (security-constraint)
- Authentification BASIC
- Seuls les utilisateurs avec le rôle "tomcat" peuvent accéder à `/helloEnhanced`
- Utilisateurs configurés dans `tomcat-users.xml`

**Utilisateurs de test**:

- `tomcat/tomcat` (role: tomcat) ✓ Accès autorisé
- `admin/admin` (roles: tomcat, admin) ✓ Accès autorisé
- `guest/guest` (role: guest) ✗ Accès refusé

### 4. ✅ Filtres de Servlet

- **BlacklistFilter**: Bloque les utilisateurs dont le nom figure dans la liste noire
- **LoggingFilter**: Journalise toutes les requêtes HTTP avec durée d'exécution

**Liste noire par défaut**:
HACKER, ADMIN, ROOT, TERRORIST, FRAUDEUR, CRIMINAL, BANNED

### 5. ✅ Technologie JSP

- **Fichier**: `greetings.jsp`
- Remplacement du HTML statique par JSP dynamique
- Interface moderne avec CSS intégré
- Affichage de l'utilisateur connecté
- Date et heure dynamiques

### 6. ✅ Toutes les Méthodes HTTP

- **Servlet**: `GreetingServletEnhanced.java`

| Méthode | Implémentation | Description                         |
| ------- | -------------- | ----------------------------------- |
| GET     | ✓              | Récupère et affiche les gains       |
| POST    | ✓              | Soumet un nouveau gain              |
| PUT     | ✓              | Met à jour un enregistrement (JSON) |
| DELETE  | ✓              | Supprime un enregistrement (JSON)   |
| HEAD    | ✓              | Retourne uniquement les en-têtes    |
| OPTIONS | ✓              | Retourne les méthodes supportées    |

### 7. ✅ Gestion des Erreurs

- **Pages d'erreur personnalisées**:
  - `error403.jsp` - Accès interdit (403)
  - `error404.jsp` - Page non trouvée (404)
  - `error500.jsp` - Erreur serveur (500)
- **Configuration dans web.xml**:
  - Codes d'erreur HTTP: 400, 403, 404, 500, 503
  - Types d'exceptions: Exception, ServletException

## 🏗️ Architecture

```
tp1/
├── src/
│   ├── exple1/
│   │   ├── GreetingServlet.java           (Servlet originale)
│   │   ├── GreetingServletEnhanced.java   (Avec JDBC + tous HTTP methods)
│   │   ├── dao/
│   │   │   ├── LotteryDAO.java            (Accès base de données)
│   │   │   └── LotteryWinner.java         (Entité JavaBean)
│   │   └── filter/
│   │       ├── BlacklistFilter.java        (Filtre liste noire)
│   │       └── LoggingFilter.java          (Filtre de journalisation)
│   └── launcher/
│       └── EmbeddedTomcat.java            (Serveur embarqué)
├── WebContent/
│   ├── greetings.html                     (Formulaire HTML)
│   ├── greetings.jsp                      (Formulaire JSP)
│   ├── error403.jsp                       (Page erreur 403)
│   ├── error404.jsp                       (Page erreur 404)
│   ├── error500.jsp                       (Page erreur 500)
│   └── WEB-INF/
│       ├── web.xml                        (Descripteur de déploiement)
│       ├── tomcat-users.xml               (Configuration utilisateurs)
│       └── classes/                       (Classes compilées)
├── database/
│   └── schema.sql                         (Schéma MySQL)
└── lib/                                   (Bibliothèques JAR)
```

## 🚀 Démarrage

### Prérequis

1. Java 17+
2. MySQL Server (optionnel pour la version avec JDBC)
3. Apache Tomcat 9+ ou serveur embarqué

### Installation MySQL (optionnelle)

```sql
-- Exécuter le fichier schema.sql
mysql -u root -p < database/schema.sql
```

### Compilation

```powershell
# Compiler tous les fichiers
javac -cp "lib\*" -d "WebContent\WEB-INF\classes" src\exple1\*.java src\exple1\dao\*.java src\exple1\filter\*.java
```

### Lancement du serveur

```powershell
java -cp "lib\*;WebContent\WEB-INF\classes" launcher.EmbeddedTomcat
```

## 📖 URLs de Test

| URL                                      | Description          | Authentification  |
| ---------------------------------------- | -------------------- | ----------------- |
| http://localhost:8080/tp1/               | Page d'accueil (JSP) | Non               |
| http://localhost:8080/tp1/greetings.html | Formulaire HTML      | Non               |
| http://localhost:8080/tp1/greetings.jsp  | Formulaire JSP       | Non               |
| http://localhost:8080/tp1/hello          | Servlet simple       | Non               |
| http://localhost:8080/tp1/helloEnhanced  | Servlet avec BDD     | Oui (tomcat role) |

## 🧪 Tests

### Test 1: Application de Base

1. Accéder à http://localhost:8080/tp1/
2. Entrer un nom (ex: "Jean")
3. Soumettre → Affiche le gain aléatoire

### Test 2: Liste Noire

1. Entrer un nom blacklisté: "HACKER"
2. Soumettre → Message "Accès Refusé"

### Test 3: Sécurité par Rôle

1. Accéder à http://localhost:8080/tp1/helloEnhanced
2. Login: tomcat / Password: tomcat → Accès autorisé
3. Login: guest / Password: guest → Erreur 403

### Test 4: Base de Données

1. S'authentifier (tomcat/tomcat)
2. Soumettre plusieurs fois avec le même nom
3. Voir l'historique des gains cumulés

### Test 5: Méthodes HTTP

```powershell
# GET
curl http://localhost:8080/tp1/hello?nom=Test

# POST
curl -X POST -d "nom=Test" http://localhost:8080/tp1/hello

# OPTIONS
curl -X OPTIONS http://localhost:8080/tp1/helloEnhanced -u tomcat:tomcat

# HEAD
curl -I http://localhost:8080/tp1/helloEnhanced -u tomcat:tomcat
```

### Test 6: Pages d'Erreur

- Page inexistante: http://localhost:8080/tp1/nonexistent → 404
- Sans authentification: http://localhost:8080/tp1/helloEnhanced → 403

## 🎯 Concepts JEE Pratiqués

### Composants Web

- ✅ **Servlets HTTP**: Extension de HttpServlet
- ✅ **JSP**: JavaServer Pages avec scriplets
- ✅ **Filtres**: Interception et traitement des requêtes
- ✅ **Descripteur web.xml**: Configuration déclarative

### Méthodes HTTP

- ✅ doGet() - Récupération de données
- ✅ doPost() - Soumission de formulaires
- ✅ doPut() - Mise à jour de ressources
- ✅ doDelete() - Suppression de ressources
- ✅ doHead() - En-têtes uniquement
- ✅ doOptions() - Méthodes supportées

### Sécurité

- ✅ **Authentification BASIC**
- ✅ **Autorisation par rôles** (role-based access)
- ✅ **Security constraints** dans web.xml
- ✅ **Filtres personnalisés** pour validation

### Persistance

- ✅ **JDBC**: Connexion MySQL
- ✅ **DAO Pattern**: Séparation logique métier/accès données
- ✅ **JavaBeans/POJO**: Objets de transfert de données
- ✅ **PreparedStatement**: Requêtes sécurisées

### Gestion des Erreurs

- ✅ **Error pages** personnalisées
- ✅ **Exception handling** par type
- ✅ **HTTP status codes**: 400, 403, 404, 500, 503

## 📝 Configurations Importantes

### web.xml - Points Clés

```xml
<!-- Filtres -->
<filter-mapping> → Blacklist + Logging

<!-- Servlets -->
<servlet-mapping> → hello, helloEnhanced

<!-- Sécurité -->
<security-constraint> → Protection par rôle
<login-config> → BASIC auth

<!-- Erreurs -->
<error-page> → Pages personnalisées
```

### Ordre d'Exécution

```
Requête HTTP
    ↓
LoggingFilter (log début)
    ↓
BlacklistFilter (vérifie nom)
    ↓
Security Check (rôle tomcat?)
    ↓
Servlet (traitement)
    ↓
LoggingFilter (log fin)
    ↓
Réponse HTTP
```

## 🔧 Dépendances

- `servlet-api.jar` - API Servlet 4.0
- `mysql-connector-j.jar` - Driver JDBC MySQL
- `tomcat-embed-core.jar` - Tomcat embarqué
- `tomcat-embed-jasper.jar` - Support JSP
- `javax.annotation-api.jar` - Annotations Java
- `ecj.jar` - Compilateur JSP

## 📚 Références

- Java EE Servlet Specification 4.0
- Apache Tomcat 9 Documentation
- JDBC API Documentation
- HTTP/1.1 RFC 2616

## 👨‍🎓 Auteur

Projet réalisé dans le cadre du cours INE3 - Communication P2P en temps réel sur le web - INPT

---

**Note**: Pour la version complète avec MySQL, assurez-vous que le serveur MySQL est démarré et que les credentials dans `LotteryDAO.java` sont corrects.
