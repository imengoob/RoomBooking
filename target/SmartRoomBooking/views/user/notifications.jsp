<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.smartroombooking.entities.Notification" %>
<%@ page import="com.smartroombooking.entities.User" %>
<%
    // Vérifier si l'utilisateur est connecté
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    List<Notification> notifications = (List<Notification>) request.getAttribute("notifications");
    Long unreadCount = (Long) request.getAttribute("unreadCount");
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notifications - Room Booking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        body { background: #f5f7fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar { background: var(--primary-gradient); box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .notification-header, .notification-card, .empty-state { background: white; border-radius: 15px; padding: 20px; margin-bottom: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); }
        .notification-card.unread { background: #f8f9ff; border-left: 4px solid #667eea; position: relative; }
        .notification-card.unread::before { content: ''; position: absolute; top: 0; left: 0; width: 4px; height: 100%; background: var(--primary-gradient); animation: pulse 2s infinite; }
        @keyframes pulse { 0%, 100% { opacity: 1; } 50% { opacity: 0.5; } }
        .notification-icon { width: 50px; height: 50px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 24px; color: white; flex-shrink: 0; }
        .notification-icon.info { background: linear-gradient(135deg, #17a2b8 0%, #138496 100%); }
        .notification-icon.success { background: linear-gradient(135deg, #28a745 0%, #218838 100%); }
        .notification-icon.warning { background: linear-gradient(135deg, #ffc107 0%, #e0a800 100%); }
        .notification-icon.error { background: linear-gradient(135deg, #dc3545 0%, #c82333 100%); }
        .notification-content { flex: 1; padding: 0 20px; }
        .notification-title { font-weight: 600; margin-bottom: 5px; color: #2c3e50; }
        .notification-message { color: #6c757d; font-size: 14px; line-height: 1.5; }
        .notification-time { color: #adb5bd; font-size: 12px; display: flex; align-items: center; gap: 5px; }
        .notification-actions { display: flex; gap: 10px; align-items: center; }
        .btn-action { border: none; border-radius: 8px; padding: 8px 15px; font-size: 13px; font-weight: 500; transition: all 0.3s ease; cursor: pointer; }
        .btn-mark-read { background: #e9ecef; color: #495057; }
        .btn-mark-read:hover { background: #667eea; color: white; }
        .btn-delete { background: #fee; color: #dc3545; }
        .btn-delete:hover { background: #dc3545; color: white; }
        .notification-link { background: #667eea; color: white; padding: 6px 12px; border-radius: 6px; text-decoration: none; font-size: 12px; font-weight: 500; transition: all 0.3s ease; }
        .notification-link:hover { background: #764ba2; color: white; transform: translateY(-2px); }
    </style>
</head>
<body>

<!-- Navbar -->
<jsp:include page="/views/user/notification-widget.jsp" />

<div class="container mt-4">
    <div class="notification-header">
        <div class="row align-items-center">
            <div class="col-md-6">
                <h2 class="mb-0"><i class="fas fa-bell me-3" style="color: #667eea;"></i>Mes Notifications</h2>
                <% if (unreadCount != null && unreadCount > 0) { %>
                    <span class="badge bg-primary mt-2"><%= unreadCount %> non lue<%= unreadCount > 1 ? "s" : "" %></span>
                <% } %>
            </div>
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="<%= contextPath %>/dashboard"><i class="fas fa-home me-1"></i>Accueil</a></li></ul>
            <div class="col-md-6 text-end">
                <div class="btn-group" role="group">
                    <a href="<%= contextPath %>/notifications" class="btn btn-outline-secondary <%= request.getParameter("filter") == null ? "active" : "" %>">Toutes</a>
                    <a href="<%= contextPath %>/notifications?filter=unread" class="btn btn-outline-secondary <%= "unread".equals(request.getParameter("filter")) ? "active" : "" %>">Non lues</a>
                    <a href="<%= contextPath %>/notifications?filter=read" class="btn btn-outline-secondary <%= "read".equals(request.getParameter("filter")) ? "active" : "" %>">Lues</a>
                </div>
            </div>
        </div>
    </div>

    <% if (notifications != null && !notifications.isEmpty()) {
        for (Notification notif : notifications) {
            String iconClass = "";
            String typeClass = notif.getType().name().toLowerCase();
            switch (notif.getType()) {
                case INFO: iconClass = "fa-info-circle"; break;
                case SUCCESS: iconClass = "fa-check-circle"; break;
                case WARNING: iconClass = "fa-exclamation-triangle"; break;
                case ERROR: iconClass = "fa-times-circle"; break;
            }
    %>
    <div class="notification-card <%= !notif.isRead() ? "unread" : "" %>" id="notif-<%= notif.getId() %>">
        <div class="d-flex align-items-start">
            <div class="notification-icon <%= typeClass %>"><i class="fas <%= iconClass %>"></i></div>
            <div class="notification-content">
                <div class="notification-title">
                    <%= notif.getType().name() %>
                    <% if (!notif.isRead()) { %>
                        <span class="badge bg-primary ms-2" style="font-size: 10px;">Nouveau</span>
                    <% } %>
                </div>
                <div class="notification-message"><%= notif.getMessage() %></div>
                <div class="notification-time mt-2"><i class="fas fa-clock"></i> <%= notif.getCreatedAt() %></div>
            </div>
            <div class="notification-actions">
                <% if (notif.getReservation() != null) { %>
                    <a href="<%= contextPath %>/reservations" class="notification-link"><i class="fas fa-eye me-1"></i>Voir</a>
                <% } %>
                <% if (!notif.isRead()) { %>
                    <button class="btn btn-action btn-mark-read" onclick="markAsRead(<%= notif.getId() %>)" title="Marquer comme lu">
                        <i class="fas fa-check"></i>
                    </button>
                <% } %>
                <button class="btn btn-action btn-delete" onclick="deleteNotification(<%= notif.getId() %>)" title="Supprimer">
                    <i class="fas fa-trash"></i>
                </button>
            </div>
        </div>
    </div>
    <% }} else { %>
        <div class="empty-state text-center">
            <i class="fas fa-bell-slash fa-5x mb-3" style="color: #d0d0d0;"></i>
            <h4 class="text-muted">Aucune notification</h4>
            <p class="text-muted">Vous n'avez pas encore de notifications</p>
            <a href="<%= contextPath %>/user/rooms" class="btn btn-primary mt-3"><i class="fas fa-door-open me-2"></i>Parcourir les salles</a>
        </div>
    <% } %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // ===== CORRECTION CRITIQUE: CHANGEZ L'URL ICI =====
    // AVANT (INCORRECT): var notifUrl = '<%= contextPath %>/user/notifications';
    // APRÈS (CORRECT):
    var notifUrl = '<%= contextPath %>/notifications';
    
    console.log('✅ URL des notifications configurée:', notifUrl);

    function deleteNotification(notifId) {
        console.log('🗑️ Suppression de la notification ID:', notifId);
        
        if (!confirm('Êtes-vous sûr de vouloir supprimer cette notification ?')) {
            console.log('❌ Suppression annulée par l\'utilisateur');
            return;
        }

        const card = document.getElementById('notif-' + notifId);
        if (card) {
            card.style.opacity = '0.5';
            card.style.pointerEvents = 'none';
        }

        const formData = new URLSearchParams();
        formData.append('action', 'delete');
        formData.append('id', notifId);

        console.log('📤 Envoi de la requête DELETE vers:', notifUrl);
        console.log('📝 Données:', formData.toString());

        fetch(notifUrl, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: formData.toString()
        })
        .then(response => {
            console.log('📥 Réponse reçue - Statut:', response.status);
            if (!response.ok) {
                throw new Error('Erreur HTTP: ' + response.status);
            }
            return response.json();
        })
        .then(data => {
            console.log('✅ Données reçues:', data);
            
            if (data.success) {
                console.log('✅ Suppression réussie');
                if (card) {
                    card.style.transition = 'all 0.3s ease';
                    card.style.transform = 'translateX(100%)';
                    card.style.opacity = '0';
                    
                    setTimeout(() => {
                        card.remove();
                        updateUnreadCount();
                        checkEmpty();
                        console.log('✅ Carte supprimée du DOM');
                    }, 300);
                }
            } else {
                console.error('❌ Échec de la suppression:', data.error);
                if (card) {
                    card.style.opacity = '1';
                    card.style.pointerEvents = 'auto';
                }
                alert('Erreur lors de la suppression: ' + (data.error || 'Erreur inconnue'));
            }
        })
        .catch(error => {
            console.error('❌ Erreur réseau ou parsing:', error);
            if (card) {
                card.style.opacity = '1';
                card.style.pointerEvents = 'auto';
            }
            alert('Une erreur est survenue: ' + error.message);
        });
    }

    function markAsRead(notifId) {
        console.log('✓ Marquage comme lu:', notifId);
        
        const formData = new URLSearchParams();
        formData.append('action', 'markRead');
        formData.append('id', notifId);

        fetch(notifUrl, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: formData.toString()
        })
        .then(response => response.json())
        .then(data => {
            console.log('✅ Réponse markAsRead:', data);
            
            if (data.success) {
                const card = document.getElementById('notif-' + notifId);
                if (card) {
                    card.classList.remove('unread');
                    const badge = card.querySelector('.badge');
                    if (badge) badge.remove();
                    const btn = card.querySelector('.btn-mark-read');
                    if (btn) btn.remove();
                    updateUnreadCount();
                }
            } else {
                alert('Erreur lors du marquage: ' + (data.error || 'Erreur inconnue'));
            }
        })
        .catch(error => {
            console.error('❌ Erreur:', error);
            alert('Une erreur est survenue.');
        });
    }

    function updateUnreadCount() {
        const unreadCards = document.querySelectorAll('.notification-card.unread').length;
        const badge = document.querySelector('.notification-header .badge.bg-primary');
        
        console.log('📊 Mise à jour du compteur - Non lues:', unreadCards);
        
        if (badge) {
            if (unreadCards === 0) {
                badge.remove();
            } else {
                badge.textContent = unreadCards + ' non lue' + (unreadCards > 1 ? 's' : '');
            }
        }
    }

    function checkEmpty() {
        const remainingCards = document.querySelectorAll('.notification-card').length;
        console.log('📊 Vérification - Notifications restantes:', remainingCards);
        
        if (remainingCards === 0) {
            console.log('🔄 Aucune notification restante - Rechargement de la page');
            location.reload();
        }
    }

    // Test au chargement de la page
    console.log('🔧 Page notifications.jsp chargée');
    console.log('🔧 Context Path:', '<%= contextPath %>');
    console.log('🔧 URL complète:', notifUrl);
</script>
</body>
</html>