<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.smartroombooking.service.UserService" %>
<%@ page import="com.smartroombooking.entities.User" %>
<%@ page import="java.util.List" %>

<%
    UserService userService = new UserService();
    List<User> users = userService.getAllUsers();

    String message = "";

    // Ajouter un utilisateur
    if(request.getParameter("action") != null && request.getParameter("action").equals("add")) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");

        userService.createUser(username, password, email, fullName, phone, role);
        message = "Utilisateur ajouté avec succès !";
        users = userService.getAllUsers(); // reload
    }

    // Modifier un utilisateur
    if(request.getParameter("action") != null && request.getParameter("action").equals("edit")) {
        Long id = Long.parseLong(request.getParameter("id"));
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");

        userService.updateUser(id, username, email, fullName, phone, role);
        message = "Utilisateur modifié avec succès !";
        users = userService.getAllUsers(); // reload
    }

    // Supprimer un utilisateur
    if(request.getParameter("action") != null && request.getParameter("action").equals("delete")) {
        Long id = Long.parseLong(request.getParameter("id"));
        userService.deleteUser(id);
        message = "Utilisateur supprimé avec succès !";
        users = userService.getAllUsers(); // reload
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gérer Utilisateurs - Room Booking</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
            position: relative;
            overflow-x: hidden;
        }

        /* Animated background particles */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 50%, rgba(255, 255, 255, 0.1) 0%, transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(255, 255, 255, 0.1) 0%, transparent 50%);
            pointer-events: none;
            z-index: 0;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        /* Header */
        .header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px 40px;
            margin-bottom: 30px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            display: flex;
            justify-content: space-between;
            align-items: center;
            animation: slideDown 0.6s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header h1 {
            color: #2d3748;
            font-size: 32px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .header h1 i {
            color: #667eea;
            font-size: 36px;
        }

        .back-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 30px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }

        .back-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 25px rgba(102, 126, 234, 0.6);
        }

        /* Success Message */
        .success-message {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            padding: 18px 30px;
            border-radius: 15px;
            margin-bottom: 30px;
            display: <%= message.isEmpty() ? "none" : "flex" %>;
            align-items: center;
            gap: 15px;
            box-shadow: 0 10px 30px rgba(16, 185, 129, 0.3);
            animation: slideIn 0.5s ease;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .success-message i {
            font-size: 24px;
        }

        /* Form Card */
        .form-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 30px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: fadeInUp 0.6s ease 0.2s both;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .form-card h2 {
            color: #2d3748;
            font-size: 24px;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: 20px;
            border-bottom: 3px solid #667eea;
        }

        .form-card h2 i {
            color: #667eea;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 25px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group label {
            color: #4a5568;
            font-weight: 600;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group label i {
            color: #667eea;
            font-size: 16px;
        }

        .form-group input,
        .form-group select {
            padding: 14px 18px;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            font-size: 15px;
            font-family: 'Inter', sans-serif;
            transition: all 0.3s ease;
            background: white;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .submit-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 16px 40px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
            display: flex;
            align-items: center;
            gap: 10px;
            justify-content: center;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 25px rgba(102, 126, 234, 0.6);
        }

        /* Table Card */
        .table-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: fadeInUp 0.6s ease 0.4s both;
            overflow-x: auto;
        }

        .table-card h2 {
            color: #2d3748;
            font-size: 24px;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: 20px;
            border-bottom: 3px solid #667eea;
        }

        .table-card h2 i {
            color: #667eea;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 12px;
        }

        thead tr {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        thead th {
            padding: 18px 15px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        thead th:first-child {
            border-radius: 12px 0 0 12px;
        }

        thead th:last-child {
            border-radius: 0 12px 12px 0;
        }

        tbody tr {
            background: white;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        tbody tr:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.2);
        }

        tbody td {
            padding: 15px;
            border: none;
        }

        tbody tr td:first-child {
            border-radius: 12px 0 0 12px;
            font-weight: 600;
            color: #667eea;
        }

        tbody tr td:last-child {
            border-radius: 0 12px 12px 0;
        }

        tbody input[type="text"],
        tbody input[type="email"],
        tbody select {
            padding: 10px 12px;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 14px;
            font-family: 'Inter', sans-serif;
            width: 100%;
            transition: all 0.3s ease;
        }

        tbody input:focus,
        tbody select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .action-buttons {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .edit-btn {
            background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .edit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(59, 130, 246, 0.4);
        }

        .delete-btn {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .delete-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.4);
        }

        .role-badge {
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .role-admin {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
            color: white;
        }

        .role-user {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
        }

        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                gap: 20px;
                text-align: center;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .table-card {
                padding: 20px;
            }

            table {
                font-size: 12px;
            }

            .action-buttons {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>
                <i class="fas fa-users-cog"></i>
                Gestion des Utilisateurs
            </h1>
            <a href="admin_dashboard.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i>
                Retour au Dashboard
            </a>
        </div>

        <!-- Success Message -->
        <% if(!message.isEmpty()) { %>
        <div class="success-message">
            <i class="fas fa-check-circle"></i>
            <span><%= message %></span>
        </div>
        <% } %>

        <!-- Add User Form -->
        <div class="form-card">
            <h2>
                <i class="fas fa-user-plus"></i>
                Ajouter un nouvel utilisateur
            </h2>
            <form method="post" action="users.jsp?action=add">
                <div class="form-grid">
                    <div class="form-group">
                        <label>
                            <i class="fas fa-user"></i>
                            Nom d'utilisateur
                        </label>
                        <input type="text" name="username" required placeholder="Entrez le nom d'utilisateur"/>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fas fa-lock"></i>
                            Mot de passe
                        </label>
                        <input type="password" name="password" required placeholder="Entrez le mot de passe"/>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fas fa-envelope"></i>
                            Email
                        </label>
                        <input type="email" name="email" required placeholder="exemple@email.com"/>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fas fa-id-card"></i>
                            Nom complet
                        </label>
                        <input type="text" name="fullName" required placeholder="Nom et prénom"/>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fas fa-phone"></i>
                            Téléphone
                        </label>
                        <input type="text" name="phone" placeholder="+216 XX XXX XXX"/>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fas fa-user-tag"></i>
                            Rôle
                        </label>
                        <select name="role">
                            <option value="USER">Utilisateur</option>
                            <option value="ADMIN">Administrateur</option>
                        </select>
                    </div>
                </div>
                <button type="submit" class="submit-btn">
                    <i class="fas fa-plus-circle"></i>
                    Ajouter l'utilisateur
                </button>
            </form>
        </div>

        <!-- Users Table -->
        <div class="table-card">
            <h2>
                <i class="fas fa-list-ul"></i>
                Liste des utilisateurs (<%= users.size() %>)
            </h2>
            <table>
                <thead>
                    <tr>
                        <th><i class="fas fa-hashtag"></i> ID</th>
                        <th><i class="fas fa-user"></i> Nom d'utilisateur</th>
                        <th><i class="fas fa-envelope"></i> Email</th>
                        <th><i class="fas fa-id-card"></i> Nom complet</th>
                        <th><i class="fas fa-phone"></i> Téléphone</th>
                        <th><i class="fas fa-user-tag"></i> Rôle</th>
                        <th><i class="fas fa-cog"></i> Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for(User user : users) {
                    %>
                    <tr>
                        <form method="post" action="users.jsp?action=edit">
                            <td>
                                #<%= user.getId() %>
                                <input type="hidden" name="id" value="<%= user.getId() %>"/>
                            </td>
                            <td>
                                <input type="text" name="username" value="<%= user.getUsername() %>"/>
                            </td>
                            <td>
                                <input type="email" name="email" value="<%= user.getEmail() %>"/>
                            </td>
                            <td>
                                <input type="text" name="fullName" value="<%= user.getFullName() %>"/>
                            </td>
                            <td>
                                <input type="text" name="phone" value="<%= user.getPhone() %>"/>
                            </td>
                            <td>
                                <select name="role">
                                    <option value="USER" <%= user.getRole() == User.UserRole.USER ? "selected" : "" %>>USER</option>
                                    <option value="ADMIN" <%= user.getRole() == User.UserRole.ADMIN ? "selected" : "" %>>ADMIN</option>
                                </select>
                            </td>
                            <td>
                                <div class="action-buttons">
                                    <button type="submit" class="edit-btn">
                                        <i class="fas fa-edit"></i>
                                        Modifier
                                    </button>
                                    <a href="users.jsp?action=delete&id=<%= user.getId() %>" 
                                       class="delete-btn" 
                                       onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur ?')">
                                        <i class="fas fa-trash"></i>
                                        Supprimer
                                    </a>
                                </div>
                            </td>
                        </form>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>