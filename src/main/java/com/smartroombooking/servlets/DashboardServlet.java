package com.smartroombooking.servlets;

import com.smartroombooking.entities.User;
import com.smartroombooking.service.ReservationService;
import com.smartroombooking.service.RoomService;
import com.smartroombooking.service.FavoriteService;
import com.smartroombooking.service.NotificationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private ReservationService reservationService = new ReservationService();
    private RoomService roomService = new RoomService();
    private FavoriteService favoriteService = new FavoriteService();
    private NotificationService notificationService = new NotificationService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        User user = (User) session.getAttribute("currentUser");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            // Récupérer les statistiques
            int totalReservations = reservationService.getUserReservations(user.getId()).size();
            int activeReservations = reservationService.getActiveReservationsCount(user.getId());
            int favoriteRooms = favoriteService.getFavoriteCount(user.getId());
            int totalRooms = roomService.getAllRooms().size();
            Long unreadCount = notificationService.countUnreadByUser(user.getId());


            // Passer les données à la JSP
            request.setAttribute("currentUser", user);
            request.setAttribute("totalReservations", totalReservations);
            request.setAttribute("activeReservations", activeReservations);
            request.setAttribute("favoriteRooms", favoriteRooms);
            request.setAttribute("totalRooms", totalRooms);
            request.setAttribute("unreadCount", unreadCount);

            // IMPORTANT: Utiliser le bon chemin vers la JSP
            request.getRequestDispatcher("/views/user/dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors du chargement du dashboard: " + e.getMessage());
            request.getRequestDispatcher("/views/error.jsp").forward(request, response);
        }
    }
}