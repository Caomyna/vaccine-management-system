package group7.springmvc.scheduler;

import java.util.List;

import javax.transaction.Transactional;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import group7.springmvc.model.Notification;
import group7.springmvc.model.VaccineSchedule;
import group7.springmvc.repository.NotificationRepository;
import group7.springmvc.service.ScheduleService;

@Component
public class VaccineReminderScheduler {

    @Autowired
    private ScheduleService scheduleService;

    @Autowired
    private NotificationRepository notificationRepository;
    
    private static final Logger logger = LoggerFactory.getLogger(VaccineReminderScheduler.class);

    // test
    @Scheduled(cron = "0 34 16 * * ?")
    public void sendReminders() {
        List<VaccineSchedule> schedules = scheduleService.getSchedulesForTomorrow();
        logger.info(">>> Scheduler đang chạy...");
        
        // DEBUG: in ra số lượng lịch để kiểm tra
        logger.info("Schedules for tomorrow: " + schedules.size());

        for (VaccineSchedule s : schedules) {
            String msg = "🔔 Nhắc nhở: " 
                + s.getPatient().getUser().getFullName()
                + " có lịch tiêm vào ngày mai (" + s.getVaccinationDate() + ")"
                + " tại " + s.getLocation().getNameLocation();

            // lưu vào DB
            Notification n = Notification.builder()
                                         .user(s.getPatient().getUser())
                                         .message(msg)
                                         .build();
            notificationRepository.save(n);
        }
    }
}