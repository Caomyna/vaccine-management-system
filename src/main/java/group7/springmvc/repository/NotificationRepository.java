package group7.springmvc.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import group7.springmvc.model.Notification;
import group7.springmvc.model.User;
import group7.springmvc.model.VaccineSchedule;

@Repository
public interface NotificationRepository extends JpaRepository<Notification, Long> {
//	List<Notification> findByUser(User user);
	List<Notification> findByUserOrderByCreatedAtDesc(User user);
}
