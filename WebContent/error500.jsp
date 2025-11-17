<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Erreur 500 - Erreur Serveur</title>
    <style>
      body {
        font-family: Arial, sans-serif;
        background-color: #f0f0f0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
      }
      .error-container {
        text-align: center;
        background: white;
        padding: 50px;
        border-radius: 10px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      }
      h1 {
        font-size: 72px;
        color: #e74c3c;
        margin: 0;
      }
      h2 {
        color: #333;
      }
      p {
        color: #666;
        font-size: 18px;
      }
      a {
        display: inline-block;
        margin-top: 20px;
        padding: 10px 20px;
        background-color: #3498db;
        color: white;
        text-decoration: none;
        border-radius: 5px;
      }
      a:hover {
        background-color: #2980b9;
      }
    </style>
  </head>
  <body>
    <div class="error-container">
      <h1>500</h1>
      <h2>Erreur Interne du Serveur</h2>
      <p>Une erreur s'est produite lors du traitement de votre demande.</p>
      <p>Veuillez réessayer plus tard.</p>
      <a href="<%= request.getContextPath() %>/greetings.jsp"
        >Retour à l'accueil</a
      >
    </div>
  </body>
</html>
