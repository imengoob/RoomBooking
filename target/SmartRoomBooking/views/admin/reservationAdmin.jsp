<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.smartroombooking.entities.Reservation" %>
<%@ page import="com.smartroombooking.entities.User" %>

<%
    User currentUser = (User) session.getAttribute("currentUser");
    List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Réservations - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        /* Back Button */
.back-button {
    position: fixed;
    top: 30px;
    left: 30px;
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(10px);
    color: #667eea;
    padding: 14px 28px;
    border: 2px solid #667eea;
    border-radius: 15px;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    gap: 10px;
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
    z-index: 1000;
    animation: slideInLeft 0.6s ease;
    text-decoration: none;
}

@keyframes slideInLeft {
    from {
        opacity: 0;
        transform: translateX(-50px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

.back-button:hover {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    transform: translateY(-3px);
    box-shadow: 0 12px 35px rgba(102, 126, 234, 0.5);
}

.back-button i {
    font-size: 18px;
    transition: transform 0.3s ease;
}

.back-button:hover i {
    transform: translateX(-5px);
}

@media (max-width: 768px) {
    .back-button {
        top: 15px;
        left: 15px;
        padding: 12px 20px;
        font-size: 14px;
    }
}

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 30px 20px;
            position: relative;
            overflow-x: hidden;
        }

        /* Animated Background */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 50%, rgba(255, 255, 255, 0.1) 0%, transparent 50%),
                radial-gradient(circle at 80% 20%, rgba(255, 255, 255, 0.1) 0%, transparent 50%),
                radial-gradient(circle at 40% 80%, rgba(255, 255, 255, 0.1) 0%, transparent 50%);
            pointer-events: none;
            z-index: 0;
            animation: bgShift 20s ease infinite;
        }

        @keyframes bgShift {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.8; }
        }

        .container {
            max-width: 1600px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        /* Header Section */
        .header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 25px;
            padding: 40px 50px;
            margin-bottom: 30px;
            box-shadow: 0 25px 70px rgba(0, 0, 0, 0.3);
            display: flex;
            justify-content: space-between;
            align-items: center;
            animation: slideDown 0.6s ease;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .header-icon {
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.05);
            }
        }

        .header-icon i {
            font-size: 32px;
            color: white;
        }

        .header-title h1 {
            font-size: 36px;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 5px;
        }

        .header-title p {
            color: #64748b;
            font-size: 15px;
            font-weight: 500;
        }

        .header-stats {
            display: flex;
            gap: 30px;
        }

        .stat-box {
            text-align: center;
            padding: 15px 25px;
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            border-radius: 15px;
            border: 2px solid rgba(102, 126, 234, 0.2);
        }

        .stat-box .number {
            font-size: 28px;
            font-weight: 800;
            color: #667eea;
            display: block;
        }

        .stat-box .label {
            font-size: 12px;
            color: #64748b;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Alert Messages */
        .alert {
            padding: 18px 30px;
            border-radius: 15px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 15px;
            font-weight: 600;
            animation: slideIn 0.5s ease;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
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

        .alert i {
            font-size: 24px;
        }

        .alert-error {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
        }

        .alert-success {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
        }

        /* Table Card */
        .table-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 25px;
            padding: 40px;
            box-shadow: 0 25px 70px rgba(0, 0, 0, 0.3);
            animation: fadeInUp 0.6s ease 0.2s both;
            border: 1px solid rgba(255, 255, 255, 0.3);
            overflow-x: auto;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 3px solid #667eea;
        }

        .table-header h2 {
            font-size: 24px;
            color: #2d3748;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .table-header h2 i {
            color: #667eea;
        }

        .filter-buttons {
            display: flex;
            gap: 10px;
        }

        .filter-btn {
            padding: 10px 20px;
            border: 2px solid #e2e8f0;
            background: white;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            color: #64748b;
        }

        .filter-btn:hover {
            border-color: #667eea;
            color: #667eea;
            transform: translateY(-2px);
        }

        .filter-btn.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-color: #667eea;
            color: white;
        }

        /* Table Styles */
        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 15px;
        }

        thead tr {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.3);
        }

        thead th {
            padding: 20px 18px;
            text-align: left;
            font-weight: 700;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        thead th:first-child {
            border-radius: 15px 0 0 15px;
            padding-left: 30px;
        }

        thead th:last-child {
            border-radius: 0 15px 15px 0;
            padding-right: 30px;
        }

        tbody tr {
            background: white;
            transition: all 0.3s ease;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.05);
        }

        tbody tr:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.2);
        }

        tbody td {
            padding: 22px 18px;
            color: #2d3748;
            font-size: 14px;
            font-weight: 500;
            border: none;
        }

        tbody tr td:first-child {
            border-radius: 15px 0 0 15px;
            padding-left: 30px;
            font-weight: 700;
            color: #667eea;
            font-size: 16px;
        }

        tbody tr td:last-child {
            border-radius: 0 15px 15px 0;
            padding-right: 30px;
        }

        /* Status Badges */
        .status-badge {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: inline-block;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
        }

        .status-pending {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
            color: white;
        }

        .status-confirmed {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
        }

        .status-cancelled {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .action-btn {
            padding: 10px 20px;
            border: none;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.15);
        }

        .action-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .action-btn:not(:disabled):hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.25);
        }

        .btn-confirm {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
        }

        .btn-cancel {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
        }

        .action-btn i {
            font-size: 14px;
        }

        /* Info Icons */
        .info-cell {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .info-cell i {
            color: #667eea;
            font-size: 16px;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #64748b;
        }

        .empty-state i {
            font-size: 64px;
            color: #e2e8f0;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            font-size: 24px;
            margin-bottom: 10px;
            color: #2d3748;
        }

        /* Responsive */
        @media (max-width: 1200px) {
            .header {
                flex-direction: column;
                gap: 25px;
                text-align: center;
            }

            .header-stats {
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 768px) {
            body {
                padding: 15px;
            }

            .header {
                padding: 25px;
            }

            .header-title h1 {
                font-size: 24px;
            }

            .header-stats {
                flex-direction: column;
                gap: 15px;
            }

            .table-card {
                padding: 20px;
            }

            .table-header {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }

            .filter-buttons {
                width: 100%;
                flex-wrap: wrap;
            }

            table {
                font-size: 12px;
            }

            thead th,
            tbody td {
                padding: 12px 10px;
            }

            .action-buttons {
                flex-direction: column;
            }

            .action-btn {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
<body>
    <!-- Back to Dashboard Button -->
    <a href="<%= request.getContextPath() %>/views/admin/admin_dashboard.jsp" class="back-button">
        <i class="fas fa-arrow-left"></i>
        <span>Retour au Dashboard</span>
    </a>

    <div class="container">
    <div class="container">
        <!-- Header -->
        <div class="header">
            <div class="header-left">
                <div class="header-icon">
                
                    <i class="fas fa-calendar-check"></i>
                </div>
               
                <div class="header-title">
                
                    <h1>Gestion des Réservations</h1>
                    <p>Administrez toutes les réservations de la plateforme</p>
                </div>
            </div>
            <div class="header-stats">
                <div class="stat-box">
                    <span class="number"><%= reservations != null ? reservations.size() : 0 %></span>
                    <span class="label">Total</span>
                </div>
                <div class="stat-box">
                    <span class="number">
                        <%= reservations != null ? reservations.stream().filter(r -> r.getStatus().name().equals("PENDING")).count() : 0 %>
                    </span>
                    <span class="label">En Attente</span>
                </div>
                <div class="stat-box">
                    <span class="number">
                        <%= reservations != null ? reservations.stream().filter(r -> r.getStatus().name().equals("CONFIRMED")).count() : 0 %>
                    </span>
                    <span class="label">Confirmées</span>
                </div>
            </div>
        </div>

        <!-- Alert Messages -->
        <% if (error != null) { %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i>
                <span><%= error %></span>
            </div>
        <% } %>

        <% if (success != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                <span><%= success %></span>
            </div>
        <% } %>

        <!-- Table Card -->
        <div class="table-card">
            <div class="table-header">
                <h2>
                    <i class="fas fa-list-ul"></i>
                    Liste des Réservations
                </h2>
                <div class="filter-buttons">
                    <button class="filter-btn active">
                        <i class="fas fa-th"></i> Toutes
                    </button>
                    <button class="filter-btn">
                        <i class="fas fa-clock"></i> En Attente
                    </button>
                    <button class="filter-btn">
                        <i class="fas fa-check"></i> Confirmées
                    </button>
                    <button class="filter-btn">
                        <i class="fas fa-times"></i> Annulées
                    </button>
                </div>
            </div>

            <% if (reservations != null && !reservations.isEmpty()) { %>
                <table>
                    <thead>
                        <tr>
                            <th><i class="fas fa-hashtag"></i> ID</th>
                            <th><i class="fas fa-door-open"></i> Salle</th>
                            <th><i class="fas fa-user"></i> Utilisateur</th>
                            <th><i class="fas fa-calendar-plus"></i> Début</th>
                            <th><i class="fas fa-calendar-minus"></i> Fin</th>
                            <th><i class="fas fa-info-circle"></i> Status</th>
                            <th><i class="fas fa-cog"></i> Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Reservation r : reservations) { %>
                            <tr>
                                <td>#<%= r.getId() %></td>
                                <td>
                                    <div class="info-cell">
                                        <i class="fas fa-door-open"></i>
                                        <%= r.getRoom().getName() %>
                                    </div>
                                </td>
                                <td>
                                    <div class="info-cell">
                                        <i class="fas fa-user-circle"></i>
                                        <%= r.getUser().getUsername() %>
                                    </div>
                                </td>
                                <td>
                                    <div class="info-cell">
                                        <i class="fas fa-calendar"></i>
                                        <%= r.getStartDatetime() %>
                                    </div>
                                </td>
                                <td>
                                    <div class="info-cell">
                                        <i class="fas fa-calendar"></i>
                                        <%= r.getEndDatetime() %>
                                    </div>
                                </td>
                                <td>
                                    <span class="status-badge status-<%= r.getStatus().name().toLowerCase() %>">
                                        <%= r.getStatus().getDisplayName() %>
                                    </span>
                                </td>
                                <td>
                                    <div class="action-buttons">
                                        <form method="post" action="<%= request.getContextPath() %>/reservationAdmin" style="display:inline;">
                                            <input type="hidden" name="action" value="confirm"/>
                                            <input type="hidden" name="id" value="<%= r.getId() %>"/>
                                            <button type="submit" 
                                                    class="action-btn btn-confirm" 
                                                    <%= !r.getStatus().name().equals("PENDING") ? "disabled" : "" %>>
                                                <i class="fas fa-check"></i>
                                                Confirmer
                                            </button>
                                        </form>

                                        <form method="post" action="<%= request.getContextPath() %>/reservationAdmin" style="display:inline;">
                                            <input type="hidden" name="action" value="cancel"/>
                                            <input type="hidden" name="id" value="<%= r.getId() %>"/>
                                            <button type="submit" 
                                                    class="action-btn btn-cancel" 
                                                    <%= r.getStatus().name().equals("CANCELLED") ? "disabled" : "" %>>
                                                <i class="fas fa-times"></i>
                                                Annuler
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <div class="empty-state">
                    <i class="fas fa-inbox"></i>
                    <h3>Aucune réservation</h3>
                    <p>Il n'y a actuellement aucune réservation dans le système.</p>
                </div>
            <% } %>
        </div>
    </div>

    <script>
        // Filter buttons functionality (client-side filtering)
        document.querySelectorAll('.filter-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
                this.classList.add('active');
            });
        });
    </script>
</body>
</html>