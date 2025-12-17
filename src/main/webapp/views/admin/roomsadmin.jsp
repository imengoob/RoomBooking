<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.smartroombooking.service.RoomService" %>
<%@ page import="com.smartroombooking.entities.Room" %>
<%@ page import="java.util.List" %>

<%
    RoomService roomService = new RoomService();
    List<Room> rooms = roomService.getAllRooms();

    String message = "";

    // Gestion des actions via doGet ou doPost du servlet
    if(request.getParameter("message") != null){
        message = request.getParameter("message");
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Salles - Admin</title>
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
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            min-height: 100vh;
            padding: 30px 20px;
            position: relative;
            overflow-x: hidden;
        }

        /* Animated particles */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 15% 50%, rgba(255, 255, 255, 0.15) 0%, transparent 50%),
                radial-gradient(circle at 85% 30%, rgba(255, 255, 255, 0.15) 0%, transparent 50%),
                radial-gradient(circle at 50% 85%, rgba(255, 255, 255, 0.15) 0%, transparent 50%);
            pointer-events: none;
            z-index: 0;
            animation: particleFloat 25s ease infinite;
        }

        @keyframes particleFloat {
            0%, 100% { transform: translate(0, 0); }
            33% { transform: translate(30px, -30px); }
            66% { transform: translate(-20px, 20px); }
        }

        .container {
            max-width: 1600px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        /* Header */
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
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 10px 30px rgba(245, 87, 108, 0.4);
            animation: iconPulse 2s infinite;
        }

        @keyframes iconPulse {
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
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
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

        .back-btn {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 14px 32px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
            box-shadow: 0 6px 20px rgba(245, 87, 108, 0.4);
        }

        .back-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(245, 87, 108, 0.6);
        }

        /* Success Message */
        .success-message {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            padding: 20px 35px;
            border-radius: 15px;
            margin-bottom: 30px;
            display: <%= message.isEmpty() ? "none" : "flex" %>;
            align-items: center;
            gap: 15px;
            box-shadow: 0 10px 30px rgba(16, 185, 129, 0.3);
            animation: slideIn 0.5s ease;
            font-weight: 600;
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
            backdrop-filter: blur(20px);
            border-radius: 25px;
            padding: 45px;
            margin-bottom: 30px;
            box-shadow: 0 25px 70px rgba(0, 0, 0, 0.3);
            animation: fadeInUp 0.6s ease 0.2s both;
            border: 1px solid rgba(255, 255, 255, 0.3);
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

        .form-card h2 {
            color: #2d3748;
            font-size: 26px;
            margin-bottom: 35px;
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: 20px;
            border-bottom: 3px solid #f093fb;
            font-weight: 800;
        }

        .form-card h2 i {
            color: #f093fb;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .form-group label {
            color: #4a5568;
            font-weight: 700;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group label i {
            color: #f093fb;
            font-size: 16px;
        }

        .form-group input,
        .form-group select {
            padding: 15px 20px;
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
            border-color: #f093fb;
            box-shadow: 0 0 0 4px rgba(240, 147, 251, 0.1);
        }

        .submit-btn {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 18px 45px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 6px 20px rgba(245, 87, 108, 0.4);
            display: flex;
            align-items: center;
            gap: 10px;
            justify-content: center;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(245, 87, 108, 0.6);
        }

        /* Rooms Grid */
        .rooms-section {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 25px;
            padding: 45px;
            box-shadow: 0 25px 70px rgba(0, 0, 0, 0.3);
            animation: fadeInUp 0.6s ease 0.4s both;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .rooms-section h2 {
            color: #2d3748;
            font-size: 26px;
            margin-bottom: 35px;
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: 20px;
            border-bottom: 3px solid #f093fb;
            font-weight: 800;
        }

        .rooms-section h2 i {
            color: #f093fb;
        }

        .rooms-section h2 .room-count {
            margin-left: auto;
            font-size: 18px;
            color: #f093fb;
            background: rgba(240, 147, 251, 0.1);
            padding: 8px 18px;
            border-radius: 20px;
        }

        .rooms-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
            gap: 30px;
        }

        .room-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            border: 2px solid transparent;
        }

        .room-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(245, 87, 108, 0.3);
            border-color: #f093fb;
        }

        .room-image {
            width: 100%;
            height: 220px;
            object-fit: cover;
            border-bottom: 3px solid #f093fb;
        }

        .room-no-image {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: #adb5bd;
        }

        .room-no-image i {
            font-size: 48px;
        }

        .room-no-image span {
            font-size: 14px;
            font-weight: 600;
        }

        .room-content {
            padding: 25px;
        }

        .room-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .room-id {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        .room-status {
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .status-available {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
        }

        .status-unavailable {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
        }

        .room-fields {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-bottom: 20px;
        }

        .field-row {
            display: grid;
            grid-template-columns: 1fr 2fr;
            gap: 10px;
            align-items: center;
        }

        .field-label {
            color: #64748b;
            font-size: 13px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .field-label i {
            color: #f093fb;
        }

        .field-row input,
        .field-row select {
            padding: 10px 14px;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 14px;
            font-family: 'Inter', sans-serif;
            transition: all 0.3s ease;
        }

        .field-row input:focus,
        .field-row select:focus {
            outline: none;
            border-color: #f093fb;
            box-shadow: 0 0 0 3px rgba(240, 147, 251, 0.1);
        }

        .room-actions {
            display: flex;
            gap: 12px;
            padding-top: 20px;
            border-top: 2px solid #e2e8f0;
        }

        .action-btn {
            flex: 1;
            padding: 12px 20px;
            border: none;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-edit {
            background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(59, 130, 246, 0.3);
        }

        .btn-edit:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(59, 130, 246, 0.5);
        }

        .btn-delete {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(239, 68, 68, 0.3);
        }

        .btn-delete:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(239, 68, 68, 0.5);
        }

        /* Responsive */
        @media (max-width: 1200px) {
            .rooms-grid {
                grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            }
        }

        @media (max-width: 768px) {
            body {
                padding: 15px;
            }

            .header {
                flex-direction: column;
                gap: 20px;
                text-align: center;
                padding: 30px 25px;
            }

            .header-title h1 {
                font-size: 26px;
            }

            .form-card,
            .rooms-section {
                padding: 25px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .rooms-grid {
                grid-template-columns: 1fr;
            }

            .field-row {
                grid-template-columns: 1fr;
            }
        }

        /* Loading animation */
        @keyframes shimmer {
            0% {
                background-position: -1000px 0;
            }
            100% {
                background-position: 1000px 0;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <div class="header-left">
                <div class="header-icon">
                    <i class="fas fa-door-open"></i>
                </div>
                <div class="header-title">
                    <h1>Gestion des Salles</h1>
                    <p>Administrez et configurez toutes les salles de réservation</p>
                </div>
            </div>
            <a href="<%= request.getContextPath() %>/views/admin/admin_dashboard.jsp" class="back-btn">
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

        <!-- Add Room Form -->
        <div class="form-card">
            <h2>
                <i class="fas fa-plus-circle"></i>
                Ajouter une nouvelle salle
            </h2>
            <form method="post" action="<%= request.getContextPath() %>/roomsadmin">
                <input type="hidden" name="action" value="add"/>
                <div class="form-grid">
                    <div class="form-group">
                        <label>
                            <i class="fas fa-tag"></i>
                            Nom
                        </label>
                        <input type="text" name="name" required placeholder="Ex: Salle de conférence A"/>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fas fa-users"></i>
                            Capacité
                        </label>
                        <input type="number" name="capacity" required placeholder="Ex: 20"/>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fas fa-layer-group"></i>
                            Étage
                        </label>
                        <input type="number" name="floor" placeholder="Ex: 2"/>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fas fa-building"></i>
                            Bâtiment
                        </label>
                        <input type="text" name="building" placeholder="Ex: Bâtiment Principal"/>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fas fa-image"></i>
                            URL Image
                        </label>
                        <input type="text" name="imageUrl" placeholder="https://example.com/image.jpg"/>
                    </div>
                  <!--    <div class="form-group">
                          <label>
                            <i class="fas fa-tools"></i>
                            Équipements (JSON)
                        </label>
                        <input type="text" name="equipment" placeholder='{"wifi": true, "projector": true}'/>
                    </div>-->
                    <div class="form-group" style="grid-column: 1 / -1;">
                        <label>
                            <i class="fas fa-align-left"></i>
                            Description
                        </label>
                        <input type="text" name="description" placeholder="Description détaillée de la salle"/>
                    </div>
                </div>
                <button type="submit" class="submit-btn">
                    <i class="fas fa-plus"></i>
                    Ajouter la salle
                </button>
            </form>
        </div>

        <!-- Rooms List -->
        <div class="rooms-section">
            <h2>
                <i class="fas fa-list-ul"></i>
                Liste des salles
                <span class="room-count">
                    <i class="fas fa-door-open"></i>
                    <%= rooms.size() %> salle<%= rooms.size() > 1 ? "s" : "" %>
                </span>
            </h2>

            <div class="rooms-grid">
                <% for(Room room : rooms) { %>
                <div class="room-card">
                    <% if(room.getImageUrl() != null && !room.getImageUrl().isEmpty()) { %>
                        <img src="<%= room.getImageUrl() %>" 
                             alt="<%= room.getName() %>" 
                             class="room-image"/>
                    <% } else { %>
                        <div class="room-image room-no-image">
                            <i class="fas fa-image"></i>
                            <span>Aucune image</span>
                        </div>
                    <% } %>
                    
                    <div class="room-content">
                        <div class="room-header">
                            <span class="room-id">
                                <i class="fas fa-hashtag"></i> <%= room.getId() %>
                            </span>
                            <span class="room-status <%= room.getIsAvailable() ? "status-available" : "status-unavailable" %>">
                                <i class="fas fa-<%= room.getIsAvailable() ? "check-circle" : "times-circle" %>"></i>
                                <%= room.getIsAvailable() ? "Disponible" : "Indisponible" %>
                            </span>
                        </div>

                        <form method="post" action="<%= request.getContextPath() %>/roomsadmin">
                            <input type="hidden" name="id" value="<%= room.getId() %>"/>
                            <input type="hidden" name="action" value="edit"/>
                            
                            <div class="room-fields">
                                <div class="field-row">
                                    <span class="field-label">
                                        <i class="fas fa-tag"></i>
                                        Nom
                                    </span>
                                    <input type="text" name="name" value="<%= room.getName() %>"/>
                                </div>

                                <div class="field-row">
                                    <span class="field-label">
                                        <i class="fas fa-align-left"></i>
                                        Description
                                    </span>
                                    <input type="text" name="description" value="<%= room.getDescription() != null ? room.getDescription() : "" %>"/>
                                </div>

                                <div class="field-row">
                                    <span class="field-label">
                                        <i class="fas fa-users"></i>
                                        Capacité
                                    </span>
                                    <input type="number" name="capacity" value="<%= room.getCapacity() %>"/>
                                </div>

                                <div class="field-row">
                                    <span class="field-label">
                                        <i class="fas fa-layer-group"></i>
                                        Étage
                                    </span>
                                    <input type="number" name="floor" value="<%= room.getFloor() != null ? room.getFloor() : "" %>"/>
                                </div>

                                <div class="field-row">
                                    <span class="field-label">
                                        <i class="fas fa-building"></i>
                                        Bâtiment
                                    </span>
                                    <input type="text" name="building" value="<%= room.getBuilding() != null ? room.getBuilding() : "" %>"/>
                                </div>

                                <div class="field-row">
                                    <span class="field-label">
                                        <i class="fas fa-image"></i>
                                        URL Image
                          
                                    </span>
                                    <input type="text" name="imageUrl" value="<%= room.getImageUrl() != null ? room.getImageUrl() : "" %>"/>
                                </div> 

                              <!--   <div class="field-row">
                                    <span class="field-label">
                                        <i class="fas fa-toggle-on"></i>
                                        Disponibilité
                                    </span>
                                    <select name="isAvailable">
                                        <option value="true" <%= room.getIsAvailable() ? "selected" : "" %>>Disponible</option>
                                        <option value="false" <%= !room.getIsAvailable() ? "selected" : "" %>>Indisponible</option>
                                    </select>
                                </div>--> 
                            </div>

                            <div class="room-actions">
                                <button type="submit" class="action-btn btn-edit">
                                    <i class="fas fa-edit"></i>
                                    Modifier
                                </button>
                        </form>
                                <form method="post" action="<%= request.getContextPath() %>/roomsadmin" 
                                      onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer cette salle ?');" 
                                      style="flex: 1;">
                                    <input type="hidden" name="id" value="<%= room.getId() %>"/>
                                    <input type="hidden" name="action" value="delete"/>
                                    <button type="submit" class="action-btn btn-delete" style="width: 100%;">
                                        <i class="fas fa-trash-alt"></i>
                                        Supprimer
                                    </button>
                                </form>
                            </div>
                    </div>
                </div>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>