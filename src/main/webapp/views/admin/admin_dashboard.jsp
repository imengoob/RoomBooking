<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Room Booking</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #1e3a8a 0%, #3b82f6 50%, #8b5cf6 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            position: relative;
            overflow: hidden;
        }

        /* Logout Button - En haut centré */
        .logout-button {
            position: fixed;
            top: 30px;
            left: 50%;
            transform: translateX(-50%);
            background: rgba(239, 68, 68, 0.95);
            backdrop-filter: blur(10px);
            color: white;
            padding: 14px 28px;
            border: none;
            border-radius: 15px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 8px 25px rgba(239, 68, 68, 0.4);
            z-index: 1000;
            animation: slideInDown 0.6s ease;
        }

        @keyframes slideInDown {
            from {
                opacity: 0;
                transform: translate(-50%, -50px);
            }
            to {
                opacity: 1;
                transform: translate(-50%, 0);
            }
        }

        .logout-button:hover {
            background: rgba(220, 38, 38, 1);
            transform: translate(-50%, -3px);
            box-shadow: 0 12px 35px rgba(239, 68, 68, 0.6);
        }

        .logout-button i {
            font-size: 18px;
            transition: transform 0.3s ease;
        }

        .logout-button:hover i {
            transform: rotate(20deg);
        }

        /* Animated Background */
        .bg-animation {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            overflow: hidden;
            z-index: 0;
        }

        .bg-animation span {
            position: absolute;
            display: block;
            width: 20px;
            height: 20px;
            background: rgba(255, 255, 255, 0.1);
            animation: float 25s infinite;
            border-radius: 50%;
        }

        .bg-animation span:nth-child(1) {
            left: 10%;
            animation-duration: 20s;
            animation-delay: 0s;
        }

        .bg-animation span:nth-child(2) {
            left: 20%;
            width: 30px;
            height: 30px;
            animation-duration: 25s;
            animation-delay: 2s;
        }

        .bg-animation span:nth-child(3) {
            left: 40%;
            width: 15px;
            height: 15px;
            animation-duration: 30s;
            animation-delay: 4s;
        }

        .bg-animation span:nth-child(4) {
            left: 60%;
            width: 25px;
            height: 25px;
            animation-duration: 22s;
            animation-delay: 1s;
        }

        .bg-animation span:nth-child(5) {
            left: 80%;
            width: 20px;
            height: 20px;
            animation-duration: 28s;
            animation-delay: 3s;
        }

        .bg-animation span:nth-child(6) {
            left: 30%;
            width: 35px;
            height: 35px;
            animation-duration: 26s;
            animation-delay: 5s;
        }

        .bg-animation span:nth-child(7) {
            left: 70%;
            width: 18px;
            height: 18px;
            animation-duration: 24s;
            animation-delay: 2.5s;
        }

        .bg-animation span:nth-child(8) {
            left: 50%;
            width: 22px;
            height: 22px;
            animation-duration: 27s;
            animation-delay: 4.5s;
        }

        @keyframes float {
            0% {
                transform: translateY(100vh) rotate(0deg);
                opacity: 0;
            }
            10% {
                opacity: 1;
            }
            90% {
                opacity: 1;
            }
            100% {
                transform: translateY(-100vh) rotate(720deg);
                opacity: 0;
            }
        }

        /* Main Container */
        .dashboard-container {
            position: relative;
            z-index: 1;
            width: 100%;
            max-width: 1200px;
            animation: fadeInScale 0.8s ease;
            margin-top: 80px;
        }

        @keyframes fadeInScale {
            from {
                opacity: 0;
                transform: scale(0.9);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        /* Header Card */
        .header-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 30px;
            padding: 50px;
            margin-bottom: 40px;
            box-shadow: 0 30px 90px rgba(0, 0, 0, 0.3);
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.2);
            position: relative;
            overflow: hidden;
        }

        .header-card::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: linear-gradient(45deg, transparent, rgba(139, 92, 246, 0.1), transparent);
            animation: shine 3s infinite;
        }

        @keyframes shine {
            0% {
                transform: rotate(0deg);
            }
            100% {
                transform: rotate(360deg);
            }
        }

        .welcome-icon {
            width: 120px;
            height: 120px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            box-shadow: 0 15px 40px rgba(102, 126, 234, 0.4);
            animation: pulse 2s infinite;
            position: relative;
            z-index: 1;
        }

        @keyframes pulse {
            0%, 100% {
                transform: scale(1);
                box-shadow: 0 15px 40px rgba(102, 126, 234, 0.4);
            }
            50% {
                transform: scale(1.05);
                box-shadow: 0 20px 50px rgba(102, 126, 234, 0.6);
            }
        }

        .welcome-icon i {
            font-size: 60px;
            color: white;
        }

        .header-card h1 {
            font-size: 48px;
            font-weight: 800;
            background: linear-gradient(135deg, #1e3a8a 0%, #8b5cf6 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 15px;
            position: relative;
            z-index: 1;
        }

        .header-card .subtitle {
            font-size: 18px;
            color: #64748b;
            font-weight: 500;
            position: relative;
            z-index: 1;
        }

        /* Dashboard Cards Grid */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 30px;
        }

        .dashboard-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 25px;
            padding: 40px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            cursor: pointer;
            position: relative;
            overflow: hidden;
            animation: slideUp 0.6s ease;
        }

        .dashboard-card:nth-child(1) {
            animation-delay: 0.1s;
        }

        .dashboard-card:nth-child(2) {
            animation-delay: 0.2s;
        }

        .dashboard-card:nth-child(3) {
            animation-delay: 0.3s;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .dashboard-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, transparent 0%, rgba(139, 92, 246, 0.1) 100%);
            opacity: 0;
            transition: opacity 0.4s ease;
            z-index: 0;
        }

        .dashboard-card:hover::before {
            opacity: 1;
        }

        .dashboard-card:hover {
            transform: translateY(-15px) scale(1.02);
            box-shadow: 0 30px 80px rgba(0, 0, 0, 0.3);
        }

        .card-icon {
            width: 80px;
            height: 80px;
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 25px;
            transition: all 0.4s ease;
            position: relative;
            z-index: 1;
        }

        .dashboard-card:hover .card-icon {
            transform: rotate(10deg) scale(1.1);
        }

        .card-icon i {
            font-size: 40px;
            color: white;
        }

        /* Unique colors for each card */
        .dashboard-card:nth-child(1) .card-icon {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }

        .dashboard-card:nth-child(2) .card-icon {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            box-shadow: 0 10px 30px rgba(245, 87, 108, 0.4);
        }

        .dashboard-card:nth-child(3) .card-icon {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            box-shadow: 0 10px 30px rgba(79, 172, 254, 0.4);
        }

        .card-content {
            position: relative;
            z-index: 1;
        }

        .card-content h2 {
            font-size: 24px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 12px;
        }

        .card-content p {
            font-size: 15px;
            color: #64748b;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        .card-button {
            background: linear-gradient(135deg, #1e3a8a 0%, #3b82f6 100%);
            color: white;
            padding: 14px 30px;
            border: none;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 5px 20px rgba(59, 130, 246, 0.3);
        }

        .card-button:hover {
            transform: translateX(5px);
            box-shadow: 0 8px 30px rgba(59, 130, 246, 0.5);
        }

        .card-button i {
            font-size: 16px;
            transition: transform 0.3s ease;
        }

        .card-button:hover i {
            transform: translateX(3px);
        }

        /* Stats Badge */
        .stats-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            box-shadow: 0 5px 15px rgba(16, 185, 129, 0.3);
            z-index: 1;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .logout-button {
                top: 15px;
                padding: 12px 20px;
                font-size: 14px;
            }

            .dashboard-container {
                margin-top: 70px;
            }

            .header-card {
                padding: 30px 20px;
            }

            .header-card h1 {
                font-size: 32px;
            }

            .welcome-icon {
                width: 90px;
                height: 90px;
            }

            .welcome-icon i {
                font-size: 45px;
            }

            .dashboard-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .dashboard-card {
                padding: 30px;
            }
        }

        /* Decorative Elements */
        .decorative-circle {
            position: fixed;
            border-radius: 50%;
            pointer-events: none;
            z-index: 0;
        }

        .circle-1 {
            width: 300px;
            height: 300px;
            background: radial-gradient(circle, rgba(139, 92, 246, 0.2) 0%, transparent 70%);
            top: -100px;
            right: -100px;
            animation: floatCircle 20s infinite ease-in-out;
        }

        .circle-2 {
            width: 400px;
            height: 400px;
            background: radial-gradient(circle, rgba(59, 130, 246, 0.2) 0%, transparent 70%);
            bottom: -150px;
            left: -150px;
            animation: floatCircle 25s infinite ease-in-out reverse;
        }

        @keyframes floatCircle {
            0%, 100% {
                transform: translate(0, 0) scale(1);
            }
            50% {
                transform: translate(30px, -30px) scale(1.1);
            }
        }
    </style>
