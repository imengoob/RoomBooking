<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SmartRoomBooking - Réservation de salles intelligente</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', 'Segoe UI', sans-serif;
            overflow-x: hidden;
        }

        /* Hero Section avec image de fond */
        .hero {
            min-height: 100vh;
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.95) 0%, rgba(118, 75, 162, 0.95) 100%),
                        url('https://images.unsplash.com/photo-1497366216548-37526070297c?w=1920') center/cover;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            width: 100%;
            height: 100%;
            background: radial-gradient(circle at 20% 50%, rgba(255,255,255,0.1) 0%, transparent 50%);
            animation: pulse 15s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1) rotate(0deg); opacity: 0.3; }
            50% { transform: scale(1.2) rotate(180deg); opacity: 0.6; }
        }

        /* Navigation */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            padding: 20px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            z-index: 1000;
            transition: all 0.3s;
        }

        .navbar.scrolled {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            box-shadow: 0 4px 30px rgba(0,0,0,0.1);
            padding: 15px 50px;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 24px;
            font-weight: 700;
            color: white;
            transition: color 0.3s;
        }

        .navbar.scrolled .logo {
            color: #667eea;
        }

        .logo i {
            font-size: 32px;
        }

        .nav-buttons {
            display: flex;
            gap: 15px;
        }

        .btn {
            padding: 12px 28px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 15px;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            border: 2px solid transparent;
        }

        .btn-outline {
            color: white;
            border-color: white;
        }

        .navbar.scrolled .btn-outline {
            color: #667eea;
            border-color: #667eea;
        }

        .btn-outline:hover {
            background: white;
            color: #667eea;
            transform: translateY(-2px);
        }

        .navbar.scrolled .btn-outline:hover {
            background: #667eea;
            color: white;
        }

        .btn-primary {
            background: white;
            color: #667eea;
        }

        .navbar.scrolled .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(255,255,255,0.3);
        }

        /* Hero Content */
        .hero-content {
            text-align: center;
            color: white;
            max-width: 900px;
            padding: 0 20px;
            position: relative;
            z-index: 1;
            animation: fadeInUp 1s ease-out;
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

        .hero-icon {
            font-size: 80px;
            margin-bottom: 30px;
            animation: bounceIn 1.2s ease-out;
        }

        @keyframes bounceIn {
            0% { transform: scale(0); }
            50% { transform: scale(1.1); }
            100% { transform: scale(1); }
        }

        .hero h1 {
            font-size: 58px;
            margin-bottom: 25px;
            font-weight: 800;
            letter-spacing: -1px;
            line-height: 1.2;
        }

        .hero p {
            font-size: 22px;
            margin-bottom: 40px;
            opacity: 0.95;
            font-weight: 300;
            line-height: 1.6;
        }

        .hero-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn-hero {
            padding: 18px 40px;
            font-size: 18px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 700;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .btn-hero-primary {
            background: white;
            color: #667eea;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }

        .btn-hero-primary:hover {
            transform: translateY(-4px);
            box-shadow: 0 15px 50px rgba(0,0,0,0.3);
        }

        .btn-hero-secondary {
            background: rgba(255,255,255,0.15);
            color: white;
            backdrop-filter: blur(10px);
            border: 2px solid rgba(255,255,255,0.3);
        }

        .btn-hero-secondary:hover {
            background: rgba(255,255,255,0.25);
            transform: translateY(-4px);
        }

        /* Features Section */
        .features {
            padding: 100px 50px;
            background: linear-gradient(to bottom, #f8f9fa 0%, white 100%);
        }

        .features-container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .section-title {
            text-align: center;
            margin-bottom: 70px;
        }

        .section-title h2 {
            font-size: 42px;
            color: #2c3e50;
            margin-bottom: 15px;
            font-weight: 800;
        }

        .section-title p {
            font-size: 18px;
            color: #7f8c8d;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 40px;
        }

        .feature-card {
            background: white;
            padding: 40px 30px;
            border-radius: 20px;
            text-align: center;
            transition: all 0.3s;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            border: 2px solid transparent;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 50px rgba(102, 126, 234, 0.2);
            border-color: #667eea;
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            font-size: 36px;
            color: white;
            transition: all 0.3s;
        }

        .feature-card:hover .feature-icon {
            transform: rotate(360deg) scale(1.1);
        }

        .feature-card h3 {
            font-size: 24px;
            color: #2c3e50;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .feature-card p {
            color: #7f8c8d;
            line-height: 1.7;
            font-size: 16px;
        }

        /* Stats Section */
        .stats {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 80px 50px;
            color: white;
        }

        .stats-container {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 50px;
            text-align: center;
        }

        .stat-item {
            animation: fadeIn 1s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .stat-number {
            font-size: 52px;
            font-weight: 800;
            margin-bottom: 10px;
            display: block;
        }

        .stat-label {
            font-size: 18px;
            opacity: 0.9;
            font-weight: 300;
        }

        /* CTA Section */
        .cta {
            padding: 100px 50px;
            background: linear-gradient(to bottom, white 0%, #f8f9fa 100%);
            text-align: center;
        }

        .cta-content {
            max-width: 800px;
            margin: 0 auto;
        }

        .cta h2 {
            font-size: 42px;
            color: #2c3e50;
            margin-bottom: 25px;
            font-weight: 800;
        }

        .cta p {
            font-size: 20px;
            color: #7f8c8d;
            margin-bottom: 40px;
            line-height: 1.6;
        }

        /* Footer */
        .footer {
            background: #2c3e50;
            color: white;
            padding: 40px 50px;
            text-align: center;
        }

        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
        }

        .footer-links {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        .footer-links a {
            color: white;
            text-decoration: none;
            transition: all 0.3s;
            opacity: 0.8;
        }

        .footer-links a:hover {
            opacity: 1;
            transform: translateY(-2px);
        }

        .social-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 25px;
        }

        .social-links a {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(255,255,255,0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-decoration: none;
            transition: all 0.3s;
        }

        .social-links a:hover {
            background: #667eea;
            transform: translateY(-3px);
        }

        .copyright {
            opacity: 0.7;
            font-size: 14px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .navbar {
                padding: 15px 20px;
            }

            .hero h1 {
                font-size: 38px;
            }

            .hero p {
                font-size: 18px;
            }

            .features, .cta, .stats {
                padding: 60px 20px;
            }

            .section-title h2, .cta h2 {
                font-size: 32px;
            }

            .hero-buttons {
                flex-direction: column;
            }

            .btn-hero {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar" id="navbar">
        <div class="logo">
            <i class="fas fa-door-open"></i>
            <span>RoomBooking</span>
        </div>
        <div class="nav-buttons">
            <a href="login.jsp" class="btn btn-outline">
                <i class="fas fa-sign-in-alt"></i> Connexion
            </a>
            <a href="register.jsp" class="btn btn-primary">
                <i class="fas fa-user-plus"></i> Inscription
            </a>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <div class="hero-icon">
                <i class="fas fa-door-open"></i>
            </div>
            <h1>Réservez vos salles en toute simplicité</h1>
            <p>
                SmartRoomBooking révolutionne la gestion de vos espaces de travail.
                Réservez, gérez et optimisez vos salles de réunion en quelques clics.
            </p>
            <div class="hero-buttons">
                <a href="register.jsp" class="btn-hero btn-hero-primary">
                    <i class="fas fa-rocket"></i> Commencer gratuitement
                </a>
                <a href="login.jsp" class="btn-hero btn-hero-secondary">
                    <i class="fas fa-sign-in-alt"></i> Se connecter
                </a>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="features-container">
            <div class="section-title">
                <h2>Pourquoi choisir SmartRoomBooking ?</h2>
                <p>Une solution complète pour la gestion de vos espaces</p>
            </div>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <h3>Réservation facile</h3>
                    <p>Réservez vos salles en quelques secondes avec notre interface intuitive et conviviale.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <h3>Temps réel</h3>
                    <p>Consultez la disponibilité des salles en temps réel et évitez les conflits de réservation.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3>Statistiques</h3>
                    <p>Analysez l'utilisation de vos espaces avec des rapports détaillés et des tableaux de bord.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-bell"></i>
                    </div>
                    <h3>Notifications</h3>
                    <p>Recevez des rappels automatiques pour vos réservations et restez toujours informé.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3>Collaboration</h3>
                    <p>Invitez des participants et partagez facilement les détails de vos réunions.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <h3>Multi-plateforme</h3>
                    <p>Accédez à vos réservations depuis n'importe quel appareil, partout et à tout moment.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats">
        <div class="stats-container">
            <div class="stat-item">
                <span class="stat-number">1000+</span>
                <span class="stat-label">Utilisateurs actifs</span>
            </div>
            <div class="stat-item">
                <span class="stat-number">5000+</span>
                <span class="stat-label">Réservations mensuelles</span>
            </div>
            <div class="stat-item">
                <span class="stat-number">50+</span>
                <span class="stat-label">Salles gérées</span>
            </div>
            <div class="stat-item">
                <span class="stat-number">98%</span>
                <span class="stat-label">Taux de satisfaction</span>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta">
        <div class="cta-content">
            <h2>Prêt à optimiser vos espaces ?</h2>
            <p>
                Rejoignez des centaines d'entreprises qui ont déjà simplifié leur gestion de salles
                avec SmartRoomBooking. Essayez gratuitement dès aujourd'hui !
            </p>
            <div class="hero-buttons">
                <a href="register.jsp" class="btn-hero btn-hero-primary">
                    <i class="fas fa-rocket"></i> Créer un compte gratuit
                </a>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-content">
            <div class="footer-links">
                <a href="#"><i class="fas fa-info-circle"></i> À propos</a>
                <a href="#"><i class="fas fa-question-circle"></i> Aide</a>
                <a href="#"><i class="fas fa-shield-alt"></i> Confidentialité</a>
                <a href="#"><i class="fas fa-file-contract"></i> Conditions</a>
                <a href="#"><i class="fas fa-envelope"></i> Contact</a>
            </div>
            <div class="social-links">
                <a href="#"><i class="fab fa-facebook-f"></i></a>
                <a href="#"><i class="fab fa-twitter"></i></a>
                <a href="#"><i class="fab fa-linkedin-in"></i></a>
                <a href="#"><i class="fab fa-instagram"></i></a>
            </div>
            <div class="copyright">
                &copy; 2024 SmartRoomBooking. Tous droits réservés.
            </div>
        </div>
    </footer>

    <script>
        // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.getElementById('navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });
    </script>
</body>
</html>