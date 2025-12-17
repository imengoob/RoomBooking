<%@ page import="com.smartroombooking.entities.Notification" %>
<%@ page import="com.smartroombooking.entities.User" %>
<%@ page import="com.smartroombooking.service.NotificationService" %>
<%@ page import="java.util.List" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }

    NotificationService notifService = new NotificationService();
    Long unreadCount = notifService.countUnreadByUser(currentUser.getId());
    List<Notification> recentNotifs = notifService.getUnreadNotificationsByUser(currentUser.getId());
    if (recentNotifs != null && recentNotifs.size() > 5) recentNotifs = recentNotifs.subList(0,5);
%>

<li class="nav-item dropdown">
    <a class="nav-link position-relative" href="#" role="button" data-bs-toggle="dropdown">
        <i class="fas fa-bell" style="font-size: 20px;"></i>
        <% if (unreadCount != null && unreadCount > 0) { %>
            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" style="font-size: 10px;">
                <%= unreadCount > 99 ? "99+" : unreadCount %>
            </span>
        <% } %>
    </a>
    <ul class="dropdown-menu dropdown-menu-end" style="width: 350px; max-height: 400px; overflow-y: auto;">
        <li class="dropdown-header d-flex justify-content-between align-items-center">
            <strong>Notifications</strong>
            <% if (unreadCount != null && unreadCount > 0) { %>
                <span class="badge bg-primary rounded-pill"><%= unreadCount %></span>
            <% } %>
        </li>
        <li><hr class="dropdown-divider"></li>

        <% if (recentNotifs != null && !recentNotifs.isEmpty()) {
            for (Notification notif : recentNotifs) {
                String iconClass="", iconColor="";
                switch(notif.getType()){
                    case INFO: iconClass="fa-info-circle"; iconColor="#17a2b8"; break;
                    case SUCCESS: iconClass="fa-check-circle"; iconColor="#28a745"; break;
                    case WARNING: iconClass="fa-exclamation-triangle"; iconColor="#ffc107"; break;
                    case ERROR: iconClass="fa-times-circle"; iconColor="#dc3545"; break;
                }
                String typeName = notif.getType().name().substring(0,1).toUpperCase() + notif.getType().name().substring(1).toLowerCase();
                String message = notif.getMessage().length()>80? notif.getMessage().substring(0,80)+"..." : notif.getMessage();
        %>
        <li>
            <a class="dropdown-item py-3" href="#" onclick="markNotifRead(<%= notif.getId() %>); return false;" style="white-space: normal; border-left: 3px solid <%= iconColor %>;">
                <div class="d-flex align-items-start">
                    <i class="fas <%= iconClass %> me-2 mt-1" style="color: <%= iconColor %>;"></i>
                    <div class="flex-grow-1">
                        <div class="fw-bold" style="font-size: 13px;"><%= typeName %></div>
                        <div class="text-muted" style="font-size: 12px;"><%= message %></div>
                        <small class="text-muted" style="font-size: 11px;"><i class="fas fa-clock"></i> <%= notif.getCreatedAt() %></small>
                    </div>
                </div>
            </a>
        </li>
        <li><hr class="dropdown-divider"></li>
        <% }} else { %>
        <li class="text-center py-4">
            <i class="fas fa-bell-slash fa-2x text-muted mb-2"></i>
            <p class="text-muted mb-0">Aucune notification</p>
        </li>
        <% } %>

        <li>
            <a class="dropdown-item text-center text-primary fw-bold py-2" href="<%= request.getContextPath() %>/notifications">
                Voir toutes les notifications <i class="fas fa-arrow-right ms-2"></i>
            </a>
        </li>
    </ul>
</li>

<script>
function markNotifRead(notifId){
    fetch('<%= request.getContextPath() %>/notifications',{
        method:'POST',
        headers:{'Content-Type':'application/x-www-form-urlencoded'},
        body:'action=markRead&id='+notifId
    })
    .then(r=>r.json()).then(data=>{
        if(data.success) location.reload();
    });
}
</script>
<style>
.dropdown-menu { box-shadow:0 5px 20px rgba(0,0,0,0.15); border:none; border-radius:10px; }
.dropdown-item:hover { background-color:#f8f9fa; transition:all 0.2s ease; }
.dropdown-item:active { background-color:#e9ecef; }
</style>
