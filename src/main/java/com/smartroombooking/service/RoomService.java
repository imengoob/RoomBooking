package com.smartroombooking.service;


import com.smartroombooking.dao.RoomDAO;
import com.smartroombooking.entities.Room;

import java.util.List;

public class RoomService {

    private RoomDAO roomDAO = new RoomDAO();

    public List<Room> getAllRooms() {
        return roomDAO.findAll();
    }
    public List<Room> getAvailableRooms() {
        return roomDAO.findAvailableRooms(); // à implémenter dans RoomDAO
    }
    public void saveRoom(Room room) {
        roomDAO.save(room);
    }

    public void updateRoom(Room room) {
        roomDAO.update(room);
    }

    public void deleteRoom(Room room) {
        roomDAO.delete(room);
    }
    

    public Room getRoomById(Long id) {
        return roomDAO.findById(id);
    }
}
