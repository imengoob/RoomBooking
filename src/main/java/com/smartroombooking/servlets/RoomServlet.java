package com.smartroombooking.servlets;

import com.smartroombooking.service.RoomService;
import com.smartroombooking.entities.Room;
import com.smartroombooking.entities.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;
import com.smartroombooking.service.FavoriteService; 
@WebServlet("/rooms")
public class RoomServlet extends HttpServlet {

    private RoomService roomService = new RoomService();
    private FavoriteService favoriteService = new FavoriteService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");

        List<Room> rooms = roomService.getAllRooms();

        String searchQuery = request.getParameter("search");
        String capacityParam = request.getParameter("capacity");
        String buildingParam = request.getParameter("building");
        String floorParam = request.getParameter("floor");

        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            final String query = searchQuery.toLowerCase();
            rooms = rooms.stream()
                    .filter(r -> r.getName().toLowerCase().contains(query) ||
                                 (r.getDescription() != null && r.getDescription().toLowerCase().contains(query)))
                    .collect(Collectors.toList());
        }

        if (capacityParam != null && !capacityParam.isEmpty()) {
            int minCapacity = Integer.parseInt(capacityParam);
            rooms = rooms.stream()
                    .filter(r -> r.getCapacity() >= minCapacity)
                    .collect(Collectors.toList());
        }

        if (buildingParam != null && !buildingParam.isEmpty()) {
            rooms = rooms.stream()
                    .filter(r -> r.getBuilding() != null && r.getBuilding().equals(buildingParam))
                    .collect(Collectors.toList());
        }

        if (floorParam != null && !floorParam.isEmpty()) {
            int floor = Integer.parseInt(floorParam);
            rooms = rooms.stream()
                    .filter(r -> r.getFloor() != null && r.getFloor() == floor)
                    .collect(Collectors.toList());
        }

        // Salles disponibles uniquement
        rooms = rooms.stream()
                .filter(r -> r.getIsAvailable() != null && r.getIsAvailable())
                .collect(Collectors.toList());
        // ⭐ AJOUTER CE CODE : Marquer les favoris pour chaque salle
        for (Room room : rooms) {
            boolean isFav = favoriteService.isFavorite(currentUser.getId(), room.getId());
            room.setFavorite(isFav);
        }
        request.setAttribute("rooms", rooms);
        request.setAttribute("currentUser", currentUser);

        request.getRequestDispatcher("/views/user/rooms.jsp").forward(request, response);
    }
}
