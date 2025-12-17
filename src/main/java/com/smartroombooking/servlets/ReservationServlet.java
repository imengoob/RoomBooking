package com.smartroombooking.servlets;

import com.smartroombooking.entities.Reservation;
import com.smartroombooking.entities.Room;
import com.smartroombooking.entities.User;
import com.smartroombooking.service.ReservationService;
import com.smartroombooking.service.RoomService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Optional;

@WebServlet(name = "ReservationServlet", urlPatterns = {"/reservations"})
public class ReservationServlet extends HttpServlet {
    
    private ReservationService reservationService;
    private RoomService roomService;
    
    @Override
    public void init() throws ServletException {
        reservationService = new ReservationService();
        roomService = new RoomService();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        User currentUser = (User) session.getAttribute("currentUser");
        String action = request.getParameter("action");
        
        try {
            if ("view".equals(action)) {
                viewReservation(request, response, currentUser);
            } else if ("edit".equals(action)) {
                editReservationForm(request, response, currentUser);
            } else if ("new".equals(action)) {
                newReservationForm(request, response, currentUser);
            } else {
                listReservations(request, response, currentUser);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur: " + e.getMessage());
            request.getRequestDispatcher("/views/user/reservations.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        User currentUser = (User) session.getAttribute("currentUser");
        String action = request.getParameter("action");
        
        try {
            if ("create".equals(action)) {
                createReservation(request, response, currentUser);
            } else if ("update".equals(action)) {
                updateReservation(request, response, currentUser);
            } else if ("cancel".equals(action)) {
                cancelReservation(request, response, currentUser);
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Action invalide");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur: " + e.getMessage());
            request.getRequestDispatcher("/views/user/reservations.jsp").forward(request, response);
        }
    }
    
    /**
     * Afficher la liste des réservations
     */
    private void listReservations(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        List<Reservation> reservations = reservationService.getUserReservations(user.getId());
        
        request.setAttribute("reservations", reservations);
        request.getRequestDispatcher("/views/user/reservations.jsp").forward(request, response);
    }
    
    /**
     * Afficher les détails d'une réservation
     */
    private void viewReservation(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        Optional<Reservation> reservationOpt = reservationService.getReservationById(id);
        
        if (!reservationOpt.isPresent()) {
            request.setAttribute("error", "Réservation introuvable");
            listReservations(request, response, user);
            return;
        }
        
        Reservation reservation = reservationOpt.get();
        
        // Vérifier que c'est bien la réservation de l'utilisateur
        if (!reservation.getUser().getId().equals(user.getId()) && 
            !user.getRole().name().equals("ADMIN")) {
            request.setAttribute("error", "Accès refusé");
            listReservations(request, response, user);
            return;
        }
        
        request.setAttribute("reservation", reservation);
        request.getRequestDispatcher("/views/user/reservations.jsp").forward(request, response);
    }
    
    /**
     * Afficher le formulaire de nouvelle réservation
     */
    private void newReservationForm(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        String roomIdParam = request.getParameter("roomId");
        
        
            if (roomIdParam != null) {
                Long roomId = Long.parseLong(roomIdParam);
                Room room = roomService.getRoomById(roomId);   // <-- plus d'Optional

                if (room != null) {
                    request.setAttribute("selectedRoom", room);
                }
            }

        
        List<Room> availableRooms = roomService.getAvailableRooms();
        request.setAttribute("rooms", availableRooms);
        request.getRequestDispatcher("/views/user/reservation_form.jsp").forward(request, response);
    }
    
    /**
     * Afficher le formulaire de modification
     */
    private void editReservationForm(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        Optional<Reservation> reservationOpt = reservationService.getReservationById(id);
        
        if (!reservationOpt.isPresent()) {
            request.setAttribute("error", "Réservation introuvable");
            listReservations(request, response, user);
            return;
        }
        
        Reservation reservation = reservationOpt.get();
        
        // Vérifier les permissions
        if (!reservation.getUser().getId().equals(user.getId()) && 
            !user.getRole().name().equals("ADMIN")) {
            request.setAttribute("error", "Accès refusé");
            listReservations(request, response, user);
            return;
        }
        
        // Vérifier que la réservation peut être modifiée
        if (!reservation.canBeModified()) {
            request.setAttribute("error", "Cette réservation ne peut plus être modifiée");
            listReservations(request, response, user);
            return;
        }
        
        request.setAttribute("reservation", reservation);
        request.getRequestDispatcher("/views/user/reservation-form.jsp").forward(request, response);
    }
    
    /**
     * Créer une nouvelle réservation
     */
    private void createReservation(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        try {
            Long roomId = Long.parseLong(request.getParameter("roomId"));
            String startStr = request.getParameter("startDatetime");
            String endStr = request.getParameter("endDatetime");
            String purpose = request.getParameter("purpose");
            
            DateTimeFormatter formatter = DateTimeFormatter.ISO_LOCAL_DATE_TIME;
            LocalDateTime startTime = LocalDateTime.parse(startStr, formatter);
            LocalDateTime endTime = LocalDateTime.parse(endStr, formatter);
            
            Reservation reservation = reservationService.createReservation(
                user, roomId, startTime, endTime, purpose
            );
            
            request.setAttribute("success", "Réservation créée avec succès !");
            response.sendRedirect(request.getContextPath() + "/reservations?action=view&id=" + reservation.getId());
            
        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            newReservationForm(request, response, user);
        }
    }
    
    /**
     * Mettre à jour une réservation
     */
    private void updateReservation(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        try {
            Long reservationId = Long.parseLong(request.getParameter("reservationId"));
            String startStr = request.getParameter("startDatetime");
            String endStr = request.getParameter("endDatetime");
            String purpose = request.getParameter("purpose");
            
            DateTimeFormatter formatter = DateTimeFormatter.ISO_LOCAL_DATE_TIME;
            LocalDateTime startTime = LocalDateTime.parse(startStr, formatter);
            LocalDateTime endTime = LocalDateTime.parse(endStr, formatter);
            
            Reservation reservation = reservationService.updateReservation(
                reservationId, user, startTime, endTime, purpose
            );
            
            request.setAttribute("success", "Réservation modifiée avec succès !");
            response.sendRedirect(request.getContextPath() + "/reservations?action=view&id=" + reservation.getId());
            
        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            editReservationForm(request, response, user);
        }
    }
    
    /**
     * Annuler une réservation
     */
    private void cancelReservation(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            Long reservationId = Long.parseLong(request.getParameter("id"));
            boolean cancelled = reservationService.cancelReservation(reservationId, user);
            
            if (cancelled) {
                out.print("{\"success\":true,\"message\":\"Réservation annulée avec succès\"}");
            } else {
                out.print("{\"success\":false,\"message\":\"Impossible d'annuler la réservation\"}");
            }
            
        } catch (Exception e) {
            out.print("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }
}