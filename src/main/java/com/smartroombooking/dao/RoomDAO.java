package com.smartroombooking.dao;

import com.smartroombooking.entities.Room;
import jakarta.persistence.*;
import java.util.List;

public class RoomDAO {

    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("SmartRoomPU");

    public void save(Room room) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(room);
            tx.commit();
        } catch(Exception e) {
            if(tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }
 // Dans RoomDAO
    public void update(Room room) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.merge(room);
            tx.commit();
        } catch(Exception e) {
            if(tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    public void delete(Room room) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Room r = em.find(Room.class, room.getId());
            if(r != null) {
                em.remove(r);
            }
            tx.commit();
        } catch(Exception e) {
            if(tx.isActive()) tx.rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }

    public List<Room> findAll() {
        EntityManager em = emf.createEntityManager();
        List<Room> rooms = null;
        try {
            TypedQuery<Room> query = em.createQuery("SELECT r FROM Room r", Room.class);
            rooms = query.getResultList();
        } finally {
            em.close();
        }
        return rooms;
    }
    public List<Room> findAvailableRooms() {
        EntityManager em = emf.createEntityManager();
        try {
            String jpql = "SELECT r FROM Room r WHERE r.isAvailable = true";
            TypedQuery<Room> query = em.createQuery(jpql, Room.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
    
    public Room findById(Long id) {
        EntityManager em = emf.createEntityManager();
        Room room = null;
        try {
            room = em.find(Room.class, id);
        } finally {
            em.close();
        }
        return room;
    }
}
