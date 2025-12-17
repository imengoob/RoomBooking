package com.smartroombooking.utils;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordGenerator {
    public static void main(String[] args) {
        String plainPassword = "password123"; // mot de passe que tu veux tester
        String hashed = BCrypt.hashpw(plainPassword, BCrypt.gensalt(10));
        System.out.println("Mot de passe haché : " + hashed);
    }
}

