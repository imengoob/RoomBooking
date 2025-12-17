# 🏢 RoomBooking - Système de Réservation de Salles

## 👥 Équipe
- **Membre 1** : Imen Goob - Développeur Backend

- **Membre 2** : Eya Gabtni - Développeur Frontend

## 📝 Description
RoomBooking est une application web Java EE pour la gestion et la réservation de salles de réunion/conférence.

👥 FONCTIONNALITÉS PAR RÔLE
🔵 UTILISATEUR

Authentification

Connexion / Déconnexion
Inscription (validation email unique)


Gestion des Salles

Parcourir toutes les salles disponibles
Recherche et filtrage (nom, capacité, bâtiment, étage)
Voir détails d'une salle
Ajouter/Retirer des favoris (cœur rouge)


Réservations

Créer une réservation (statut PENDING)
Voir ses réservations
Statuts : EN ATTENTE, CONFIRMÉE, ANNULÉE, TERMINÉE


Notifications

Recevoir notifications (confirmation, annulation)
Voir notifications non lues
Marquer comme lu


Dashboard

Statistiques personnelles
Réservations actives
Salles favorites




🔴 ADMINISTRATEUR

Gestion des Utilisateurs

Créer, modifier, supprimer utilisateurs
Gérer les rôles (USER/ADMIN)


Gestion des Salles

CRUD complet des salles
Définir disponibilité
Gérer équipements, images, capacité


Gestion des Réservations

Voir toutes les réservations
Confirmer réservations PENDING → CONFIRMED
Annuler réservations (notification automatique)
Statistiques globales


Dashboard Admin

Vue d'ensemble système
Statistiques temps réel
- id (PK)
- user_id (FK)
- reservation_id (FK, nullable)
- message
- type (ENUM: INFO, SUCCESS, WARNING, ERROR)
- is_read (BOOLEAN)
- created_at
```

---

## 🔄 **FLUX DE RÉSERVATION**

### **Processus Complet**
```
1. Utilisateur parcourt les salles
   ↓
2. Sélectionne une salle et crée réservation
   ↓
3. Réservation créée avec statut PENDING + active=true
   ↓
4. Notification INFO envoyée : "Réservation en attente"
   ↓
5. Admin voit la réservation dans son panel
   ↓
6. Admin CONFIRME → Statut CONFIRMED + active=true
   ↓
7. Notification SUCCESS : "Réservation confirmée"
   ↓
8. OU Admin ANNULE → Statut CANCELLED
   ↓
9. Notification WARNING : "Réservation annulée par admin"
 RÈGLES MÉTIER
Validations Réservation

✅ Date fin > Date début
✅ Pas de réservation dans le passé
✅ Salle disponible (is_available = true)
✅ Pas de chevauchement de créneaux pour une même salle
✅ Un utilisateur = 1 seule réservation par créneau
✅ Seules réservations PENDING/CONFIRMED futures peuvent être annulées
✅ Seul admin peut confirmer une réservation PENDING

## 🛠️ Technologies utilisées
- **Backend** : Java EE (Servlets, JSP)
- **Persistence** : JPA/Hibernate
- **Base de données** : MySQL
- **Frontend** : HTML, CSS, JavaScript
- **Serveur** : Apache Tomcat 10.x

## 📦 Prérequis
- Java JDK 17+
- Apache Tomcat 10.x
- MySQL 8.0+
- Maven (optionnel) 