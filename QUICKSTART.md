# Guide de Démarrage Rapide - TP1

## 🚀 Lancement Rapide

### 1. Démarrer le serveur

```powershell
cd C:\Users\peacemaker\Desktop\tp1
java -cp "lib\*;WebContent\WEB-INF\classes" launcher.EmbeddedTomcat
```

### 2. Accéder à l'application

Ouvrir dans le navigateur: **http://localhost:8080/tp1/**

## 📋 URLs Principales

| URL                                      | Description               | Auth? |
| ---------------------------------------- | ------------------------- | ----- |
| http://localhost:8080/tp1/               | Page d'accueil avec tests | Non   |
| http://localhost:8080/tp1/greetings.jsp  | Formulaire JSP moderne    | Non   |
| http://localhost:8080/tp1/greetings.html | Formulaire HTML original  | Non   |
| http://localhost:8080/tp1/hello          | Servlet simple            | Non   |
| http://localhost:8080/tp1/helloEnhanced  | Servlet avec BDD          | Oui   |

## 🔐 Comptes de Test

### Accès Autorisé (rôle "tomcat")

- Username: `tomcat` / Password: `tomcat`
- Username: `admin` / Password: `admin`

### Accès Refusé

- Username: `guest` / Password: `guest` (mauvais rôle)

## 🧪 Tests Rapides

### Test 1: Application de Base

```
http://localhost:8080/tp1/hello?nom=Jean
```

### Test 2: Filtre Liste Noire (sera bloqué)

```
http://localhost:8080/tp1/hello?nom=HACKER
http://localhost:8080/tp1/hello?nom=TERRORIST
```

### Test 3: Version Sécurisée avec BDD

```
http://localhost:8080/tp1/helloEnhanced?nom=TestUser
```

_Entrer: tomcat/tomcat_

### Test 4: Page d'Erreur 404

```
http://localhost:8080/tp1/pageinexistante
```

## 🎯 Fonctionnalités Implémentées

✅ **Extension 1**: MySQL + JDBC (DAO pattern)
✅ **Extension 2**: Sécurité par rôle "tomcat"
✅ **Extension 3**: Filtre liste noire
✅ **Extension 4**: Pages JSP dynamiques
✅ **Extension 5**: Toutes méthodes HTTP (GET, POST, PUT, DELETE, HEAD, OPTIONS)
✅ **Extension 6**: Gestion erreurs 403, 404, 500
✅ **Extension 7**: Documentation complète (README.md)

## 📝 Commandes cURL

### GET

```bash
curl http://localhost:8080/tp1/hello?nom=Test
```

### POST

```bash
curl -X POST -d "nom=Test" http://localhost:8080/tp1/hello
```

### OPTIONS (avec authentification)

```bash
curl -X OPTIONS http://localhost:8080/tp1/helloEnhanced -u tomcat:tomcat
```

### HEAD (avec authentification)

```bash
curl -I http://localhost:8080/tp1/helloEnhanced?nom=Test -u tomcat:tomcat
```

## 🗄️ Configuration MySQL (Optionnelle)

Si vous voulez tester avec la vraie base de données:

1. Installer MySQL
2. Exécuter le script:

```sql
mysql -u root -p < database\schema.sql
```

3. Modifier les credentials dans `src\exple1\dao\LotteryDAO.java`:

```java
private static final String DB_USER = "root";
private static final String DB_PASSWORD = "votre_password";
```

4. Recompiler:

```powershell
javac -cp "lib\*" -d "WebContent\WEB-INF\classes" src\exple1\dao\*.java src\exple1\*.java
```

## 📦 Structure des Fichiers Clés

```
tp1/
├── WebContent/
│   ├── index.jsp              → Page de tests et démos
│   ├── greetings.jsp          → Formulaire JSP moderne
│   ├── greetings.html         → Formulaire HTML original
│   ├── error403.jsp           → Page erreur accès interdit
│   ├── error404.jsp           → Page erreur non trouvé
│   ├── error500.jsp           → Page erreur serveur
│   └── WEB-INF/
│       ├── web.xml            → Configuration complète
│       └── classes/           → Classes compilées
├── src/
│   ├── exple1/
│   │   ├── GreetingServlet.java           → Version originale
│   │   ├── GreetingServletEnhanced.java   → Avec BDD + tous HTTP
│   │   ├── dao/                           → Accès base de données
│   │   └── filter/                        → Filtres (blacklist, logging)
│   └── launcher/
│       └── EmbeddedTomcat.java            → Serveur embarqué
├── database/
│   └── schema.sql             → Schéma MySQL
└── README.md                  → Documentation complète
```

## 🛠️ Recompilation

Si vous modifiez le code Java:

```powershell
# Compiler tout
javac -cp "lib\servlet-api.jar;lib\mysql-connector.jar" -d "WebContent\WEB-INF\classes" src\exple1\*.java src\exple1\dao\*.java src\exple1\filter\*.java

# Redémarrer le serveur
java -cp "lib\*;WebContent\WEB-INF\classes" launcher.EmbeddedTomcat
```

## 📚 Concepts JEE Couverts

1. **Servlets HTTP** - Extension HttpServlet
2. **Méthodes HTTP** - GET, POST, PUT, DELETE, HEAD, OPTIONS
3. **JSP** - JavaServer Pages avec EL
4. **Filtres** - Filter interface, chaining
5. **Sécurité** - BASIC auth, roles, constraints
6. **JDBC** - Database access, DAO pattern
7. **Error Handling** - Custom error pages
8. **web.xml** - Deployment descriptor

## 💡 Astuces

- Les filtres s'exécutent dans l'ordre: Logging → Blacklist → Security → Servlet
- Les pages JSP sont compilées automatiquement au premier accès
- La liste noire est configurable dans web.xml (paramètre blacklist)
- Les logs des requêtes apparaissent dans la console du serveur

## 🐛 Dépannage

**Problème**: Port 8080 déjà utilisé

```powershell
# Trouver le processus
netstat -ano | findstr :8080
# Tuer le processus (remplacer PID)
taskkill /PID <PID> /F
```

**Problème**: Classes non trouvées

```powershell
# Vérifier la compilation
Get-ChildItem -Recurse "WebContent\WEB-INF\classes" -Filter "*.class"
```

**Problème**: Erreur MySQL

- Sans MySQL, l'application fonctionne mais sans historique
- Ou installer MySQL et configurer LotteryDAO.java

## 📞 Support

Consultez le README.md complet pour plus de détails sur l'architecture et les extensions.
