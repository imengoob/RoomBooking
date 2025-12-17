<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Parcourir les Salles - RoomBooking</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
        }

        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 1rem 2rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .nav-content {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .nav-brand {
            color: white;
            font-size: 24px;
            font-weight: bold;
            text-decoration: none;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 30px;
            transition: opacity 0.3s;
        }

        .nav-links a:hover {
            opacity: 0.8;
        }

        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .header-section {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .search-filters {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr 1fr;
            gap: 15px;
            margin-top: 20px;
        }

        .search-input {
            padding: 12px 20px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        .search-input:focus {
            outline: none;
            border-color: #667eea;
        }

        .btn-search {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 10px;
            cursor: pointer;
            font-size: 16px;
            transition: transform 0.3s;
        }

        .btn-search:hover {
            transform: translateY(-2px);
        }

        .rooms-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
        }

        .room-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .room-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        .room-image {
            width: 100%;
            height: 220px;
            object-fit: cover;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .room-content {
            padding: 25px;
        }

        .room-title {
            font-size: 22px;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .room-description {
            color: #666;
            font-size: 14px;
            margin-bottom: 15px;
            line-height: 1.6;
            height: 60px;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .room-details {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }

        .detail-badge {
            display: flex;
            align-items: center;
            gap: 5px;
            padding: 8px 15px;
            background: #f8f9fa;
            border-radius: 20px;
            font-size: 13px;
            color: #666;
        }

        .detail-badge i {
            color: #667eea;
        }

        .rating {
            display: flex;
            align-items: center;
            gap: 5px;
            color: #ffc107;
            font-size: 14px;
            margin-bottom: 15px;
        }

        .room-actions {
            display: flex;
            gap: 10px;
        }

        .btn-reserve {
            flex: 1;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 12px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-reserve:hover {
            transform: scale(1.05);
        }

        .btn-favorite {
            width: 50px;
            background: #f8f9fa;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            cursor: pointer;
            font-size: 18px;
            color: #ff1744;
            transition: all 0.3s;
        }

        .btn-favorite.not-favorite {
            background: #f8f9fa;
            border-color: #e0e0e0;
            color: #999;
        }

        .btn-favorite.is-favorite {
            background: #ffe0e6;
            border-color: #ff1744;
            color: #ff1744;
        }

        .btn-favorite:hover {
            background: #ffe0e6;
            border-color: #ff1744;
            color: #ff1744;
        }

        .no-rooms {
            text-align: center;
            padding: 60px;
            background: white;
            border-radius: 15px;
        }

        .no-rooms i {
            font-size: 64px;
            color: #ccc;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-content">
            <a href="${pageContext.request.contextPath}/dashboard" class="nav-brand">
                <i class="fas fa-door-open"></i> RoomBooking
            </a>
            <div class="nav-links">
                <a href="${pageContext.request.contextPath}/dashboard">
                    <i class="fas fa-home"></i> Accueil
                </a>
                <a href="${pageContext.request.contextPath}/rooms" style="opacity: 1; font-weight: bold;">
                    <i class="fas fa-search"></i> Parcourir
                </a>
                <a href="${pageContext.request.contextPath}/reservations">
                    <i class="fas fa-calendar-check"></i> Mes Réservations
                </a>
                <a href="${pageContext.request.contextPath}/favorites">
                    <i class="fas fa-heart"></i> Favoris
                </a>
                <a href="${pageContext.request.contextPath}/logout">
                    <i class="fas fa-sign-out-alt"></i> Déconnexion
                </a>
            </div>
        </div>
    </nav>

    <div class="container">
        <!-- Header avec recherche -->
        <div class="header-section">
            <h1><i class="fas fa-search"></i> Parcourir les Salles</h1>
            <p style="color: #666; margin-top: 10px;">Trouvez la salle parfaite pour votre événement</p>
            
            <form method="get" action="${pageContext.request.contextPath}/rooms" class="search-filters">
                <input type="text" name="search" placeholder="🔍 Rechercher par nom ou description..." 
                       class="search-input" value="${param.search}">
                
                <input type="number" name="capacity" placeholder="Capacité min." 
                       class="search-input" min="1" value="${param.capacity}">
                
                <select name="building" class="search-input">
                    <option value="">Tous les bâtiments</option>
                    <option value="Bâtiment Principal" ${param.building == 'Bâtiment Principal' ? 'selected' : ''}>Bâtiment Principal</option>
                    <option value="Bâtiment Annexe" ${param.building == 'Bâtiment Annexe' ? 'selected' : ''}>Bâtiment Annexe</option>
                    <option value="Bâtiment Innovation" ${param.building == 'Bâtiment Innovation' ? 'selected' : ''}>Bâtiment Innovation</option>
                </select>
                
                <select name="floor" class="search-input">
                    <option value="">Tous les étages</option>
                    <option value="0" ${param.floor == '0' ? 'selected' : ''}>RDC</option>
                    <option value="1" ${param.floor == '1' ? 'selected' : ''}>Étage 1</option>
                    <option value="2" ${param.floor == '2' ? 'selected' : ''}>Étage 2</option>
                    <option value="3" ${param.floor == '3' ? 'selected' : ''}>Étage 3</option>
                </select>
                
                <button type="submit" class="btn-search">
                    <i class="fas fa-search"></i> Rechercher
                </button>
            </form>
        </div>

        <!-- Grille des salles -->
        <c:choose>
            <c:when test="${not empty rooms}">
                <div class="rooms-grid">
                    <c:forEach var="room" items="${rooms}">
                        <div class="room-card">
                            <c:choose>
                                <c:when test="${not empty room.imageUrl}">
                                    <img src="${room.imageUrl}" alt="${room.name}" class="room-image">
                                </c:when>
                                <c:otherwise>
                                    <div class="room-image" style="display: flex; align-items: center; justify-content: center;">
                                        <i class="fas fa-door-open" style="font-size: 64px; color: white;"></i>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                            
                            <div class="room-content">
                                <h3 class="room-title">${room.name}</h3>
                                <p class="room-description">${room.description}</p>
                                
                                <div class="room-details">
                                    <div class="detail-badge">
                                        <i class="fas fa-users"></i>
                                        <span>${room.capacity} places</span>
                                    </div>
                                    
                                    <c:if test="${not empty room.building}">
                                        <div class="detail-badge">
                                            <i class="fas fa-building"></i>
                                            <span>${room.building}</span>
                                        </div>
                                    </c:if>
                                    
                                    <c:if test="${not empty room.floor}">
                                        <div class="detail-badge">
                                            <i class="fas fa-layer-group"></i>
                                            <span>Étage ${room.floor}</span>
                                        </div>
                                    </c:if>
                                </div>
                                
                                <c:if test="${room.totalRatings > 0}">
                                    <div class="rating">
                                        <i class="fas fa-star"></i>
                                        <span>${room.averageRating}/5</span>
                                        <span style="color: #999;">(${room.totalRatings} avis)</span>
                                    </div>
                                </c:if>
                                
                                <div class="room-actions">
                                    <button class="btn-reserve" onclick="reserveRoom(${room.id})">
                                        <i class="fas fa-calendar-plus"></i> Réserver
                                    </button>
                                   <button class="btn-favorite" onclick="toggleFavorite(${room.id}, ${room.isFavorite})">
                                        <i class="${room.isFavorite ? 'fas' : 'far'} fa-heart"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="no-rooms">
                    <i class="fas fa-search"></i>
                    <h3>Aucune salle trouvée</h3>
                    <p>Essayez de modifier vos critères de recherche</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script>
        function reserveRoom(roomId) {
            window.location.href = '${pageContext.request.contextPath}/reservations?action=new&roomId=' + roomId;
        }

        function toggleFavorite(roomId, isFavorite) {
            const action = isFavorite ? 'remove' : 'add';
            fetch('${pageContext.request.contextPath}/favorites', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'action=' + action + '&roomId=' + roomId
            }).then(response => {
                if(response.ok){
                    location.reload();
                } else {
                    alert('Erreur lors de la mise à jour des favoris.');
                }
            });
        }
    </script>
</body>
</html>