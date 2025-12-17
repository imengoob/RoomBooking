package com.smartroombooking.service;

import com.smartroombooking.dao.ReservationDAO;
import com.smartroombooking.dao.RoomDAO;
import com.smartroombooking.entities.Reservation;
import com.smartroombooking.entities.Room;
import com.smartroombooking.entities.User;
import com.smartroombooking.entities.Notification;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Optional;

public class ReservationService {
    
    private ReservationDAO reservationDAO = new ReservationDAO();
    private RoomDAO roomDAO = new RoomDAO();
    private NotificationService notificationService = new NotificationService();
    
    /**
     * Créer une nouvelle réservation avec validation complète
     * CORRECTION: Statut PENDING au lieu de CONFIRMED, notification appropriée
     */
    public Reservation createReservation(User user, Long roomId, LocalDateTime startTime, 
                                        LocalDateTime endTime, String purpose) throws Exception {
        
        // Validation 1: Vérifier que la date de fin est après la date de début
        if (!endTime.isAfter(startTime)) {
            throw new Exception("La date de fin doit être après la date de début !");
        }
        
        // Validation 2: Vérifier qu'on ne réserve pas dans le passé
        if (startTime.isBefore(LocalDateTime.now())) {
            throw new Exception("Vous ne pouvez pas réserver dans le passé !");
        }
        
        // Validation 3: Vérifier que la salle existe
        Room room = roomDAO.findById(roomId);
        if (room == null) {
            throw new Exception("La salle n'existe pas !");
        }
        
        // Validation 4: Vérifier que la salle est disponible
        if (!room.getIsAvailable()) {
            throw new Exception("Cette salle n'est pas disponible !");
        }
        
        // Règle métier 1: Une salle ne peut pas être réservée deux fois au même créneau
        if (!reservationDAO.isRoomAvailable(roomId, startTime, endTime)) {
            throw new Exception("Cette salle est déjà réservée pour ce créneau horaire !");
        }
        
        // Règle métier 2: Un utilisateur ne peut réserver qu'une salle à la fois
        if (reservationDAO.hasUserReservationInSlot(user.getId(), startTime, endTime)) {
            throw new Exception("Vous avez déjà une réservation active pour ce créneau horaire !");
        }
        
        // CORRECTION: Créer la réservation avec le statut PENDING (en attente)
        Reservation reservation = new Reservation();
        reservation.setUser(user);
        reservation.setRoom(room);
        reservation.setStartDatetime(startTime);
        reservation.setEndDatetime(endTime);
        reservation.setPurpose(purpose);
        reservation.setStatus(Reservation.Status.PENDING); // ← CORRECTION ICI
        reservation.setActive(true); // ← Pas active tant que non confirmée
        
        Reservation saved = reservationDAO.save(reservation);
        
        // CORRECTION: Notification appropriée - réservation créée et en attente
        DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm");
        
        String notificationMessage = String.format(
            "Votre réservation pour la salle %s le %s à %s a été créée avec succès. " +
            "Elle est en attente de confirmation par un administrateur.",
            room.getName(),
            startTime.format(dateFormatter),
            startTime.format(timeFormatter)
        );
        
        notificationService.createNotification(
            user.getId(),
            Notification.Type.INFO, // ← Type INFO car c'est juste une information
            notificationMessage,
            saved.getId()
        );
        
        return saved;
    }
    
    /**
     * CORRECTION: Confirmer une réservation (uniquement par admin)
     * Envoie une notification de confirmation à l'utilisateur
     */
    public Reservation confirmReservation(Long reservationId, User admin) throws Exception {
        Optional<Reservation> resOpt = reservationDAO.findById(reservationId);
        if (!resOpt.isPresent()) {
            throw new Exception("Réservation introuvable !");
        }
        
        Reservation reservation = resOpt.get();

        // Vérifier que c'est bien un admin
        if (!admin.getRole().name().equals("ADMIN")) {
            throw new Exception("Seuls les administrateurs peuvent confirmer une réservation !");
        }

        // Vérifier que la réservation est en statut PENDING
        if (reservation.getStatus() != Reservation.Status.PENDING) {
            throw new Exception("Cette réservation ne peut plus être confirmée (statut: " + 
                              reservation.getStatus().getDisplayName() + ") !");
        }

        // Vérifier que la réservation n'est pas passée
        if (reservation.isPast()) {
            throw new Exception("Impossible de confirmer une réservation passée !");
        }

        // CORRECTION: Confirmer la réservation
        reservation.setStatus(Reservation.Status.CONFIRMED);
        reservation.setActive(true); // ← Maintenant elle devient active
        
        Reservation updated = reservationDAO.update(reservation);

        // CORRECTION: Notification de confirmation à l'utilisateur (pas à l'admin)
        DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm");
        
        String confirmationMessage = String.format(
            "Réservation confirmée pour la salle %s du %s à %s",
            reservation.getRoom().getName(),
            reservation.getStartDatetime().format(dateFormatter),
            reservation.getStartDatetime().format(timeFormatter)
        );
        
        // Envoyer la notification à l'utilisateur qui a fait la réservation
        notificationService.createNotification(
            reservation.getUser().getId(), // ← L'utilisateur, pas l'admin
            Notification.Type.SUCCESS,
            confirmationMessage,
            updated.getId()
        );

        return updated;
    }
    
