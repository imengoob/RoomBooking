package com.smartroombooking.servlets;

import com.smartroombooking.entities.Notification;
import com.smartroombooking.entities.User;
import com.smartroombooking.service.NotificationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

/**
 * Servlet pour la gestion des notifications
 */
@WebServlet(name = "NotificationServlet", urlPatterns = {"/notifications"})
public class NotificationServlet extends HttpServlet {

    private NotificationService notificationService;

    @Override
    public void init() throws ServletException {
        notificationService = new NotificationService();
    }

    // Méthode utilitaire pour récupérer l'utilisateur connecté
    private User getCurrentUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (User) session.getAttribute("currentUser");
        }
        return null;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        User currentUser = getCurrentUser(request);
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String filter = request.getParameter("filter");

        try {
            List<Notification> notifications;

            if ("unread".equals(filter)) {
                notifications = notificationService.getUnreadNotificationsByUser(currentUser.getId());
            } else if ("read".equals(filter)) {
                notifications = notificationService.getReadNotificationsByUser(currentUser.getId());
            } else {
                notifications = notificationService.getNotificationsByUser(currentUser.getId());
            }

            Long unreadCount = notificationService.countUnreadByUser(currentUser.getId());

            request.setAttribute("notifications", notifications);
            request.setAttribute("unreadCount", unreadCount);
            request.getRequestDispatcher("/views/user/notifications.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors du chargement des notifications");
            request.getRequestDispatcher("/views/user/notifications.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        User currentUser = getCurrentUser(request);
        if (currentUser == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        String action = request.getParameter("action");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
            boolean success = false;
            Long notifId;

            switch (action) {
                case "markRead":
                    notifId = Long.parseLong(request.getParameter("id"));
                    success = notificationService.markAsRead(notifId, currentUser.getId());
                    break;

                case "delete":
                    notifId = Long.parseLong(request.getParameter("id"));
                    success = notificationService.deleteNotification(notifId, currentUser.getId());
                    break;

                case "markAllRead":
                    success = notificationService.markAllAsReadForUser(currentUser.getId());
                    break;

                case "deleteAllRead":
                    success = notificationService.deleteAllReadForUser(currentUser.getId());
                    break;
            }

            out.print("{\"success\":" + success + "}");

        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"success\":false,\"error\":\"" + e.getMessage() + "\"}");
        }
    }
}
