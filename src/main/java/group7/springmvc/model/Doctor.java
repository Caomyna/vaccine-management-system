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
@Table(name = "doctor")
public class Doctor {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	long id;

	String specialization;
	String licenseNumber;
	int yearsOfExperience;

//	@ManyToOne
//    @JoinColumn(name = "employee_id")
//    @ToString.Exclude
//    Employee employee;
	
	@OneToOne // ✅ 1 Doctor chỉ gắn với 1 Employee
    @JoinColumn(name = "employee_id")
    private Employee employee;

    @OneToMany(mappedBy = "doctor") // ✅ 1 Doctor có nhiều VaccineSchedule
    private List<VaccineSchedule> schedules;

}
