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
@Table(name = "receptionist")
public class Receptionist {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	long id;

	String shift;
	String languagesSpoken;

//	@ManyToOne
//	@JoinColumn(name = "employee_id")
//	@ToString.Include
//	Employee employee;
	
	@OneToOne // ✅ 1 Receptionist chỉ gắn với 1 Employee
    @JoinColumn(name = "employee_id")
    private Employee employee;

    @OneToMany(mappedBy = "receptionist") // ✅ 1 Receptionist phục vụ nhiều Payment
    private List<Payment> payments;

    @OneToMany(mappedBy = "receptionist") // ✅ 1 Receptionist quản lý nhiều VaccineSchedule
    private List<VaccineSchedule> schedules;

}
