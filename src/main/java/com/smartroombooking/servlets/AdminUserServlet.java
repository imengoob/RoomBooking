package com.smartroombooking.servlets;

import com.smartroombooking.entities.User;
import com.smartroombooking.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {

    private UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch(action) {
            case "add":
                request.getRequestDispatcher("/views/admin/users.jsp").forward(request, response);
                break;
            case "edit":
                Long editId = Long.parseLong(request.getParameter("id"));
                User editUser = userService.findById(editId);
                request.setAttribute("user", editUser);
                request.getRequestDispatcher("/views/admin/users.jsp").forward(request, response);
                break;
            case "delete":
                Long deleteId = Long.parseLong(request.getParameter("id"));
                userService.deleteUser(deleteId);
                response.sendRedirect(request.getContextPath() + "/admin/users");
                break;
            default: // list
                List<User> users = userService.getAllUsers();
                request.setAttribute("users", users);
                request.getRequestDispatcher("/views/admin/users.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String email = request.getParameter("email");
            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String role = request.getParameter("role");

            userService.createUser(username, password, email, fullName, phone, role);
            response.sendRedirect(request.getContextPath() + "/admin/users");

        } else if ("edit".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String role = request.getParameter("role");

            userService.updateUser(id, username, email, fullName, phone, role);
            response.sendRedirect(request.getContextPath() + "/admin/users");
        }
    }
}
