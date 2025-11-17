# Synthèse du TP1 - Concepts JEE Pratiqués

## Vue d'Ensemble

Ce TP couvre l'ensemble des concepts fondamentaux de la plateforme Java EE, en particulier la couche présentation (tiers Web) avec les servlets HTTP, JSP, filtres, et la sécurité.

---

## 1. Architecture JEE Multi-Tiers

### Concepts Pratiqués

**Tiers Client (Navigateur Web)**

- Interface utilisateur HTML/JSP
- Soumission de formulaires via HTTP
- Réception de réponses HTML dynamiques

**Tiers Web (Serveur Tomcat)**

- Conteneur Web hébergeant les servlets et JSP
- Traitement des requêtes HTTP
- Génération de contenu dynamique

**Tiers Métier (DAO Layer)**

- Logique métier dans `LotteryDAO`
- Séparation des préoccupations (Separation of Concerns)
- Pattern DAO pour l'accès aux données

**Tiers Données (MySQL)**

- Stockage persistant des gains de loterie
- Requêtes SQL via JDBC
- Gestion transactionnelle

### Apprentissage Clé

✅ Comprendre la séparation des responsabilités entre couches
✅ Communication entre tiers via JavaBeans (POJO)
✅ Architecture scalable et maintenable

---

## 2. Servlets HTTP

### Concepts Pratiqués

**Cycle de Vie des Servlets**

```java
init() → service() → destroy()
```

- `init()`: Initialisation unique au chargement
- `service()`: Appel pour chaque requête (délègue à doGet/doPost/etc)
- `destroy()`: Nettoyage avant déchargement

**Méthodes HTTP Implémentées**
| Méthode | Usage | Idempotent | Safe |
|---------|-------|------------|------|
| GET | Récupération | Oui | Oui |
| POST | Création | Non | Non |
| PUT | Mise à jour | Oui | Non |
| DELETE | Suppression | Oui | Non |
| HEAD | Métadonnées | Oui | Oui |
| OPTIONS | Capacités | Oui | Oui |

**Request/Response API**

```java
HttpServletRequest  → getParameter(), getSession(), getRemoteUser()
HttpServletResponse → setContentType(), getWriter(), setStatus()
```

### Apprentissage Clé

✅ Maîtriser le cycle de vie des servlets
✅ Implémenter tous les verbes HTTP selon REST
✅ Manipulation des objets request/response
✅ Distinction entre servlet simple et enhanced (avec BDD)

---

## 3. JavaServer Pages (JSP)

### Concepts Pratiqués

**Éléments JSP Utilisés**

```jsp
<%@ page ... %>          → Directives de page
<%= expression %>        → Expressions (évaluation)
<% scriptlet %>          → Code Java embarqué
${EL expression}         → Expression Language
```

**Avantages vs HTML**

- Contenu dynamique côté serveur
- Accès aux objets implicites (request, session, application)
- Séparation présentation/logique
- Compilation automatique en servlet

**Objets Implicites Utilisés**

- `request` - Informations de la requête
- `session` - Données de session utilisateur
- `pageContext` - Contexte de la page

### Apprentissage Clé

✅ JSP = Vue dans le pattern MVC
✅ Génération HTML dynamique propre
✅ Meilleure maintenabilité que out.println()
✅ Support des balises personnalisées (taglibs)

---

## 4. Filtres de Servlet

### Concepts Pratiqués

**Interface Filter**

```java
void init(FilterConfig)
void doFilter(ServletRequest, ServletResponse, FilterChain)
void destroy()
```

**Chaîne de Filtres (Filter Chain)**

```
Request → LoggingFilter → BlacklistFilter → Security → Servlet → Response
```

**Cas d'Usage Implémentés**

1. **LoggingFilter**: Journalisation des requêtes

   - Timestamp de début/fin
   - Durée d'exécution
   - URL et méthode HTTP

2. **BlacklistFilter**: Validation des entrées
   - Vérification nom dans liste noire
   - Blocage avec erreur 403
   - Configuration via init-param

### Apprentissage Clé

✅ Filtres = Intercepteurs de requêtes/réponses
✅ Traitement transversal (cross-cutting concerns)
✅ Ordre d'exécution défini dans web.xml
✅ Réutilisabilité et modularité

---

## 5. Sécurité Web JEE

### Concepts Pratiqués

**Authentification**

- Type: BASIC (username/password en Base64)
- Alternative: FORM, DIGEST, CLIENT-CERT
- Configuration dans `<login-config>`

**Autorisation Basée sur les Rôles**