    /**
     * Modifier une réservation existante
     */
    public Reservation updateReservation(Long reservationId, User user, LocalDateTime startTime, 
                                        LocalDateTime endTime, String purpose) throws Exception {
        
        Optional<Reservation> resOpt = reservationDAO.findById(reservationId);
        if (!resOpt.isPresent()) {
            throw new Exception("Réservation introuvable !");
        }
        
        Reservation reservation = resOpt.get();
        
        // Règle métier 3: Les réservations passées ne peuvent pas être modifiées
        if (reservation.isPast()) {
            throw new Exception("Vous ne pouvez pas modifier une réservation passée !");
        }
        
        // Vérifier que c'est bien l'utilisateur qui a créé la réservation
        if (!reservation.getUser().getId().equals(user.getId()) && !user.getRole().name().equals("ADMIN")) {
            throw new Exception("Vous n'êtes pas autorisé à modifier cette réservation !");
        }
        
        // Vérifier que la réservation peut être modifiée
        if (!reservation.canBeModified()) {
            throw new Exception("Cette réservation ne peut plus être modifiée !");
        }
        
        // Validations de base
        if (!endTime.isAfter(startTime)) {
            throw new Exception("La date de fin doit être après la date de début !");
        }
        
        if (startTime.isBefore(LocalDateTime.now())) {
            throw new Exception("Vous ne pouvez pas réserver dans le passé !");
        }
        
        // Vérifier la disponibilité (en excluant la réservation actuelle)
        if (!reservationDAO.isRoomAvailableExcluding(reservation.getRoom().getId(), 
                                                      startTime, endTime, reservationId)) {
            throw new Exception("Cette salle est déjà réservée pour ce nouveau créneau horaire !");
        }
        
        if (reservationDAO.hasUserReservationInSlotExcluding(user.getId(), 
                                                             startTime, endTime, reservationId)) {
            throw new Exception("Vous avez déjà une autre réservation pour ce créneau horaire !");
        }
        
        // Mettre à jour la réservation
        reservation.setStartDatetime(startTime);
        reservation.setEndDatetime(endTime);
        reservation.setPurpose(purpose);
        
        Reservation updated = reservationDAO.update(reservation);
        
        // Notification
        notificationService.createNotification(
            user.getId(),
            Notification.Type.INFO,
            "Votre réservation pour la salle " + reservation.getRoom().getName() + " a été modifiée",
            updated.getId()
        );
        
        return updated;
    }
    
    /**
     * CORRECTION: Annuler une réservation avec notifications appropriées
     */
    public boolean cancelReservation(Long reservationId, User user) throws Exception {
        Optional<Reservation> resOpt = reservationDAO.findById(reservationId);
        if (!resOpt.isPresent()) {
            throw new Exception("Réservation introuvable !");
        }
        
        Reservation reservation = resOpt.get();
        
        // Vérifier les permissions
        boolean isOwner = reservation.getUser().getId().equals(user.getId());
        boolean isAdmin = user.getRole().name().equals("ADMIN");
        
        if (!isOwner && !isAdmin) {
            throw new Exception("Vous n'êtes pas autorisé à annuler cette réservation !");
        }
        
        // Vérifier que la réservation peut être annulée
        if (!reservation.canBeCancelled()) {
            throw new Exception("Cette réservation ne peut plus être annulée !");
        }
        
        // Annuler la réservation
        boolean cancelled = reservationDAO.cancelReservation(reservationId, user);
        
        if (cancelled) {
            DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
            DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm");
            
            // CORRECTION: Notifications différentes selon qui annule
            if (isAdmin && !isOwner) {
                // Un admin annule la réservation d'un autre utilisateur
                String adminMessage = String.format(
                    "Votre réservation pour la salle %s du %s à %s a été annulée par un administrateur",
                    reservation.getRoom().getName(),
                    reservation.getStartDatetime().format(dateFormatter),
                    reservation.getStartDatetime().format(timeFormatter)
                );
                
                notificationService.createNotification(
                    reservation.getUser().getId(), // ← Notifier le propriétaire
                    Notification.Type.WARNING,
                    adminMessage,
                    reservationId
                );
            } else {
                // L'utilisateur annule sa propre réservation
                String userMessage = String.format(
                    "Votre réservation pour la salle %s du %s à %s a été annulée",
                    reservation.getRoom().getName(),
                    reservation.getStartDatetime().format(dateFormatter),
                    reservation.getStartDatetime().format(timeFormatter)
                );
                
                notificationService.createNotification(
                    user.getId(),
                    Notification.Type.INFO,
                    userMessage,
                    reservationId
                );
            }
        }
        
        return cancelled;
    }
    
    /**
     * Récupérer toutes les réservations d'un utilisateur
     */
    public List<Reservation> getUserReservations(Long userId) {
        return reservationDAO.findByUserId(userId);
    }
    
    /**
     * Récupérer les réservations actives d'un utilisateur
     */
    public List<Reservation> getActiveUserReservations(Long userId) {
        return reservationDAO.findActiveByUserId(userId);
    }
    
    /**
     * Compter les réservations actives d'un utilisateur
     */
    public int getActiveReservationsCount(Long userId) {
        List<Reservation> reservations = reservationDAO.findActiveByUserId(userId);
        return (int) reservations.stream()
                .filter(r -> r.isActive() && r.getStatus() == Reservation.Status.CONFIRMED)
                .count();
    }
    
    /**
     * Vérifier la disponibilité d'une salle
     */
    public boolean isRoomAvailable(Long roomId, LocalDateTime startTime, LocalDateTime endTime) {
        return reservationDAO.isRoomAvailable(roomId, startTime, endTime);
    }
    
    /**
     * Récupérer une réservation par ID
     */
    public Optional<Reservation> getReservationById(Long id) {
        return reservationDAO.findById(id);
    }
    
    /**
     * Récupérer toutes les réservations (ADMIN)
     */
    public List<Reservation> getAllReservations() {
        return reservationDAO.findAll();
    }
    
    /**
     * Récupérer les réservations d'une salle
     */
    public List<Reservation> getRoomReservations(Long roomId) {
        return reservationDAO.findByRoomId(roomId);
    }
}