package com.smartroombooking.entities;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "reservations")
@NamedQueries({
    @NamedQuery(
        name = "Reservation.findByUser",
        query = "SELECT r FROM Reservation r WHERE r.user.id = :userId ORDER BY r.startDatetime DESC"
    ),
    @NamedQuery(
        name = "Reservation.findActiveByUser",
        query = "SELECT r FROM Reservation r WHERE r.user.id = :userId AND r.active = true AND r.status = 'CONFIRMED' ORDER BY r.startDatetime DESC"
    ),
    @NamedQuery(
        name = "Reservation.checkOverlap",
        query = "SELECT COUNT(r) FROM Reservation r WHERE r.room.id = :roomId " +
                "AND r.status IN ('CONFIRMED', 'PENDING') " +
                "AND r.active = true " +
                "AND ((r.startDatetime < :endTime AND r.endDatetime > :startTime))"
    ),
    @NamedQuery(
        name = "Reservation.checkUserOverlap",
        query = "SELECT COUNT(r) FROM Reservation r WHERE r.user.id = :userId " +
                "AND r.status IN ('CONFIRMED', 'PENDING') " +
                "AND r.active = true " +
                "AND ((r.startDatetime < :endTime AND r.endDatetime > :startTime))"
    )
})
public class Reservation {

    public enum Status {
        PENDING("En attente"),
        CONFIRMED("Confirmée"),
        CANCELLED("Annulée"),
        COMPLETED("Terminée");

        private final String displayName;

        Status(String displayName) {
            this.displayName = displayName;
        }

        public String getDisplayName() {
            return displayName;
        }
    }

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "room_id", nullable = false)
    private Room room;

    @Column(name = "start_datetime", nullable = false)
    private LocalDateTime startDatetime;

    @Column(name = "end_datetime", nullable = false)
    private LocalDateTime endDatetime;

    @Column(name = "purpose")
    private String purpose;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false)
    private Status status = Status.CONFIRMED;

    @Column(name = "qr_code")
    private String qrCode;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    @Column(name = "updated_at")
    private LocalDateTime updatedAt = LocalDateTime.now();

    @Column(name = "cancelled_at")
    private LocalDateTime cancelledAt;

    @ManyToOne
    @JoinColumn(name = "cancelled_by")
    private User cancelledBy;

    @Column(name = "active", nullable = false)
    private boolean active = true;

    // Constructeurs
    public Reservation() {
    }

    public Reservation(User user, Room room, LocalDateTime startDatetime, LocalDateTime endDatetime, String purpose) {
        this.user = user;
        this.room = room;
        this.startDatetime = startDatetime;
        this.endDatetime = endDatetime;
        this.purpose = purpose;
        this.status = Status.CONFIRMED;
        this.active = true;
    }

    // Méthodes utilitaires
    public boolean isActive() {
        return active && status == Status.CONFIRMED && endDatetime.isAfter(LocalDateTime.now());
    }

    public boolean isPast() {
        return endDatetime.isBefore(LocalDateTime.now());
    }

    public boolean canBeCancelled() {
        // Enlever la vérification de "active"
        return (status == Status.CONFIRMED || status == Status.PENDING) && 
               startDatetime.isAfter(LocalDateTime.now());
    }


    public boolean canBeModified() {
        // On peut modifier uniquement les réservations PENDING ou CONFIRMED futures
        return active && 
               (status == Status.CONFIRMED || status == Status.PENDING) && 
               startDatetime.isAfter(LocalDateTime.now());
    }
    @PreUpdate
    public void preUpdate() {
        this.updatedAt = LocalDateTime.now();
    }

    // Getters et Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Room getRoom() {
        return room;
    }

    public void setRoom(Room room) {
        this.room = room;
    }

    public LocalDateTime getStartDatetime() {
        return startDatetime;
    }

    public void setStartDatetime(LocalDateTime startDatetime) {
        this.startDatetime = startDatetime;
    }

    public LocalDateTime getEndDatetime() {
        return endDatetime;
    }

    public void setEndDatetime(LocalDateTime endDatetime) {
        this.endDatetime = endDatetime;
    }

    public String getPurpose() {
        return purpose;
    }

    public void setPurpose(String purpose) {
        this.purpose = purpose;
    }

    public Status getStatus() {
        return status;
    }

    public void setStatus(Status status) {
        this.status = status;
    }

    public String getQrCode() {
        return qrCode;
    }

    public void setQrCode(String qrCode) {
        this.qrCode = qrCode;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }

    public LocalDateTime getCancelledAt() {
        return cancelledAt;
    }

    public void setCancelledAt(LocalDateTime cancelledAt) {
        this.cancelledAt = cancelledAt;
    }

    public User getCancelledBy() {
        return cancelledBy;
    }

    public void setCancelledBy(User cancelledBy) {
        this.cancelledBy = cancelledBy;
    }

    

    public void setActive(boolean active) {
        this.active = active;
    }

    @Override
    public String toString() {
        return "Reservation{" +
                "id=" + id +
                ", room=" + (room != null ? room.getName() : "null") +
                ", startDatetime=" + startDatetime +
                ", endDatetime=" + endDatetime +
                ", status=" + status +
                ", active=" + active +
                '}';
    }
}