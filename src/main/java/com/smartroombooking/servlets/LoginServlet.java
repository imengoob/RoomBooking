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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = userService.login(username, password);


        if(user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            // Redirection selon le rôle
            if (user.getRole() == User.UserRole.ADMIN) {
                response.sendRedirect("views/admin/admin_dashboard.jsp");
            } else { // USER
                response.sendRedirect("views/user/dashboard.jsp");
            }

        } else {
            request.setAttribute("error", "Nom d'utilisateur ou mot de passe incorrect !");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