```xml
<security-constraint>
  <web-resource-collection>
    <url-pattern>/helloEnhanced</url-pattern>
  </web-resource-collection>
  <auth-constraint>
    <role-name>tomcat</role-name>
  </auth-constraint>
</security-constraint>
```

**Realms**

- UserDatabaseRealm (fichier tomcat-users.xml)
- DataSourceRealm (base de données)
- JNDIRealm (annuaire LDAP)

### Apprentissage Clé

✅ Sécurité déclarative vs programmatique
✅ Rôles et permissions
✅ Protection des ressources sensibles
✅ Séparation authentification/autorisation

---

## 6. Persistance avec JDBC

### Concepts Pratiqués

**Architecture DAO (Data Access Object)**

```
Servlet → DAO → JDBC → Database
```

**Pattern Utilisé**

- **LotteryDAO**: Logique d'accès aux données
- **LotteryWinner**: JavaBean/POJO représentant l'entité
- **GreetingServletEnhanced**: Utilise le DAO

**API JDBC**

```java
Connection       → Connexion à la BDD
PreparedStatement → Requête paramétrée (sécurisée)
ResultSet        → Résultats de la requête
```

**Bonnes Pratiques Appliquées**

- Try-with-resources pour la gestion des ressources
- PreparedStatement contre les injections SQL
- Pool de connexions (via DriverManager)
- Séparation de la logique métier et accès données

### Apprentissage Clé

✅ JDBC = API bas niveau pour l'accès aux BDD
✅ Pattern DAO encapsule la complexité SQL
✅ Gestion correcte des ressources JDBC
✅ Sécurité contre les injections SQL

---

## 7. Configuration avec web.xml

### Concepts Pratiqués

**Deployment Descriptor**
Structure du fichier web.xml:

```xml
<web-app>
  ├── <display-name>           → Nom de l'application
  ├── <context-param>          → Paramètres globaux
  ├── <filter>                 → Déclaration des filtres
  ├── <filter-mapping>         → Mapping URL des filtres
  ├── <servlet>                → Déclaration des servlets
  ├── <servlet-mapping>        → Mapping URL des servlets
  ├── <session-config>         → Configuration des sessions
  ├── <welcome-file-list>      → Pages d'accueil
  ├── <error-page>             → Gestion des erreurs
  ├── <security-constraint>    → Contraintes de sécurité
  ├── <login-config>           → Configuration d'authentification
  └── <security-role>          → Définition des rôles
</web-app>
```

**URL Patterns**

- Exact: `/hello`
- Extension: `*.jsp`
- Path: `/admin/*`
- Default: `/`

### Apprentissage Clé

✅ Configuration déclarative vs annotations
✅ Structure standard des applications web JEE
✅ Convention over configuration
✅ Portabilité entre conteneurs

---

## 8. Gestion des Erreurs

### Concepts Pratiqués

**Types de Gestion d'Erreurs**

1. **Par code HTTP**: 403, 404, 500, 503
2. **Par type d'exception**: ServletException, Exception

**Configuration dans web.xml**

```xml
<error-page>
  <error-code>404</error-code>
  <location>/error404.jsp</location>
</error-page>
```

**Pages d'Erreur Personnalisées**

- error403.jsp → Accès interdit
- error404.jsp → Ressource non trouvée
- error500.jsp → Erreur serveur

### Apprentissage Clé

✅ Expérience utilisateur améliorée
✅ Gestion centralisée des erreurs
✅ Logging et débogage facilités
✅ Sécurité (masquer les stack traces en production)

---

## 9. Conteneur Web (Tomcat)

### Concepts Pratiqués

**Rôle du Conteneur**

- Gère le cycle de vie des servlets
- Implémente l'API Servlet
- Gère le multithreading
- Fournit les services (JNDI, sécurité, etc.)

**Tomcat Embarqué**

```java
Tomcat tomcat = new Tomcat();
tomcat.setPort(8080);
Context ctx = tomcat.addWebapp("/tp1", webappDir);
tomcat.start();
```

**Services Fournis**

- Thread pool pour les requêtes
- Session management
- Security realm
- Class loading isolé

### Apprentissage Clé

✅ Conteneur = Runtime environment pour les servlets
✅ Inversion de contrôle (IoC)
✅ Services prêts à l'emploi
✅ Configuration vs programmation

---

## 10. Protocole HTTP

### Concepts Pratiqués

**Structure Requête HTTP**

```
GET /tp1/hello?nom=Jean HTTP/1.1
Host: localhost:8080
User-Agent: Mozilla/5.0
Accept: text/html
```

**Structure Réponse HTTP**

