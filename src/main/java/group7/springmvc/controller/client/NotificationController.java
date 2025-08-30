package group7.springmvc.controller.client;

import java.security.Principal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;

import group7.springmvc.model.Notification;
import group7.springmvc.model.User;
import group7.springmvc.repository.NotificationRepository;
import group7.springmvc.repository.UserRepository;

@ControllerAdvice
public class NotificationController {

    @Autowired
    private NotificationRepository notificationRepository;

    @Autowired
    private UserRepository userRepository;

    // Tự động thêm attribute "userNotifications" cho tất cả view
    @ModelAttribute("userNotifications")
    public List<Notification> getUserNotifications(Principal principal) {
        if (principal == null) return List.of(); // chưa đăng nhập
        String username = principal.getName();
        User user = userRepository.findByUsername(username);
        return notificationRepository.findByUserOrderByCreatedAtDesc(user);
    }

    // Optional: endpoint xem tất cả thông báo riêng
    @GetMapping("/notifications")
    public String viewNotifications(Model model, Principal principal) {
        if (principal != null) {
            User user = userRepository.findByUsername(principal.getName());
            List<Notification> notifications = notificationRepository.findByUserOrderByCreatedAtDesc(user);
            model.addAttribute("notifications", notifications);
        }
        return "notifications"; 
    }
}
