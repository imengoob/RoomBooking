<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.smartroombooking.entities.Reservation" %>
<%@ page import="com.smartroombooking.entities.Room" %>
<%@ page import="com.smartroombooking.entities.User" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    Reservation reservation = (Reservation) request.getAttribute("reservation");
    Room selectedRoom = (Room) request.getAttribute("selectedRoom");
    List<Room> rooms = (List<Room>) request.getAttribute("rooms");
    String contextPath = request.getContextPath();
    String error = (String) request.getAttribute("error");
    
    boolean isEdit = reservation != null;
    String pageTitle = isEdit ? "Modifier la Réservation" : "Nouvelle Réservation";
    String submitAction = isEdit ? "update" : "create";
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= pageTitle %> - Room Booking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        body { background: #f5f7fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar { background: var(--primary-gradient); box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-container { background: white; border-radius: 15px; padding: 40px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); max-width: 800px; margin: 30px auto; }
        .form-label { font-weight: 600; color: #2c3e50; margin-bottom: 8px; }
        .form-control, .form-select { border-radius: 10px; padding: 12px; border: 2px solid #e9ecef; }
        .form-control:focus, .form-select:focus { border-color: #667eea; box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25); }
        .btn-submit { background: var(--primary-gradient); color: white; padding: 12px 30px; border-radius: 10px; font-weight: 600; border: none; }
        .btn-submit:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); }
        .room-preview { background: #f8f9fa; border-radius: 10px; padding: 15px; margin-top: 15px; }
        .room-preview img { width: 100px; height: 100px; object-fit: cover; border-radius: 10px; }
    </style>
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="<%= contextPath %>/user/dashboard">
            <i class="fas fa-building me-2"></i>Room Booking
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

<div class="container">
    <div class="form-container">
        <div class="text-center mb-4">
            <h2><i class="fas fa-calendar-plus me-3" style="color: #667eea;"></i><%= pageTitle %></h2>
            <p class="text-muted">Remplissez le formulaire pour <%= isEdit ? "modifier votre" : "créer une" %> réservation</p>
        </div>

        <% if (error != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i><%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <form method="POST" action="<%= contextPath %>/reservations" id="reservationForm">
            <input type="hidden" name="action" value="<%= submitAction %>">
            <% if (isEdit) { %>
                <input type="hidden" name="reservationId" value="<%= reservation.getId() %>">
            <% } %>

            <!-- Sélection de la salle -->
            <div class="mb-4">
                <label for="roomId" class="form-label">
                    <i class="fas fa-door-open me-2"></i>Salle
                </label>
                <% if (isEdit) { %>
                    <input type="hidden" name="roomId" value="<%= reservation.getRoom().getId() %>">
                    <input type="text" class="form-control" value="<%= reservation.getRoom().getName() %>" readonly>
                    <small class="text-muted">La salle ne peut pas être modifiée. Annulez et créez une nouvelle réservation si nécessaire.</small>
                <% } else { %>
                    <select class="form-select" id="roomId" name="roomId" required onchange="updateRoomPreview()">
                        <option value="">-- Sélectionnez une salle --</option>
                        <% if (rooms != null) {
                            for (Room room : rooms) {
                                boolean selected = (selectedRoom != null && selectedRoom.getId().equals(room.getId()));
                        %>
                            <option value="<%= room.getId() %>" 
                                    data-name="<%= room.getName() %>"
                                    data-capacity="<%= room.getCapacity() %>"
                                    data-image="<%= room.getImageUrl() != null ? room.getImageUrl() : "" %>"
                                    <%= selected ? "selected" : "" %>>
                                <%= room.getName() %> (Capacité: <%= room.getCapacity() %> personnes)
                            </option>
                        <% }} %>
                    </select>
                    <div id="roomPreview" class="room-preview d-none">
                        <div class="row align-items-center">
                            <div class="col-auto">
                                <img id="roomImage" src="" alt="Room" class="d-none">
                                <div id="roomIcon" class="d-flex align-items-center justify-content-center bg-white" 
                                     style="width: 100px; height: 100px; border-radius: 10px;">
                                    <i class="fas fa-door-open fa-3x text-muted"></i>
                                </div>
                            </div>
                            <div class="col">
                                <h5 id="roomName"></h5>
                                <p class="mb-0 text-muted"><i class="fas fa-users me-2"></i>Capacité: <span id="roomCapacity"></span> personnes</p>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>

            <!-- Date et heure de début -->
            <div class="mb-4">
                <label for="startDatetime" class="form-label">
                    <i class="fas fa-calendar-alt me-2"></i>Date et heure de début
                </label>
                <input type="datetime-local" class="form-control" id="startDatetime" name="startDatetime" 
                       value="<%= isEdit ? reservation.getStartDatetime().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME) : "" %>"
                       min="<%= java.time.LocalDateTime.now().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME) %>"
                       required>
            </div>

            <!-- Date et heure de fin -->
            <div class="mb-4">
                <label for="endDatetime" class="form-label">
                    <i class="fas fa-calendar-check me-2"></i>Date et heure de fin
                </label>
                <input type="datetime-local" class="form-control" id="endDatetime" name="endDatetime" 
                       value="<%= isEdit ? reservation.getEndDatetime().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME) : "" %>"
                       min="<%= java.time.LocalDateTime.now().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME) %>"
                       required>
            </div>

            <!-- Objectif -->
            <div class="mb-4">
                <label for="purpose" class="form-label">
                    <i class="fas fa-info-circle me-2"></i>Objectif de la réservation
                </label>
                <textarea class="form-control" id="purpose" name="purpose" rows="3" 
                          placeholder="Ex: Réunion d'équipe, Formation, Présentation client..."><%= isEdit && reservation.getPurpose() != null ? reservation.getPurpose() : "" %></textarea>
            </div>

            <!-- Boutons -->
            <div class="d-flex justify-content-between">
                <a href="<%= contextPath %>/reservations" class="btn btn-outline-secondary">
                    <i class="fas fa-times me-2"></i>Annuler
                </a>
                <button type="submit" class="btn btn-submit">
                    <i class="fas fa-check me-2"></i><%= isEdit ? "Enregistrer les modifications" : "Créer la réservation" %>
                </button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
function updateRoomPreview() {
    const select = document.getElementById('roomId');
    const selectedOption = select.options[select.selectedIndex];
    const preview = document.getElementById('roomPreview');
    
    if (selectedOption.value) {
        const name = selectedOption.dataset.name;
        const capacity = selectedOption.dataset.capacity;
        const image = selectedOption.dataset.image;
        
        document.getElementById('roomName').textContent = name;
        document.getElementById('roomCapacity').textContent = capacity;
        
        const imgElement = document.getElementById('roomImage');
        const iconElement = document.getElementById('roomIcon');
        
        if (image) {
            imgElement.src = image;
            imgElement.classList.remove('d-none');
            iconElement.classList.add('d-none');
        } else {
            imgElement.classList.add('d-none');
            iconElement.classList.remove('d-none');
        }
        
        preview.classList.remove('d-none');
    } else {
        preview.classList.add('d-none');
    }
}

// Validation des dates
document.getElementById('reservationForm').addEventListener('submit', function(e) {
    const startDate = new Date(document.getElementById('startDatetime').value);
    const endDate = new Date(document.getElementById('endDatetime').value);
    const now = new Date();
    
    if (startDate < now) {
        e.preventDefault();
        alert('La date de début ne peut pas être dans le passé !');
        return false;
    }
    
    if (endDate <= startDate) {
        e.preventDefault();
        alert('La date de fin doit être après la date de début !');
        return false;
    }
    
    return true;
});

// Initialiser la prévisualisation si une salle est déjà sélectionnée
<% if (selectedRoom != null) { %>
    updateRoomPreview();
<% } %>
</script>
</body>
</html>