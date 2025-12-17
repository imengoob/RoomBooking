package com.smartroombooking.service;

import com.smartroombooking.dao.EntityManagerProvider;

import com.smartroombooking.entities.FavoriteRoom;
import com.smartroombooking.entities.Room;
import com.smartroombooking.entities.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import java.util.List;

public class FavoriteService {

    // Ajouter un favori
    public void addFavorite(Long userId, Long roomId) {
        EntityManager em = EntityManagerProvider.getEntityManager();
        try {
            em.getTransaction().begin();

            TypedQuery<FavoriteRoom> query = em.createQuery(
                    "SELECT f FROM FavoriteRoom f WHERE f.user.id = :userId AND f.room.id = :roomId",
                    FavoriteRoom.class
            );
            query.setParameter("userId", userId);
            query.setParameter("roomId", roomId);
            List<FavoriteRoom> results = query.getResultList();

            if (results.isEmpty()) {
                FavoriteRoom f = new FavoriteRoom();
                f.setUser(em.find(User.class, userId));
                f.setRoom(em.find(Room.class, roomId));
                em.persist(f);
            }

            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    // Supprimer un favori
    public void removeFavorite(Long userId, Long roomId) {
        EntityManager em = EntityManagerProvider.getEntityManager();
        try {
            em.getTransaction().begin();

            TypedQuery<FavoriteRoom> query = em.createQuery(
                    "SELECT f FROM FavoriteRoom f WHERE f.user.id = :userId AND f.room.id = :roomId",
                    FavoriteRoom.class
            );
            query.setParameter("userId", userId);
            query.setParameter("roomId", roomId);
            List<FavoriteRoom> results = query.getResultList();

            if (!results.isEmpty()) {
                em.remove(results.get(0));
            }

            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }
    // ⭐ AJOUTER CETTE MÉTHODE
    public boolean isFavorite(Long userId, Long roomId) {
        EntityManager em = EntityManagerProvider.getEntityManager();
        try {
            TypedQuery<Long> query = em.createQuery(
                "SELECT COUNT(f) FROM FavoriteRoom f WHERE f.user.id = :userId AND f.room.id = :roomId",
                Long.class
            );
            query.setParameter("userId", userId);
            query.setParameter("roomId", roomId);
            return query.getSingleResult() > 0;
        } finally {
            em.close();
        }
    }
    // Récupérer tous les favoris d’un utilisateur
    public List<Room> getUserFavorites(Long userId) {
        EntityManager em = EntityManagerProvider.getEntityManager();
        List<Room> rooms;
        try {
            TypedQuery<Room> query = em.createQuery(
                    "SELECT f.room FROM FavoriteRoom f WHERE f.user.id = :userId", Room.class
            );
            query.setParameter("userId", userId);
            rooms = query.getResultList();
        } finally {
            em.close();
        }
        return rooms;
    }

    // Compter le nombre de favoris
    public int getFavoriteCount(Long userId) {
        return getUserFavorites(userId).size();
    }
}
