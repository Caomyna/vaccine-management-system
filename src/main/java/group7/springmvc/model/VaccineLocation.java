package group7.springmvc.model;

import java.time.LocalTime;
import java.util.List;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Table(name = "vaccine_location")
public class VaccineLocation {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	long id;

	String address;
	String nameLocation;
	String phone;
	String email;
	String website;
	String fanpage;
	String imageLink;
	String linkMap;
	LocalTime openingHours;
	LocalTime closingHours;
	
	@OneToMany(mappedBy = "location") // ✅ 1 Location có nhiều Employee
    private List<Employee> employees;

    @OneToMany(mappedBy = "location") // ✅ 1 Location có nhiều VaccineSchedule
    private List<VaccineSchedule> schedules;
	
}
