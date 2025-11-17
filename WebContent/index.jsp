<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>TP1 - Tests et Démonstrations</title>
    <style>
      body {
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        margin: 0;
        padding: 20px;
      }
      .container {
        max-width: 1200px;
        margin: 0 auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
      }
      h1 {
        color: #667eea;
        text-align: center;
        border-bottom: 3px solid #667eea;
        padding-bottom: 15px;
      }
      h2 {
        color: #764ba2;
        margin-top: 30px;
        border-left: 5px solid #764ba2;
        padding-left: 15px;
      }
      .feature-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 20px;
        margin: 20px 0;
      }
      .feature-card {
        border: 2px solid #e0e0e0;
        border-radius: 8px;
        padding: 20px;
        transition: transform 0.3s, box-shadow 0.3s;
      }
      .feature-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
      }
      .feature-card h3 {
        color: #667eea;
        margin-top: 0;
      }
      .btn {
        display: inline-block;
        padding: 10px 20px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        text-decoration: none;
        border-radius: 5px;
        margin: 5px;
        transition: transform 0.2s;
      }
      .btn:hover {
        transform: scale(1.05);
      }
      .status {
        display: inline-block;
        padding: 5px 10px;
        border-radius: 3px;
        font-weight: bold;
        margin-left: 10px;
      }
      .status.success {
        background: #4caf50;
        color: white;
      }
      .status.warning {
        background: #ff9800;
        color: white;
      }
      .status.info {
        background: #2196f3;
        color: white;
      }
      code {
        background: #f4f4f4;
        padding: 2px 6px;
        border-radius: 3px;
        font-family: "Courier New", monospace;
      }
      .test-section {
        background: #f9f9f9;
        padding: 15px;
        margin: 10px 0;
        border-radius: 5px;
        border-left: 4px solid #667eea;
      }
      table {
        width: 100%;
        border-collapse: collapse;
        margin: 15px 0;
      }
      th,
      td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid #ddd;
      }
      th {
        background: #667eea;
        color: white;
      }
      tr:hover {
        background: #f5f5f5;
      }
      .info-box {
        background: #e3f2fd;
        border-left: 4px solid #2196f3;
        padding: 15px;
        margin: 15px 0;
      }
    </style>
  </head>
  <body>
    <div class="container">
      <h1>🎓 TP1 - Application JEE avec Servlets HTTP</h1>
      <div class="info-box">
        <strong>📅 Date:</strong> <%= new java.util.Date() %><br />
        <strong>👤 Session ID:</strong> <%= session.getId() %><br />
        <strong>🌐 Context Path:</strong> <%= request.getContextPath() %><br />
        <% if (request.getRemoteUser() != null) { %>
        <strong>✅ Utilisateur connecté:</strong> <%= request.getRemoteUser() %>
        <% } else { %>
        <strong>⚠️ Non authentifié</strong>
        <% } %>
      </div>

      <h2>📋 Fonctionnalités Implémentées</h2>

      <div class="feature-grid">
        <div class="feature-card">
          <h3>✅ 1. Application de Base</h3>
          <p>Formulaire HTML + Servlet simple</p>
          <a href="<%= request.getContextPath() %>/greetings.html" class="btn"
            >HTML Version</a
          >
          <a href="<%= request.getContextPath() %>/hello?nom=Test" class="btn"
            >Test GET</a
          >
        </div>

        <div class="feature-card">
          <h3>✅ 2. Base de Données MySQL</h3>
          <p>JDBC + DAO + Historique des gains</p>
          <span class="status warning">Nécessite MySQL</span>
          <br /><br />
          <a
            href="<%= request.getContextPath() %>/helloEnhanced?nom=TestDB"
            class="btn"
            >Test avec BDD</a
          >
        </div>

        <div class="feature-card">
          <h3>✅ 3. Sécurité par Rôles</h3>
          <p>Authentification BASIC + Role "tomcat"</p>
          <span class="status info">Auth requise</span>
          <br /><br />
          <a href="<%= request.getContextPath() %>/helloEnhanced" class="btn"
            >Zone Protégée</a
          >
        </div>

        <div class="feature-card">
          <h3>✅ 4. Filtre Liste Noire</h3>
          <p>Bloque: HACKER, ADMIN, ROOT, etc.</p>
          <a href="<%= request.getContextPath() %>/hello?nom=HACKER" class="btn"
            >Test Blocage</a
          >
        </div>

        <div class="feature-card">
          <h3>✅ 5. Pages JSP</h3>
          <p>Interface dynamique moderne</p>
          <a href="<%= request.getContextPath() %>/greetings.jsp" class="btn"
            >JSP Version</a
          >
        </div>

        <div class="feature-card">
          <h3>✅ 6. Toutes Méthodes HTTP</h3>
          <p>GET, POST, PUT, DELETE, HEAD, OPTIONS</p>
          <span class="status success">Complet</span>
        </div>

        <div class="feature-card">
          <h3>✅ 7. Gestion d'Erreurs</h3>
          <p>Pages 403, 404, 500 personnalisées</p>
          <a href="<%= request.getContextPath() %>/nonexistent" class="btn"
            >Test 404</a
          >
        </div>

        <div class="feature-card">
          <h3>✅ 8. Filtres de Logging</h3>
          <p>Journalisation des requêtes</p>
          <span class="status success">Actif</span>
        </div>
      </div>

      <h2>🧪 Tests Rapides</h2>

      <div class="test-section">
        <h3>Test 1: Application Simple</h3>
        <p>Testez la fonctionnalité de base sans authentification:</p>
        <a href="<%= request.getContextPath() %>/hello?nom=Jean" class="btn"
          >Test avec "Jean"</a
        >
        <a href="<%= request.getContextPath() %>/hello?nom=Marie" class="btn"
          >Test avec "Marie"</a
        >
      </div>

      <div class="test-section">
        <h3>Test 2: Filtre Liste Noire</h3>
        <p>Testez le blocage des noms blacklistés:</p>
        <a href="<%= request.getContextPath() %>/hello?nom=HACKER" class="btn"
          >❌ HACKER (bloqué)</a
        >
        <a
          href="<%= request.getContextPath() %>/hello?nom=TERRORIST"
          class="btn"
          >❌ TERRORIST (bloqué)</a
        >
        <a href="<%= request.getContextPath() %>/hello?nom=Dupont" class="btn"
          >✅ Dupont (autorisé)</a
        >
      </div>

      <div class="test-section">
        <h3>Test 3: Sécurité et Authentification</h3>
        <p>Testez l'accès aux ressources protégées (nécessite login):</p>
        <a
          href="<%= request.getContextPath() %>/helloEnhanced?nom=Admin"
          class="btn"
          >Zone Sécurisée</a
        >
        <p><small>Credentials: tomcat/tomcat ou admin/admin</small></p>
      </div>

      <h2>📊 Configuration des Utilisateurs</h2>

      <table>
        <tr>
          <th>Username</th>
          <th>Password</th>
          <th>Rôles</th>
          <th>Accès /helloEnhanced</th>
        </tr>
        <tr>
          <td>tomcat</td>
          <td>tomcat</td>
          <td>tomcat</td>
          <td><span class="status success">✓ Autorisé</span></td>
        </tr>
        <tr>
          <td>admin</td>
          <td>admin</td>
          <td>tomcat, admin</td>
          <td><span class="status success">✓ Autorisé</span></td>
        </tr>
        <tr>
          <td>guest</td>
          <td>guest</td>
          <td>guest</td>
          <td><span class="status warning">✗ Refusé</span></td>
        </tr>
      </table>

      <h2>🔧 Méthodes HTTP Supportées</h2>

      <table>
        <tr>
          <th>Méthode</th>
          <th>URL</th>
          <th>Description</th>
          <th>Auth</th>
        </tr>
        <tr>
          <td><code>GET</code></td>
          <td>/hello</td>
          <td>Récupère les données de loterie</td>
          <td>Non</td>
        </tr>
        <tr>
          <td><code>POST</code></td>
          <td>/hello</td>
          <td>Soumet un nouveau gain</td>
          <td>Non</td>
        </tr>
        <tr>
          <td><code>GET/POST</code></td>
          <td>/helloEnhanced</td>
          <td>Version avec base de données</td>
          <td>Oui</td>
        </tr>
        <tr>
          <td><code>PUT</code></td>
          <td>/helloEnhanced</td>
          <td>Met à jour un gain (JSON)</td>
          <td>Oui</td>
        </tr>
        <tr>
          <td><code>DELETE</code></td>
          <td>/helloEnhanced</td>
          <td>Supprime un gain</td>
          <td>Oui</td>
        </tr>
        <tr>
          <td><code>HEAD</code></td>
          <td>/helloEnhanced</td>
          <td>Récupère les en-têtes uniquement</td>
          <td>Oui</td>
        </tr>
        <tr>
          <td><code>OPTIONS</code></td>
          <td>/helloEnhanced</td>
          <td>Liste les méthodes supportées</td>
          <td>Oui</td>
        </tr>
      </table>

      <h2>📝 Commandes cURL pour Tests</h2>

      <div class="test-section">
        <h4>GET Request:</h4>
        <code>curl http://localhost:8080/tp1/hello?nom=Test</code>

        <h4>POST Request:</h4>
        <code>curl -X POST -d "nom=Test" http://localhost:8080/tp1/hello</code>

        <h4>OPTIONS (avec auth):</h4>
        <code
          >curl -X OPTIONS http://localhost:8080/tp1/helloEnhanced -u
          tomcat:tomcat</code
        >

        <h4>HEAD (avec auth):</h4>
        <code
          >curl -I http://localhost:8080/tp1/helloEnhanced?nom=Test -u
          tomcat:tomcat</code
        >

        <h4>PUT (avec auth):</h4>
        <code
          >curl -X PUT
          "http://localhost:8080/tp1/helloEnhanced?nom=Test&montant=5.5" -u
          tomcat:tomcat</code
        >
      </div>

      <h2>🎯 Navigation</h2>

      <div style="text-align: center; margin: 30px 0">
        <a href="<%= request.getContextPath() %>/greetings.jsp" class="btn"
          >🎰 Jouer (JSP)</a
        >
        <a href="<%= request.getContextPath() %>/greetings.html" class="btn"
          >📝 Jouer (HTML)</a
        >
        <a
          href="<%= request.getContextPath() %>/helloEnhanced?nom=TestUser"
          class="btn"
          >🔐 Version Sécurisée</a
        >
      </div>

      <div class="info-box">
        <strong>📚 Documentation:</strong> Consultez le fichier
        <code>README.md</code> pour plus de détails sur l'architecture et les
        concepts JEE pratiqués.
      </div>
    </div>
  </body>
</html>