```
HTTP/1.1 200 OK
Content-Type: text/html
Content-Length: 1234

<html>...</html>
```

**Codes de Statut Utilisés**

- 200 OK → Succès
- 403 Forbidden → Accès refusé
- 404 Not Found → Ressource inexistante
- 500 Internal Server Error → Erreur serveur

**En-têtes HTTP**

- Content-Type → Type MIME du contenu
- Allow → Méthodes HTTP supportées (OPTIONS)
- WWW-Authenticate → Demande d'authentification

### Apprentissage Clé

✅ HTTP = Protocole sans état (stateless)
✅ Méthodes HTTP et sémantique REST
✅ Codes de statut standardisés
✅ En-têtes pour métadonnées

---

## Patterns de Conception Utilisés

### 1. **MVC (Model-View-Controller)**

- **Model**: LotteryWinner, LotteryDAO
- **View**: JSP (greetings.jsp, index.jsp)
- **Controller**: Servlets (GreetingServlet, GreetingServletEnhanced)

### 2. **DAO (Data Access Object)**

- Abstraction de l'accès aux données
- Séparation logique métier/persistance

### 3. **Front Controller**

- Servlets comme point d'entrée unique
- Filtres pour le pré/post-traitement

### 4. **Transfer Object (TO/DTO)**

- LotteryWinner comme JavaBean
- Transport de données entre couches

---

## Comparaison: Avant/Après Extensions

| Aspect       | Version Initiale | Version Étendue                       |
| ------------ | ---------------- | ------------------------------------- |
| UI           | HTML statique    | JSP dynamique                         |
| Persistance  | Aucune           | MySQL + JDBC                          |
| Sécurité     | Aucune           | Auth BASIC + Rôles                    |
| Validation   | Aucune           | Filtre blacklist                      |
| HTTP Methods | GET, POST        | GET, POST, PUT, DELETE, HEAD, OPTIONS |
| Erreurs      | Pages par défaut | Pages personnalisées                  |
| Logging      | Aucun            | Filter de logging                     |

---

## Points Clés à Retenir

### Architecture

✅ **Séparation des responsabilités** entre tiers (Client, Web, Métier, Données)
✅ **Conteneur Web** gère le cycle de vie et fournit les services
✅ **Configuration déclarative** via web.xml

### Composants Web

✅ **Servlets** = Contrôleurs Java pour HTTP
✅ **JSP** = Vue dynamique (HTML + Java)
✅ **Filters** = Intercepteurs pour traitements transversaux

### Sécurité

✅ **Authentification** = Vérification d'identité
✅ **Autorisation** = Vérification de permissions (rôles)
✅ **Protection déclarative** via security-constraints

### Persistance

✅ **JDBC** = API Java pour accès aux BDD
✅ **DAO Pattern** = Encapsulation de la logique d'accès
✅ **PreparedStatement** = Protection contre injections SQL

### Gestion des Erreurs

✅ **Pages personnalisées** pour meilleure UX
✅ **Gestion centralisée** via web.xml
✅ **Distinction par code** (403, 404, 500) et par exception

---

## Évolutions Possibles

### Court Terme

- 🔄 Remplacer JDBC par JPA/Hibernate
- 🔄 Ajouter JSTL pour les JSP
- 🔄 Implémenter les sessions utilisateur
- 🔄 Ajouter la validation côté serveur

### Moyen Terme

- 🔄 Migration vers Spring MVC ou JSF
- 🔄 API REST avec JSON
- 🔄 Single Page Application (SPA)
- 🔄 WebSockets pour temps réel

### Long Terme

- 🔄 Microservices avec Spring Boot
- 🔄 Containerization avec Docker
- 🔄 Cloud deployment (AWS, Azure)
- 🔄 CI/CD Pipeline

---

## Conclusion

Ce TP a permis de mettre en pratique les concepts fondamentaux de JEE:

1. **Architecture multi-tiers** pour la séparation des préoccupations
2. **Servlets HTTP** pour le traitement des requêtes web
3. **JSP** pour la génération de contenu dynamique
4. **Filtres** pour les traitements transversaux
5. **Sécurité JEE** avec authentification et autorisation
6. **JDBC** pour la persistance des données
7. **web.xml** pour la configuration déclarative
8. **Gestion d'erreurs** personnalisée

Ces concepts constituent la **base de tout développement web Java** et sont toujours pertinents, même avec les frameworks modernes comme Spring Boot qui s'appuient sur ces mêmes fondations.

---

**Date**: Novembre 2025  
**Cours**: INE3 - Communication P2P en temps réel sur le web  
**Institution**: INPT
