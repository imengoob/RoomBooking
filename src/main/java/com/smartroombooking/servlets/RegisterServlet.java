package com.smartroombooking.servlets;

import com.smartroombooking.service.UserService;
import com.smartroombooking.entities.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        // Appel de la méthode modifiée qui retourne l'objet User
        User registeredUser = userService.registerUser(username, password, email, fullName, phone);

        if(registeredUser != null) {
            // Créer une session pour l'utilisateur nouvellement inscrit
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", registeredUser);
            
            // Redirection selon le rôle (même logique que LoginServlet)
            if (registeredUser.getRole() == User.UserRole.ADMIN) {
                response.sendRedirect("views/admin/admin_dashboard.jsp");
            } else { // USER
                response.sendRedirect("views/user/dashboard.jsp");
            }
        } else {
            request.setAttribute("error", "Nom d'utilisateur déjà existant !");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}