package group7.springmvc.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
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
@Table(name = "employee")
public class Employee {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	Long id;

	double salary;
	String department;

//	@ManyToOne
//	@JoinColumn(name = "user_id")
//	@ToString.Include
//	User user;
//	
//	@ManyToOne
//	@JoinColumn(name = "location_id")
//	VaccineLocation location;
	
	@OneToOne // ✅ 1 Employee chỉ gắn với 1 User
    @JoinColumn(name = "user_id")
    private User user;

    @ManyToOne
    @JoinColumn(name = "location_id")
    private VaccineLocation location;

    @OneToOne(mappedBy = "employee") // ✅ 1 Employee chỉ là 1 Doctor
    private Doctor doctor;

    @OneToOne(mappedBy = "employee") // ✅ 1 Employee chỉ là 1 Receptionist
    private Receptionist receptionist;

}