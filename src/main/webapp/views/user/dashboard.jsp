<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard -RoomBooking</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', 'Segoe UI', sans-serif;
            background: #f5f7fa;
            min-height: 100vh;
        }

        /* Sidebar Navigation */
        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            width: 280px;
            height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 30px 0;
            z-index: 1000;
            box-shadow: 4px 0 20px rgba(0,0,0,0.1);
        }

        .logo-container {
            padding: 0 30px 30px;
            border-bottom: 1px solid rgba(255,255,255,0.2);
            margin-bottom: 30px;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            color: white;
            font-size: 24px;
            font-weight: 700;
        }

        .logo i {
            font-size: 32px;
        }

        .nav-menu {
            padding: 0 15px;
        }

        .nav-item {
            margin-bottom: 8px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px 20px;
            color: rgba(255,255,255,0.8);
            text-decoration: none;
            border-radius: 12px;
            transition: all 0.3s;
            font-size: 15px;
        }

        .nav-link:hover, .nav-link.active {
            background: rgba(255,255,255,0.15);
            color: white;
            transform: translateX(5px);
        }

        .nav-link i {
            font-size: 20px;
            width: 24px;
        }

        .user-profile {
            position: absolute;
            bottom: 30px;
            left: 15px;
            right: 15px;
            padding: 20px;
            background: rgba(255,255,255,0.1);
            border-radius: 12px;
            backdrop-filter: blur(10px);
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 15px;
        }

        .user-avatar {
            width: 45px;
            height: 45px;
            border-radius: 50%;
            background: white;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #667eea;
            font-weight: bold;
            font-size: 18px;
        }

        .user-details h4 {
            color: white;
            font-size: 15px;
            margin-bottom: 3px;
        }

        .user-details p {
            color: rgba(255,255,255,0.7);
            font-size: 12px;
        }

        .logout-btn {
            width: 100%;
            background: rgba(255,255,255,0.2);
            color: white;
            border: none;
            padding: 10px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 14px;
            font-weight: 600;
        }

        .logout-btn:hover {
            background: rgba(255,255,255,0.3);
        }

        /* Main Content */
        .main-content {
            margin-left: 280px;
            padding: 30px;
            min-height: 100vh;
        }

        /* Top Bar */
        .top-bar {
            background: white;
            border-radius: 16px;
            padding: 25px 30px;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .welcome-section h1 {
            font-size: 28px;
            color: #2c3e50;
            margin-bottom: 8px;
            font-weight: 700;
        }

        .welcome-section p {
            color: #7f8c8d;
            font-size: 14px;
        }

        .top-actions {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .search-box {
            position: relative;
        }

        .search-box input {
            padding: 12px 45px 12px 20px;
            border: 2px solid #e8eaf0;
            border-radius: 12px;
            width: 300px;
            font-size: 14px;
            transition: all 0.3s;
        }

        .search-box input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .search-box i {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
        }

        .notification-btn {
            position: relative;
            width: 45px;
            height: 45px;
            border-radius: 12px;
            background: #f8f9fa;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .notification-btn:hover {
            background: #e9ecef;
        }

        .notification-badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background: #dc3545;
            color: white;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            font-size: 11px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            border-radius: 16px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 20px;
        }

        .stat-icon {
            width: 55px;
            height: 55px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
        }

        .icon-purple { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .icon-green { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); color: white; }
        .icon-orange { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); color: white; }
        .icon-blue { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); color: white; }

        .stat-content h3 {
            font-size: 32px;
            color: #2c3e50;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .stat-content p {
            color: #7f8c8d;
            font-size: 14px;
        }

        .stat-trend {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 13px;
            color: #27ae60;
            font-weight: 600;
        }

        .stat-trend.down {
            color: #e74c3c;
        }

        /* Main Grid Layout */
        .dashboard-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 30px;
            margin-bottom: 30px;
        }

        /* Quick Actions */
        .section-card {
            background: white;
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .section-title {
            font-size: 20px;
            color: #2c3e50;
            margin-bottom: 25px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .action-buttons {
            display: grid;
            gap: 15px;
        }

        .action-btn {
            display: flex;
            align-items: center;
            gap: 20px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 12px;
            text-decoration: none;
            transition: all 0.3s;
            border: 2px solid transparent;
        }

        .action-btn:hover {
            background: white;
            border-color: #667eea;
            transform: translateX(5px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        .action-btn-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .action-btn-text h4 {
            color: #2c3e50;
            font-size: 16px;
            margin-bottom: 5px;
        }

        .action-btn-text p {
            color: #7f8c8d;
            font-size: 13px;
        }

        /* Recent Activity */
        .activity-list {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .activity-item {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 12px;
            transition: all 0.3s;
        }

        .activity-item:hover {
            background: #e9ecef;
        }

        .activity-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .activity-content h5 {
            color: #2c3e50;
            font-size: 14px;
            margin-bottom: 4px;
        }

        .activity-content p {
            color: #7f8c8d;
            font-size: 12px;
        }

        /* Upcoming Reservations */
        .reservation-list {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .reservation-card {
            padding: 20px;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 12px;
            border-left: 4px solid #667eea;
            transition: all 0.3s;
        }

        .reservation-card:hover {
            transform: translateX(5px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        .reservation-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
        }

        .reservation-header h4 {
            color: #2c3e50;
            font-size: 16px;
        }

        .reservation-status {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-active {
            background: #d4edda;
            color: #155724;
        }

        .status-upcoming {
            background: #cce5ff;
            color: #004085;
        }

        .reservation-details {
            display: flex;
            gap: 20px;
            color: #7f8c8d;
            font-size: 13px;
        }

        .reservation-details i {
            margin-right: 5px;
        }

        /* Footer */
        .dashboard-footer {
            background: white;
            border-radius: 16px;
            padding: 25px 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 30px;
        }

        .footer-links {
            display: flex;
            gap: 25px;
        }

        .footer-links a {
            color: #7f8c8d;
            text-decoration: none;
            font-size: 14px;
            transition: all 0.3s;
        }

        .footer-links a:hover {
            color: #667eea;
        }

        .footer-text {
            color: #7f8c8d;
            font-size: 14px;
        }

        /* Responsive */
        @media (max-width: 1200px) {
            .dashboard-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
            }

            .main-content {
                margin-left: 0;
                padding: 20px;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .search-box input {
                width: 200px;
            }

            .top-bar {
                flex-direction: column;
                gap: 20px;
            }
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="logo-container">
            <div class="logo">
                <i class="fas fa-door-open"></i>
                <span>SmartRoom</span>
            </div>
        </div>

        <nav class="nav-menu">
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/dashboard" class="nav-link active">
                    <i class="fas fa-th-large"></i>
                    <span>Tableau de bord</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/rooms" class="nav-link">
                    <i class="fas fa-door-open"></i>
                    <span>Salles</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/reservations" class="nav-link">
                    <i class="fas fa-calendar-alt"></i>
                    <span>Mes réservations</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/favorites" class="nav-link">
                    <i class="fas fa-star"></i>
                    <span>Favoris</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/notifications" class="nav-link">
                    <i class="fas fa-bell"></i>
                    <span>Notifications</span>
                </a>
            </div>
         
        </nav>

        <div class="user-profile">
            <div class="user-info">
                <div class="user-avatar">
                    ${currentUser.fullName.substring(0,1).toUpperCase()}
                </div>
                <div class="user-details">
                    <h4>${currentUser.fullName}</h4>
                    <p>Utilisateur actif</p>
                </div>
            </div>
            <button class="logout-btn" onclick="location.href='${pageContext.request.contextPath}/logout'">
                <i class="fas fa-sign-out-alt"></i> Déconnexion
            </button>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <!-- Top Bar -->
        <div class="top-bar">
            <div class="welcome-section">
                <h1>Bienvenue, ${currentUser.fullName} 👋</h1>
                <p>Voici un aperçu de vos activités aujourd'hui</p>
            </div>
             <div class="top-actions">
                <!-- <div class="search-box">
                    <input type="text" placeholder="Rechercher une salle...">
                    <i class="fas fa-search"></i>
                </div>-->
                <button class="notification-btn" onclick="location.href='${pageContext.request.contextPath}/notifications'">
                    <i class="fas fa-bell"></i>
                    <c:if test="${unreadCount > 0}">
                        <span class="notification-badge">${unreadCount}</span>
                    </c:if>
                </button>
            </div>
        </div>

        <!-- Stats Grid -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-content">
                        <h3>${totalReservations}</h3>
                        <p>Mes réservations</p>
                        <div class="stat-trend">
                            <i class="fas fa-arrow-up"></i>
                            <span>+12% ce mois</span>
                        </div>
                    </div>
                    <div class="stat-icon icon-purple">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-content">
                        <h3>${activeReservations}</h3>
                        <p>Réservations actives</p>
                        <div class="stat-trend">
                            <i class="fas fa-arrow-up"></i>
                            <span>+5% ce mois</span>
                        </div>
                    </div>
                    <div class="stat-icon icon-green">
                        <i class="fas fa-clock"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-content">
                        <h3>${favoriteRooms}</h3>
                        <p>Salles favorites</p>
                        <div class="stat-trend">
                            <i class="fas fa-minus"></i>
                            <span>Stable</span>
                        </div>
                    </div>
                    <div class="stat-icon icon-orange">
                        <i class="fas fa-heart"></i>
                    </div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-content">
                        <h3>${totalRooms}</h3>
                        <p>Salles disponibles</p>
                        <div class="stat-trend">
                            <i class="fas fa-arrow-up"></i>
                            <span>+3 nouvelles</span>
                        </div>
                    </div>
                    <div class="stat-icon icon-blue">
                        <i class="fas fa-door-open"></i>
                    </div>
                </div>
            </div>
        </div>

        <!-- Dashboard Grid -->
        <div class="dashboard-grid">
            <!-- Quick Actions -->
            <div class="section-card">
                <h2 class="section-title">
                    <i class="fas fa-bolt"></i>
                    Actions rapides
                </h2>
                <div class="action-buttons">
                    <a href="${pageContext.request.contextPath}/rooms" class="action-btn">
                        <div class="action-btn-icon icon-purple">
                            <i class="fas fa-search"></i>
                        </div>
                        <div class="action-btn-text">
                            <h4>Parcourir les salles</h4>
                            <p>Découvrez toutes les salles disponibles</p>
                        </div>
                    </a>

                    <a href="${pageContext.request.contextPath}/reservations" class="action-btn">
                        <div class="action-btn-icon icon-green">
                            <i class="fas fa-calendar-plus"></i>
                        </div>
                        <div class="action-btn-text">
                            <h4>voir réservation</h4>
                            <p>Réservez une salle rapidement</p>
                        </div>
                    </a>

                    <a href="${pageContext.request.contextPath}/favorites" class="action-btn">
                        <div class="action-btn-icon icon-orange">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="action-btn-text">
                            <h4>Mes favoris</h4>
                            <p>Accédez à vos salles préférées</p>
                        </div>
                    </a>

                    
                </div>
            </div>

            <!-- Recent Activity -->
            <div class="section-card">
                <h2 class="section-title">
                    <i class="fas fa-history"></i>
                    Activité récente
                </h2>
                <div class="activity-list">
                    <div class="activity-item">
                        <div class="activity-icon icon-green">
                            <i class="fas fa-check"></i>
                        </div>
                        <div class="activity-content">
                            <h5>Réservation confirmée</h5>
                            <p>Salle A101 - Il y a 2 heures</p>
                        </div>
                    </div>

                    <div class="activity-item">
                        <div class="activity-icon icon-blue">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="activity-content">
                            <h5>Favori ajouté</h5>
                            <p>Salle B205 - Il y a 5 heures</p>
                        </div>
                    </div>

                    <div class="activity-item">
                        <div class="activity-icon icon-orange">
                            <i class="fas fa-edit"></i>
                        </div>
                        <div class="activity-content">
                            <h5>Réservation modifiée</h5>
                            <p>Salle C302 - Hier</p>
                        </div>
                    </div>

                    <div class="activity-item">
                        <div class="activity-icon icon-purple">
                            <i class="fas fa-bell"></i>
                        </div>
                        <div class="activity-content">
                            <h5>Rappel envoyé</h5>
                            <p>Réunion dans 30 min - Hier</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Upcoming Reservations -->
        <div class="section-card">
            <h2 class="section-title">
                <i class="fas fa-calendar-week"></i>
                Prochaines réservations
            </h2>
            <div class="reservation-list">
                <div class="reservation-card">
                    <div class="reservation-header">
                        <h4>Salle de conférence A101</h4>
                        <span class="reservation-status status-upcoming">À venir</span>
                    </div>
                    <div class="reservation-details">
                        <span><i class="fas fa-calendar"></i> Aujourd'hui</span>
                        <span><i class="fas fa-clock"></i> 14:00 - 16:00</span>
                        <span><i class="fas fa-users"></i> 15 personnes</span>
                    </div>
                </div>

                <div class="reservation-card">
                    <div class="reservation-header">
                        <h4>Salle de réunion B205</h4>
                        <span class="reservation-status status-upcoming">À venir</span>
                    </div>
                    <div class="reservation-details">
                        <span><i class="fas fa-calendar"></i> Demain</span>
                        <span><i class="fas fa-clock"></i> 10:00 - 12:00</span>
                        <span><i class="fas fa-users"></i> 8 personnes</span>
                    </div>
                </div>

                <div class="reservation-card">
                    <div class="reservation-header">
                        <h4>Salle de formation C302</h4>
                        <span class="reservation-status status-upcoming">À venir</span>
                    </div>
                    <div class="reservation-details">
                        <span><i class="fas fa-calendar"></i> 28 Nov</span>
                        <span><i class="fas fa-clock"></i> 09:00 - 17:00</span>
                        <span><i class="fas fa-users"></i> 25 personnes</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <div class="dashboard-footer">
            <div class="footer-links">
                <a href="#"><i class="fas fa-question-circle"></i> Centre d'aide</a>
                <a href="#"><i class="fas fa-shield-alt"></i> Confidentialité</a>
                <a href="#"><i class="fas fa-file-contract"></i> Conditions</a>
                <a href="#"><i class="fas fa-envelope"></i> Contact</a>
            </div>
            <p class="footer-text">&copy; 2024 SmartRoomBooking. Tous droits réservés.</p>
        </div>
    </div>
</body>
</html>