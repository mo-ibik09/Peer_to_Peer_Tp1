<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Loterie Virtuelle - JSP</title>
    <style>
      body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        margin: 0;
        padding: 20px;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
      }
      .container {
        background: white;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        max-width: 500px;
        width: 100%;
      }
      h1 {
        color: #667eea;
        text-align: center;
        margin-bottom: 30px;
      }
      .form-group {
        margin-bottom: 20px;
      }
      label {
        display: block;
        margin-bottom: 8px;
        color: #333;
        font-weight: bold;
      }
      input[type="text"] {
        width: 100%;
        padding: 12px;
        border: 2px solid #ddd;
        border-radius: 5px;
        font-size: 16px;
        box-sizing: border-box;
        transition: border-color 0.3s;
      }
      input[type="text"]:focus {
        outline: none;
        border-color: #667eea;
      }
      .btn-submit {
        width: 100%;
        padding: 12px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 18px;
        font-weight: bold;
        cursor: pointer;
        transition: transform 0.2s;
      }
      .btn-submit:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
      }
      .info {
        text-align: center;
        margin-top: 20px;
        color: #666;
        font-size: 14px;
      }
      .user-info {
        background: #f8f9fa;
        padding: 10px;
        border-radius: 5px;
        margin-bottom: 20px;
        text-align: center;
      }
    </style>
  </head>
  <body>
    <div class="container">
      <h1>🎰 Loterie Virtuelle 🎰</h1>

      <% String currentUser = request.getRemoteUser(); if (currentUser != null)
      { %>
      <div class="user-info">
        Connecté en tant que: <strong><%= currentUser %></strong>
      </div>
      <% } %>

      <form action="<%= request.getContextPath() %>/hello" method="post">
        <div class="form-group">
          <label for="nom">Entrez votre nom pour tenter votre chance:</label>
          <input type="text" id="nom" name="nom" required placeholder="Votre
          nom..." value="<%= request.getParameter("nom") != null ?
          request.getParameter("nom") : "" %>">
        </div>

        <button type="submit" class="btn-submit">
          🎲 Tenter ma chance! 🎲
        </button>
      </form>

      <div class="info">
        <p>Vous pouvez gagner jusqu'à 10 millions de dollars!</p>
        <p><small>Généré avec JSP le <%= new java.util.Date() %></small></p>
      </div>
    </div>
  </body>
</html>
