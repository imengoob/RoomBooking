package com.smartroombooking.servlets;

import com.smartroombooking.service.ReservationService;
import com.smartroombooking.entities.User;
import com.smartroombooking.entities.Reservation;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/reservationAdmin")
public class ReservationAdminServlet extends HttpServlet {
    
    private ReservationService reservationService = new ReservationService();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Récupérer l'utilisateur courant
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        User currentUser = (User) session.getAttribute("currentUser");
        
        // Vérifier rôle admin
        if (currentUser == null || !currentUser.getRole().name().equals("ADMIN")) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        // Récupérer toutes les réservations
        List<Reservation> reservations = reservationService.getAllReservations();
        request.setAttribute("reservations", reservations);
        
        // Forward vers JSP
        request.getRequestDispatcher("/views/admin/reservationAdmin.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        User currentUser = (User) session.getAttribute("currentUser");
        
        // Vérifier que c'est un admin
        if (currentUser == null || !currentUser.getRole().name().equals("ADMIN")) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("cancel".equals(action)) {
                cancelReservation(request, response, currentUser);
            } else if ("confirm".equals(action)) {
                confirmReservation(request, response, currentUser);
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Action invalide");
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Rediriger avec message d'erreur
            session.setAttribute("error", e.getMessage());
            response.sendRedirect(request.getContextPath() + "/reservationAdmin");
        }
    }
    
    /**
     * Annuler une réservation (Admin)
     */
    private void cancelReservation(HttpServletRequest request, HttpServletResponse response, User admin) 
            throws Exception {
        
        Long reservationId = Long.parseLong(request.getParameter("id"));
        HttpSession session = request.getSession();
        
        try {
            boolean cancelled = reservationService.cancelReservation(reservationId, admin);
            
            if (cancelled) {
                session.setAttribute("success", "La réservation #" + reservationId + " a été annulée avec succès. L'utilisateur a été notifié.");
            } else {
                session.setAttribute("error", "Échec de l'annulation de la réservation #" + reservationId);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Erreur lors de l'annulation: " + e.getMessage());
        }
        
        // Rediriger vers la liste
        response.sendRedirect(request.getContextPath() + "/reservationAdmin");
    }
    
    /**
     * CORRECTION: Confirmer une réservation (Admin)
     * Envoie une notification à l'utilisateur
     */
    private void confirmReservation(HttpServletRequest request, HttpServletResponse response, User admin) 
            throws Exception {
        
        Long reservationId = Long.parseLong(request.getParameter("id"));
        
        try {
            // Confirmer la réservation (cela enverra automatiquement la notification)
            Reservation confirmed = reservationService.confirmReservation(reservationId, admin);
            
            // Message de succès pour l'admin
            HttpSession session = request.getSession();
            session.setAttribute("success", 
                "La réservation #" + reservationId + " a été confirmée avec succès. " +
                "L'utilisateur " + confirmed.getUser().getFullName() + " a été notifié.");
            
        } catch (Exception e) {
            HttpSession session = request.getSession();
            session.setAttribute("error", "Erreur lors de la confirmation: " + e.getMessage());
            throw e;
        }
        
        // Rediriger vers la liste
        response.sendRedirect(request.getContextPath() + "/reservationAdmin");
    }
}