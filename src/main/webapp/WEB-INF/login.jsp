<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - SmartRoomBooking</title>
    <style>
        body { font-family: Arial; background: #f0f0f0; }
        .login-box { width: 300px; margin: 100px auto; padding: 20px; background: white; border-radius: 8px; box-shadow: 0 0 10px #aaa; }
        input { width: 100%; padding: 10px; margin: 10px 0; }
        button { width: 100%; padding: 10px; background: #4CAF50; color: white; border: none; border-radius: 4px; }
        .error { color: red; }
    </style>
</head>
<body>
    <div class="login-box">
        <h2>Connexion</h2>

        <c:if test="${not empty error}">
            <p class="error">${error}</p>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <input type="text" name="username" placeholder="Nom d'utilisateur" required />
            <input type="password" name="password" placeholder="Mot de passe" required />
            <button type="submit">Se connecter</button>
        </form>
    </div>
</body>
</html>
