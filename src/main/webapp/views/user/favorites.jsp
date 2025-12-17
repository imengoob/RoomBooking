<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Favoris - RoomBooking</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; padding: 20px; }
        .container { max-width: 1400px; margin: 0 auto; }
        .page-header { background: white; border-radius: 15px; padding: 30px; margin-bottom: 30px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); display: flex; justify-content: space-between; align-items: center; }
        .page-title { display: flex; align-items: center; gap: 15px; }
        .page-title h1 { font-size: 32px; color: #333; }
        .page-title i { font-size: 32px; color: #dc3545; }
        .back-btn { background: #f8f9fa; border: none; padding: 10px 20px; border-radius: 8px; cursor: pointer; transition: all 0.3s; text-decoration: none; color: #333; display: inline-flex; align-items: center; gap: 8px; }
        .back-btn:hover { background: #e9ecef; }
        .favorites-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 25px; }
        .favorite-card { background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.1); transition: all 0.3s ease; position: relative; }
        .favorite-card:hover { transform: translateY(-8px); box-shadow: 0 15px 40px rgba(0,0,0,0.15); }
        .room-image { position: relative; height: 220px; overflow: hidden; }
        .room-image img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.3s; }
        .favorite-card:hover .room-image img { transform: scale(1.1); }
        .delete-overlay { 
            position: absolute; 
            top: 15px; 
            right: 15px; 
            background: rgba(220, 53, 69, 0.95); 
            border: none; 
            width: 45px; 
            height: 45px; 
            border-radius: 50%; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            cursor: pointer; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.2); 
            color: white; 
            font-size: 18px; 
            transition: all 0.3s; 
        }
        .delete-overlay:hover { 
            transform: scale(1.1); 
            background: rgba(200, 35, 51, 1);
            box-shadow: 0 6px 20px rgba(220, 53, 69, 0.4);
        }
        .room-content { padding: 25px; }
        .room-header { display: flex; justify-content: space-between; align-items: start; margin-bottom: 15px; }
        .room-title { font-size: 22px; font-weight: bold; color: #333; margin-bottom: 5px; }
        .room-location { color: #666; font-size: 14px; display: flex; align-items: center; gap: 5px; }
        .rating { display: flex; align-items: center; gap: 5px; background: #fff3cd; padding: 5px 12px; border-radius: 20px; font-size: 14px; font-weight: bold; color: #856404; }
        .room-description { color: #666; font-size: 14px; line-height: 1.6; margin-bottom: 15px; }
        .room-footer { display: flex; justify-content: space-between; align-items: center; padding-top: 20px; border-top: 2px solid #f8f9fa; }
        .capacity { display: flex; align-items: center; gap: 8px; color: #666; font-size: 14px; }
        .capacity-icon { width: 35px; height: 35px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 8px; display: flex; align-items: center; justify-content: center; color: white; }
        .book-btn { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; padding: 10px 25px; border-radius: 8px; cursor: pointer; transition: all 0.3s; font-weight: bold; }
        .book-btn:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4); }
        .empty-state { text-align: center; padding: 80px 20px; background: white; border-radius: 15px; }
        .empty-state i { font-size: 64px; color: #dee2e6; margin-bottom: 20px; }
        .empty-state h3 { font-size: 24px; color: #666; margin-bottom: 10px; }
        .empty-state p { color: #999; margin-bottom: 20px; }
        .browse-btn { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; padding: 12px 30px; border-radius: 8px; cursor: pointer; font-size: 16px; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .browse-btn:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4); }
    </style>
</head>
<body>
<div class="container">
    <!-- Page Header -->
    <div class="page-header">
        <div class="page-title">
            <i class="fas fa-heart"></i>
            <h1>Mes Salles Favorites</h1>
        </div>
        <a href="dashboard" class="back-btn">
            <i class="fas fa-arrow-left"></i> Retour au tableau de bord
        </a>
    </div>

    <!-- Favorites Grid -->
    <c:choose>
        <c:when test="${not empty favorites}">
            <div class="favorites-grid">
                <c:forEach var="room" items="${favorites}">
                    <div class="favorite-card">
                        <div class="room-image">
                            <img src="${room.imageUrl}" alt="${room.name}">
                            <button class="delete-overlay" data-room-id="${room.id}">
                                <i class="fas fa-trash-alt"></i>
                            </button>
                        </div>

                        <div class="room-content">
                            <div class="room-header">
                                <div>
                                    <div class="room-title">${room.name}</div>
                                    <div class="room-location">
                                        <i class="fas fa-map-marker-alt"></i>
                                        ${room.building}, Étage ${room.floor}
                                    </div>
                                </div>
                                <c:if test="${room.averageRating > 0}">
                                    <div class="rating">
                                        <i class="fas fa-star"></i>
                                        ${room.averageRating}
                                    </div>
                                </c:if>
                            </div>

                            <p class="room-description">${room.description}</p>

                            <div class="room-footer">
                                <div class="capacity">
                                    <div class="capacity-icon">
                                        <i class="fas fa-users"></i>
                                    </div>
                                    <strong>${room.capacity}</strong> personnes
                                </div>
                                <button class="book-btn" data-room-id="${room.id}">
                                    <i class="fas fa-calendar-plus"></i> Réserver
                                </button>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <i class="fas fa-heart-broken"></i>
                <h3>Aucune salle favorite</h3>
                <p>Vous n'avez pas encore ajouté de salles à vos favoris</p>
                <a href="rooms" class="browse-btn">
                    <i class="fas fa-search"></i> Parcourir les salles
                </a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script>
    // Attendre que le DOM soit complètement chargé
    document.addEventListener('DOMContentLoaded', function() {
        
        // Gérer les boutons de réservation
        const bookButtons = document.querySelectorAll('.book-btn');
        bookButtons.forEach(button => {
            button.addEventListener('click', function() {
                const roomId = this.getAttribute('data-room-id');
                window.location.href = 'reservations?roomId=' + roomId;
            });
        });
        
        // Gérer les boutons de suppression
        const deleteButtons = document.querySelectorAll('.delete-overlay');
        deleteButtons.forEach(button => {
            button.addEventListener('click', function(e) {
                e.stopPropagation(); // Empêcher la propagation
                const roomId = this.getAttribute('data-room-id');
                removeFavorite(roomId, this);
            });
        });
    });

    function removeFavorite(roomId, buttonElement) {
        if(confirm('Êtes-vous sûr de vouloir retirer cette salle de vos favoris ?')) {
            // Animation de suppression
            const card = buttonElement.closest('.favorite-card');
            card.style.opacity = '0';
            card.style.transform = 'scale(0.8)';
            
            // Envoyer la requête de suppression
            fetch('favorites?roomId=' + roomId + '&action=remove', {
                method: 'POST'
            })
            .then(response => {
                if(response.ok) {
                    // Attendre la fin de l'animation avant de recharger
                    setTimeout(() => {
                        location.reload();
                    }, 300);
                } else {
                    // Restaurer la carte en cas d'erreur
                    card.style.opacity = '1';
                    card.style.transform = 'scale(1)';
                    alert('Erreur lors de la suppression du favori');
                }
            })
            .catch(error => {
                // Restaurer la carte en cas d'erreur
                card.style.opacity = '1';
                card.style.transform = 'scale(1)';
                console.error('Erreur:', error);
                alert('Erreur lors de la suppression du favori');
            });
        }
    }
</script>
</body>
</html>