</head>
<body>
    <!-- Logout Button -->
    <button class="logout-button" onclick="if(confirm('Êtes-vous sûr de vouloir vous déconnecter ?')) window.location.href='<%= request.getContextPath() %>/index.jsp'">
        <i class="fas fa-sign-out-alt"></i>
        <span>Déconnexion</span>
    </button>

    <!-- Animated Background -->
    <div class="bg-animation">
        <span></span>
        <span></span>
        <span></span>
        <span></span>
        <span></span>
        <span></span>
        <span></span>
        <span></span>
    </div>

    <!-- Decorative Circles -->
    <div class="decorative-circle circle-1"></div>
    <div class="decorative-circle circle-2"></div>

    <!-- Main Dashboard Container -->
    <div class="dashboard-container">
        <!-- Header Card -->
        <div class="header-card">
            <div class="welcome-icon">
                <i class="fas fa-crown"></i>
            </div>
            <h1>Bienvenue, Admin</h1>
            <p class="subtitle">Panneau de contrôle administrateur - Gérez votre plateforme</p>
        </div>

        <!-- Dashboard Cards Grid -->
        <div class="dashboard-grid">
            <!-- Gérer Utilisateurs -->
            <div class="dashboard-card" onclick="location.href='users.jsp'">
                <span class="stats-badge">
                    <i class="fas fa-star"></i> Actif
                </span>
                <div class="card-icon">
                    <i class="fas fa-users"></i>
                </div>
                <div class="card-content">
                    <h2>Gérer Utilisateurs</h2>
                    <p>Administrez les comptes utilisateurs, gérez les rôles et les permissions</p>
                    <button class="card-button">
                        Accéder
                        <i class="fas fa-arrow-right"></i>
                    </button>
                </div>
            </div>

            <!-- Gérer Salles -->
            <div class="dashboard-card" onclick="location.href='roomsadmin.jsp'">
                <span class="stats-badge">
                    <i class="fas fa-star"></i> Actif
                </span>
                <div class="card-icon">
                    <i class="fas fa-door-open"></i>
                </div>
                <div class="card-content">
                    <h2>Gérer Salles</h2>
                    <p>Configurez les salles, leur capacité et leur disponibilité</p>
                    <button class="card-button">
                        Accéder
                        <i class="fas fa-arrow-right"></i>
                    </button>
                </div>
            </div>

            <!-- Gérer Réservations -->
            <div class="dashboard-card" onclick="location.href='<%= request.getContextPath() %>/reservationAdmin'">
                <span class="stats-badge">
                    <i class="fas fa-star"></i> Actif
                </span>
                <div class="card-icon">
                    <i class="fas fa-calendar-check"></i>
                </div>
                <div class="card-content">
                    <h2>Gérer Réservations</h2>
                    <p>Consultez et gérez toutes les réservations de la plateforme</p>
                    <button class="card-button">
                        Accéder
                        <i class="fas fa-arrow-right"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>
</body>
</html>