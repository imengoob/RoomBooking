package com.smartroombooking.service;

import com.smartroombooking.entities.Notification;
import com.smartroombooking.entities.Notification.Type;
import com.smartroombooking.entities.Reservation;
import com.smartroombooking.entities.User;
import com.smartroombooking.utils.JPAUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import java.time.format.DateTimeFormatter;
import java.util.List;

public class NotificationService {

    // Méthodes de récupération
    public List<Notification> getNotificationsByUser(Long userId) {
        return getByUser(userId);
    }

    public List<Notification> getUnreadNotificationsByUser(Long userId) {
        return getUnread(userId);
    }

    public List<Notification> getReadNotificationsByUser(Long userId) {
        return getRead(userId);
    }

    public Long countUnreadByUser(Long userId) {
        return countUnread(userId);
    }

    // --- Implémentation existante ---
    public List<Notification> getByUser(Long userId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery(
                "SELECT n FROM Notification n WHERE n.user.id = :uid ORDER BY n.createdAt DESC",
                Notification.class
            ).setParameter("uid", userId).getResultList();
        } finally { em.close(); }
    }

    public List<Notification> getUnread(Long userId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery(
                "SELECT n FROM Notification n WHERE n.user.id = :uid AND n.isRead = false ORDER BY n.createdAt DESC",
                Notification.class
            ).setParameter("uid", userId).getResultList();
        } finally { em.close(); }
    }

    public List<Notification> getRead(Long userId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery(
                "SELECT n FROM Notification n WHERE n.user.id = :uid AND n.isRead = true ORDER BY n.createdAt DESC",
                Notification.class
            ).setParameter("uid", userId).getResultList();
        } finally { em.close(); }
    }

    public Long countUnread(Long userId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery(
                "SELECT COUNT(n) FROM Notification n WHERE n.user.id = :uid AND n.isRead = false",
                Long.class
            ).setParameter("uid", userId).getSingleResult();
        } finally { em.close(); }
    }

    // --- Actions ---
    public boolean markAsRead(Long id, Long userId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Notification n = em.find(Notification.class, id);
            if (n != null && n.getUser().getId().equals(userId)) {
                n.setRead(true);
            }
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            e.printStackTrace();
            return false;
        } finally { em.close(); }
    }

    public boolean deleteNotification(Long id, Long userId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Notification n = em.find(Notification.class, id);
            if (n != null && n.getUser().getId().equals(userId)) {
                em.remove(n);
            }
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            e.printStackTrace();
            return false;
        } finally { em.close(); }
    }

    public boolean markAllAsReadForUser(Long userId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.createQuery("UPDATE Notification n SET n.isRead = true WHERE n.user.id = :uid")
                .setParameter("uid", userId)
                .executeUpdate();
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            e.printStackTrace();
            return false;
        } finally { em.close(); }
    }

    public boolean deleteAllReadForUser(Long userId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.createQuery("DELETE FROM Notification n WHERE n.user.id = :uid AND n.isRead = true")
                .setParameter("uid", userId)
                .executeUpdate();
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            e.printStackTrace();
            return false;
        } finally { em.close(); }
    }

    // --- Création ---
    public void create(User user, String message, Type type) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Notification notif = new Notification();
            notif.setUser(user);
            notif.setMessage(message);
            notif.setType(type);
            notif.setRead(false);
            em.persist(notif);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally { em.close(); }
    }
    public void createNotification(Long userId, Type type, String message, Long reservationId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            User user = em.find(User.class, userId);
            Reservation reservation = reservationId != null
                    ? em.find(Reservation.class, reservationId)
                    : null;

            Notification notif = new Notification();
            notif.setUser(user);
            notif.setReservation(reservation);
            notif.setMessage(message);
            notif.setType(type);
            notif.setRead(false);

            em.persist(notif);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    public void create(User user, Reservation reservation, String message, Type type) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Notification notif = new Notification();
            notif.setUser(user);
            notif.setReservation(reservation); // <- nécessite champ Reservation
            notif.setMessage(message);
            notif.setType(type);
            notif.setRead(false);
            em.persist(notif);
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally { em.close(); }
    }
}
