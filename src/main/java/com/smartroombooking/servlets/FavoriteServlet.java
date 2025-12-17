package com.smartroombooking.servlets;

import com.smartroombooking.entities.Room;
import com.smartroombooking.entities.User;
import com.smartroombooking.service.FavoriteService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/favorites")
public class FavoriteServlet extends HttpServlet {

    private FavoriteService favoriteService = new FavoriteService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        List<Room> favorites = favoriteService.getUserFavorites(user.getId());
        request.setAttribute("favorites", favorites);
        request.getRequestDispatcher("/views/user/favorites.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        String action = request.getParameter("action");
        Long roomId = Long.parseLong(request.getParameter("roomId"));

        if ("add".equals(action)) {
            favoriteService.addFavorite(user.getId(), roomId);
        } else if ("remove".equals(action)) {
            favoriteService.removeFavorite(user.getId(), roomId);
        }

        response.setStatus(HttpServletResponse.SC_OK);
    }
}
