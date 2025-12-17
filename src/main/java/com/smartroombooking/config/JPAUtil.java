package com.smartroombooking.config;

import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JPAUtil {

    private static final EntityManagerFactory emf;

    static {
        try {
            emf = Persistence.createEntityManagerFactory("SmartRoomPU"); // 👉 doit être identique au persistence.xml
        } catch (Exception e) {
            System.err.println("Erreur de création EntityManagerFactory : " + e.getMessage());
            throw new ExceptionInInitializerError(e);
        }
    }

    public static EntityManagerFactory getEntityManagerFactory() {
        return emf;
    }
}
