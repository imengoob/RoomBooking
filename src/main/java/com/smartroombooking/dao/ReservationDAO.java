package com.smartroombooking.dao;

import com.smartroombooking.entities.Reservation;
import com.smartroombooking.entities.User;
import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public class ReservationDAO {
    
    private static final String PERSISTENCE_UNIT = "SmartRoomPU";
    private static EntityManagerFactory emf = null;
    
    private EntityManagerFactory getEntityManagerFactory() {
        if (emf == null || !emf.isOpen()) {
            emf = Persistence.createEntityManagerFactory(PERSISTENCE_UNIT);
        }
        return emf;
    }
    
    /**
     * Créer une nouvelle réservation
     */
    public Reservation save(Reservation reservation) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(reservation);
            em.getTransaction().commit();
            return reservation;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur lors de la création de la réservation", e);
        } finally {
            em.close();
        }
    }
    
    /**
     * Mettre à jour une réservation
     */
    public Reservation update(Reservation reservation) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            Reservation updated = em.merge(reservation);
            em.getTransaction().commit();
            return updated;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur lors de la mise à jour de la réservation", e);
        } finally {
            em.close();
        }
    }
    
    /**
     * Trouver une réservation par ID
     */
    public Optional<Reservation> findById(Long id) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            Reservation reservation = em.find(Reservation.class, id);
            return Optional.ofNullable(reservation);
        } finally {
            em.close();
        }
    }
    
    /**
     * Trouver toutes les réservations d'un utilisateur
     */
    public List<Reservation> findByUserId(Long userId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Reservation> query = em.createNamedQuery("Reservation.findByUser", Reservation.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
    
    /**
     * Trouver les réservations actives d'un utilisateur
     */
    public List<Reservation> findActiveByUserId(Long userId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Reservation> query = em.createNamedQuery("Reservation.findActiveByUser", Reservation.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
    
    /**
     * Vérifier si une salle est disponible pour un créneau
     */
    public boolean isRoomAvailable(Long roomId, LocalDateTime startTime, LocalDateTime endTime) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Long> query = em.createNamedQuery("Reservation.checkOverlap", Long.class);
            query.setParameter("roomId", roomId);
            query.setParameter("startTime", startTime);
            query.setParameter("endTime", endTime);
            
            Long count = query.getSingleResult();
            return count == 0;
        } finally {
            em.close();
        }
    }
    
    /**
     * Vérifier si une salle est disponible (en excluant une réservation spécifique pour modification)
     */
    public boolean isRoomAvailableExcluding(Long roomId, LocalDateTime startTime, LocalDateTime endTime, Long excludeReservationId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            String jpql = "SELECT COUNT(r) FROM Reservation r WHERE r.room.id = :roomId " +
                         "AND r.id != :excludeId " +
                         "AND r.status IN ('CONFIRMED', 'PENDING') " +
                         "AND r.active = true " +
                         "AND ((r.startDatetime < :endTime AND r.endDatetime > :startTime))";
            
            TypedQuery<Long> query = em.createQuery(jpql, Long.class);
            query.setParameter("roomId", roomId);
            query.setParameter("excludeId", excludeReservationId);
            query.setParameter("startTime", startTime);
            query.setParameter("endTime", endTime);
            
            Long count = query.getSingleResult();
            return count == 0;
        } finally {
            em.close();
        }
    }
    
    /**
     * Vérifier si un utilisateur a déjà une réservation pour ce créneau
     */
    public boolean hasUserReservationInSlot(Long userId, LocalDateTime startTime, LocalDateTime endTime) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Long> query = em.createNamedQuery("Reservation.checkUserOverlap", Long.class);
            query.setParameter("userId", userId);
            query.setParameter("startTime", startTime);
            query.setParameter("endTime", endTime);
            
            Long count = query.getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }
    
    /**
     * Vérifier si un utilisateur a déjà une réservation (en excluant une réservation pour modification)
     */
    public boolean hasUserReservationInSlotExcluding(Long userId, LocalDateTime startTime, LocalDateTime endTime, Long excludeReservationId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            String jpql = "SELECT COUNT(r) FROM Reservation r WHERE r.user.id = :userId " +
                         "AND r.id != :excludeId " +
                         "AND r.status IN ('CONFIRMED', 'PENDING') " +
                         "AND r.active = true " +
                         "AND ((r.startDatetime < :endTime AND r.endDatetime > :startTime))";
            
            TypedQuery<Long> query = em.createQuery(jpql, Long.class);
            query.setParameter("userId", userId);
            query.setParameter("excludeId", excludeReservationId);
            query.setParameter("startTime", startTime);
            query.setParameter("endTime", endTime);
            
            Long count = query.getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }
    
    /**
     * Trouver toutes les réservations d'une salle
     */
    public List<Reservation> findByRoomId(Long roomId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            String jpql = "SELECT r FROM Reservation r WHERE r.room.id = :roomId ORDER BY r.startDatetime DESC";
            TypedQuery<Reservation> query = em.createQuery(jpql, Reservation.class);
            query.setParameter("roomId", roomId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
    
    /**
     * Trouver toutes les réservations
     */
    public List<Reservation> findAll() {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            String jpql = "SELECT r FROM Reservation r ORDER BY r.startDatetime DESC";
            TypedQuery<Reservation> query = em.createQuery(jpql, Reservation.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
    
    /**
     * Annuler une réservation
     */
    public boolean cancelReservation(Long reservationId, User cancelledBy) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            
            Reservation reservation = em.find(Reservation.class, reservationId);
            if (reservation != null) {
                reservation.setStatus(Reservation.Status.CANCELLED);
                reservation.setCancelledAt(LocalDateTime.now());
                reservation.setCancelledBy(cancelledBy);
                reservation.setActive(false);
                
                em.merge(reservation);
                em.getTransaction().commit();
                return true;
            }
            
            em.getTransaction().commit();
            return false;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur lors de l'annulation de la réservation", e);
        } finally {
            em.close();
        }
    }
    
    /**
     * Supprimer physiquement une réservation (ADMIN uniquement)
     */
    public boolean delete(Long id) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            
            Reservation reservation = em.find(Reservation.class, id);
            if (reservation != null) {
                em.remove(reservation);
                em.getTransaction().commit();
                return true;
            }
            
            em.getTransaction().commit();
            return false;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur lors de la suppression de la réservation", e);
        } finally {
            em.close();
        }
    }
}