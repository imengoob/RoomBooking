<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.smartroombooking.entities.Reservation" %>
<%@ page import="com.smartroombooking.entities.User" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
    String contextPath = request.getContextPath();
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Réservations - Room Booking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        body { background: #f5f7fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar { background: var(--primary-gradient); box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .page-header { background: white; border-radius: 15px; padding: 30px; margin-bottom: 30px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); }
        .reservation-card { background: white; border-radius: 15px; padding: 20px; margin-bottom: 20px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); transition: transform 0.3s ease, box-shadow 0.3s ease; }
        .reservation-card:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0,0,0,0.15); }
        .status-badge { padding: 8px 16px; border-radius: 20px; font-size: 12px; font-weight: 600; text-transform: uppercase; }
        .status-confirmed { background: linear-gradient(135deg, #28a745 0%, #218838 100%); color: white; }
        .status-pending { background: linear-gradient(135deg, #ffc107 0%, #e0a800 100%); color: white; }
        .status-cancelled { background: linear-gradient(135deg, #6c757d 0%, #5a6268 100%); color: white; }
        .status-completed { background: linear-gradient(135deg, #17a2b8 0%, #138496 100%); color: white; }
        .room-image { width: 80px; height: 80px; object-fit: cover; border-radius: 10px; }
        .btn-action { padding: 8px 16px; border-radius: 8px; font-size: 14px; font-weight: 500; transition: all 0.3s ease; }
        .empty-state { text-align: center; padding: 60px 20px; background: white; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); }
    </style>
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="<%= contextPath %>/dashboard">
            <i class="fas fa-building me-2"></i> Room Booking
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="<%= contextPath %>/dashboard"><i class="fas fa-home me-1"></i>Accueil</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= contextPath %>/rooms"><i class="fas fa-door-open me-1"></i>Salles</a></li>
                <li class="nav-item"><a class="nav-link active" href="<%= contextPath %>/reservations"><i class="fas fa-calendar-check me-1"></i>Réservations</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= contextPath %>/notifications"><i class="fas fa-bell me-1"></i>Notifications</a></li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-user-circle me-1"></i><%= currentUser.getFullName() %>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="<%= contextPath %>/logout"><i class="fas fa-sign-out-alt me-2"></i>Déconnexion</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <!-- Page Header -->
    <div class="page-header">
        <div class="row align-items-center">
            <div class="col-md-8">
                <h2 class="mb-0"><i class="fas fa-calendar-check me-3" style="color: #667eea;"></i>Mes Réservations</h2>
                <p class="text-muted mt-2">Gérez toutes vos réservations de salles</p>
            </div>
            <div class="col-md-4 text-end">
                <a href="<%= contextPath %>/reservations?action=new" class="btn btn-primary btn-action">
                    <i class="fas fa-plus me-2"></i>Nouvelle Réservation
                </a>
            </div>
        </div>
    </div>

    <!-- Messages -->
    <% if (error != null) { %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-circle me-2"></i><%= error %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>
    <% if (success != null) { %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i><%= success %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <!-- Liste des réservations -->
    <% if (reservations != null && !reservations.isEmpty()) {
        DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm");
        
        for (Reservation res : reservations) {
            String statusClass = "";
            String statusText = "";
            switch (res.getStatus()) {
                case CONFIRMED: statusClass = "status-confirmed"; statusText = "Confirmée"; break;
                case PENDING: statusClass = "status-pending"; statusText = "En attente"; break;
                case CANCELLED: statusClass = "status-cancelled"; statusText = "Annulée"; break;
                case COMPLETED: statusClass = "status-completed"; statusText = "Terminée"; break;
            }
    %>
    <div class="reservation-card" id="reservation-<%= res.getId() %>">
        <div class="row align-items-center">
            <div class="col-md-2 text-center">
                <% if (res.getRoom().getImageUrl() != null) { %>
                    <img src="<%= res.getRoom().getImageUrl() %>" class="room-image" alt="<%= res.getRoom().getName() %>">
                <% } else { %>
                    <div class="room-image d-flex align-items-center justify-content-center bg-light">
                        <i class="fas fa-door-open fa-2x text-muted"></i>
                    </div>
                <% } %>
            </div>
            <div class="col-md-6">
                <h5 class="mb-2"><i class="fas fa-door-open me-2" style="color: #667eea;"></i><%= res.getRoom().getName() %></h5>
                <p class="mb-1 text-muted">
                    <i class="fas fa-calendar me-2"></i><%= res.getStartDatetime().format(dateFormatter) %>
                </p>
                <p class="mb-1 text-muted">
                    <i class="fas fa-clock me-2"></i><%= res.getStartDatetime().format(timeFormatter) %> - <%= res.getEndDatetime().format(timeFormatter) %>
                </p>
                <% if (res.getPurpose() != null && !res.getPurpose().isEmpty()) { %>
                    <p class="mb-0 text-muted"><i class="fas fa-info-circle me-2"></i><%= res.getPurpose() %></p>
                <% } %>
            </div>
            <div class="col-md-2 text-center">
                <span class="status-badge <%= statusClass %>"><%= statusText %></span>
            </div>
            <div class="col-md-2 text-end">
                <div class="btn-group-vertical" role="group">
                    <!--  <a href="<%= contextPath %>/reservations?action=view&id=<%= res.getId() %>" 
                       class="btn btn-sm btn-outline-primary mb-1">
                        <i class="fas fa-eye"></i> Voir
                    </a> -->
                   <!--   <% if (res.canBeModified()) { %>
                        <a href="<%= contextPath %>/reservations?action=edit&id=<%= res.getId() %>" 
                           class="btn btn-sm btn-outline-warning mb-1">
                            <i class="fas fa-edit"></i> Modifier
                        </a>
                    <% } %>-->
                    <% if (res.canBeCancelled()) { %>
                      <!--  <button onclick="cancelReservation(<%= res.getId() %>)" 
                                class="btn btn-sm btn-outline-danger">
                            <i class="fas fa-times"></i> Annuler
                        </button>-->
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    <% }} else { %>
        <div class="empty-state">
            <i class="fas fa-calendar-times fa-5x text-muted mb-3"></i>
            <h4 class="text-muted">Aucune réservation</h4>
            <p class="text-muted">Vous n'avez pas encore de réservations</p>
            <a href="<%= contextPath %>/rooms" class="btn btn-primary mt-3">
                <i class="fas fa-door-open me-2"></i>Parcourir les salles
            </a>
        </div>
    <% } %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
function cancelReservation(reservationId) {
    if (confirm('Êtes-vous sûr de vouloir annuler cette réservation ?')) {
        fetch('<%= contextPath %>/reservations', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=cancel&id=' + reservationId
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                alert('Réservation annulée avec succès');
                location.reload();
            } else {
                alert('Erreur: ' + data.message);
            }
        })
        .catch(error => {
            alert('Erreur lors de l\'annulation: ' + error);
        });
    }
}
</script>
</body>
</html>