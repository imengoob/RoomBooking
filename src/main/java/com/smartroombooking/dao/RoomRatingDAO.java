package com.smartroombooking.dao;

import com.smartroombooking.entities.RoomRating;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.util.List;

public class RoomRatingDAO {

    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("SmartRoomPU");

    public void save(RoomRating rating) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            rating.setCreatedAt(new Timestamp(System.currentTimeMillis()));
            em.persist(rating);
            tx.commit();
        } catch(Exception e) {
            if(tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    public void update(RoomRating rating) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.merge(rating);
            tx.commit();
        } catch(Exception e) {
            if(tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    public RoomRating findByUserAndRoom(Long userId, Long roomId) {
        EntityManager em = emf.createEntityManager();
        RoomRating rating = null;
        try {
            TypedQuery<RoomRating> query = em.createQuery(
                "SELECT r FROM RoomRating r WHERE r.user.id = :userId AND r.room.id = :roomId",
                RoomRating.class);
            query.setParameter("userId", userId);
            query.setParameter("roomId", roomId);
            List<RoomRating> results = query.getResultList();
            if(!results.isEmpty()) {
                rating = results.get(0);
            }
        } finally {
            em.close();
        }
        return rating;
    }

    public List<RoomRating> getRoomRatings(Long roomId) {
        EntityManager em = emf.createEntityManager();
        List<RoomRating> ratings = null;
        try {
            TypedQuery<RoomRating> query = em.createQuery(
                "SELECT r FROM RoomRating r WHERE r.room.id = :roomId ORDER BY r.createdAt DESC",
                RoomRating.class);
            query.setParameter("roomId", roomId);
            ratings = query.getResultList();
        } finally {
            em.close();
        }
        return ratings;
    }
}
