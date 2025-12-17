package com.smartroombooking.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class EntityManagerProvider {

    private static final EntityManagerFactory emf = 
            Persistence.createEntityManagerFactory("SmartRoomPU");

    // Empêche l'instanciation
    private EntityManagerProvider() {}

    public static EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    // Pour fermer l'EMF lors de l'arrêt de l'application
    public static void close() {
        if (emf.isOpen()) {
            emf.close();
        }
    }
}
