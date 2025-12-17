package com.smartroombooking.dao;

import com.smartroombooking.entities.Notification;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;
import java.util.List;
import java.util.Optional;

/**
 * DAO pour les opérations sur les notifications
 */
public class NotificationDAO {
    
    private static final String PERSISTENCE_UNIT = "SmartRoomBookingPU";
    private static EntityManagerFactory emf = null;
    
    // Obtenir l'EntityManagerFactory (Singleton)
    private EntityManagerFactory getEntityManagerFactory() {
        if (emf == null || !emf.isOpen()) {
            emf = Persistence.createEntityManagerFactory(PERSISTENCE_UNIT);
        }
        return emf;
    }
    
    /**
     * Créer une notification
     */
    public Notification create(Notification notification) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(notification);
            em.getTransaction().commit();
            return notification;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur création notification", e);
        } finally {
            em.close();
        }
    }
    
    /**
     * Trouver une notification par ID
     */
    public Optional<Notification> findById(Long id) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            Notification notification = em.find(Notification.class, id);
            return Optional.ofNullable(notification);
        } finally {
            em.close();
        }
    }
    
    /**
     * Trouver toutes les notifications d'un utilisateur
     */
    public List<Notification> findByUser(Long userId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Notification> query = em.createNamedQuery("Notification.findByUser", Notification.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
    
    /**
     * Trouver les notifications non lues d'un utilisateur
     */
    public List<Notification> findUnreadByUser(Long userId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Notification> query = em.createNamedQuery("Notification.findUnreadByUser", Notification.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
    
    /**
     * Trouver les notifications lues d'un utilisateur
     */
    public List<Notification> findReadByUser(Long userId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            String jpql = "SELECT n FROM Notification n WHERE n.user.id = :userId AND n.isRead = true ORDER BY n.createdAt DESC";
            TypedQuery<Notification> query = em.createQuery(jpql, Notification.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
    
    /**
     * Compter les notifications non lues d'un utilisateur
     */
    public Long countUnreadByUser(Long userId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            TypedQuery<Long> query = em.createNamedQuery("Notification.countUnreadByUser", Long.class);
            query.setParameter("userId", userId);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }
    
    /**
     * Mettre à jour une notification
     */
    public Notification update(Notification notification) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            Notification updated = em.merge(notification);
            em.getTransaction().commit();
            return updated;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur mise à jour notification", e);
        } finally {
            em.close();
        }
    }
    
    /**
     * Marquer toutes les notifications comme lues pour un utilisateur
     */
    public boolean markAllAsReadForUser(Long userId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            String jpql = "UPDATE Notification n SET n.isRead = true WHERE n.user.id = :userId AND n.isRead = false";
            int updated = em.createQuery(jpql)
                           .setParameter("userId", userId)
                           .executeUpdate();
            em.getTransaction().commit();
            return updated > 0;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur mise à jour notifications", e);
        } finally {
            em.close();
        }
    }
    
    /**
     * Supprimer une notification
     */
    public boolean delete(Long id) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            Notification notification = em.find(Notification.class, id);
            if (notification != null) {
                em.remove(notification);
                em.getTransaction().commit();
                return true;
            }
            em.getTransaction().commit();
            return false;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur suppression notification", e);
        } finally {
            em.close();
        }
    }
    
    /**
     * Supprimer toutes les notifications lues d'un utilisateur
     */
    public boolean deleteAllReadForUser(Long userId) {
        EntityManager em = getEntityManagerFactory().createEntityManager();
        try {
            em.getTransaction().begin();
            String jpql = "DELETE FROM Notification n WHERE n.user.id = :userId AND n.isRead = true";
            int deleted = em.createQuery(jpql)
                           .setParameter("userId", userId)
                           .executeUpdate();
            em.getTransaction().commit();
            return deleted > 0;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException("Erreur suppression notifications", e);
        } finally {
            em.close();
        }
    }
}