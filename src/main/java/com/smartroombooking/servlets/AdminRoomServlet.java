package com.smartroombooking.servlets;

import com.smartroombooking.entities.Room;
import com.smartroombooking.service.RoomService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/roomsadmin")
public class AdminRoomServlet extends HttpServlet {

    private RoomService roomService = new RoomService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Room> rooms = roomService.getAllRooms();
        request.setAttribute("rooms", rooms);
        request.getRequestDispatcher("/views/admin/roomsadmin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            Room room = new Room();
            room.setName(request.getParameter("name"));
            room.setDescription(request.getParameter("description"));
            room.setCapacity(Integer.parseInt(request.getParameter("capacity")));
            room.setFloor(request.getParameter("floor") != null && !request.getParameter("floor").isEmpty() ?
                          Integer.parseInt(request.getParameter("floor")) : null);
            room.setBuilding(request.getParameter("building"));
            room.setEquipment(request.getParameter("equipment"));
            room.setImageUrl(request.getParameter("imageUrl"));
            roomService.saveRoom(room);
        } else if ("edit".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            Room room = roomService.getRoomById(id);
            if (room != null) {
                room.setName(request.getParameter("name"));
                room.setDescription(request.getParameter("description"));
                room.setCapacity(Integer.parseInt(request.getParameter("capacity")));
                room.setFloor(request.getParameter("floor") != null && !request.getParameter("floor").isEmpty() ?
                              Integer.parseInt(request.getParameter("floor")) : null);
                room.setBuilding(request.getParameter("building"));
                room.setEquipment(request.getParameter("equipment"));
                room.setImageUrl(request.getParameter("imageUrl"));
                roomService.updateRoom(room);
            }
        } else if ("delete".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            Room room = roomService.getRoomById(id);
            if (room != null) {
                roomService.deleteRoom(room);
            }
        }

        response.sendRedirect(request.getContextPath() +"/roomsadmin");
    }
}
