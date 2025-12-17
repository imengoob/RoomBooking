package com.smartroombooking.service;

import java.util.List;
import com.smartroombooking.dao.UserDAO;
import com.smartroombooking.entities.User;

public class UserService {
    private UserDAO userDAO = new UserDAO();
    
    // MÉTHODE MODIFIÉE : retourne maintenant User au lieu de boolean
    public User registerUser(String username, String password, String email, String fullName, String phone) {
        // Vérifier si l'utilisateur existe déjà
        if(userDAO.findByUsername(username) != null) {
            return null; // Utilisateur déjà existant
        }
        
        // Créer le nouvel utilisateur
        User user = new User();
        user.setUsername(username);
        user.setPassword(password); // hashé automatiquement dans setPassword()
        user.setEmail(email);
        user.setFullName(fullName);
        user.setPhone(phone);
        user.setRole(User.UserRole.USER); // Rôle par défaut
        
        // Sauvegarder l'utilisateur
        userDAO.save(user);
        
        // Retourner l'utilisateur créé avec son ID généré
        return user;
    }
    
    public List<User> getAllUsers() {
        return userDAO.findAll();
    }
    
    public User findById(Long id) {
        return userDAO.findById(id);
    }
    
    public void createUser(String username, String password, String email, String fullName, String phone, String role) {
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setEmail(email);
        user.setFullName(fullName);
        user.setPhone(phone);
        user.setRole("ADMIN".equals(role) ? User.UserRole.ADMIN : User.UserRole.USER);
        userDAO.save(user);
    }
    
    public void updateUser(Long id, String username, String email, String fullName, String phone, String role) {
        User user = userDAO.findById(id);
        if(user != null) {
            user.setUsername(username);
            user.setEmail(email);
            user.setFullName(fullName);
            user.setPhone(phone);
            user.setRole("ADMIN".equals(role) ? User.UserRole.ADMIN : User.UserRole.USER);
            userDAO.update(user);
        }
    }
    
    public void deleteUser(Long id) {
        User user = userDAO.findById(id);
        if(user != null) {
            userDAO.delete(user);
        }
    }
    
    public User login(String username, String password) {
        User user = userDAO.findByUsername(username);
        if(user != null && user.getIsActive() && user.checkPassword(password)) {
            return user;
        }
        return null;
    }
}