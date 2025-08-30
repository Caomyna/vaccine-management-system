package group7.springmvc.model;

import java.util.List;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.OneToOne;
import javax.persistence.Table;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Table(name = "patient")
public class Patient {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	long id;

	String idCard;
	String note;

//	@ManyToOne
//	@JoinColumn(name = "user_id")
//	@ToString.Include
//	User user;
	
	@OneToOne // ✅ 1 Patient chỉ có 1 User
    @JoinColumn(name = "user_id")
    private User user;

    @OneToMany(mappedBy = "patient") // ✅ Patient có thể có nhiều VaccineSchedule
    private List<VaccineSchedule> schedules;
}
