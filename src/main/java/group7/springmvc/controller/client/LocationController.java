package group7.springmvc.controller.client;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import group7.springmvc.model.VaccineLocation;
import group7.springmvc.service.VaccineLocationService;

@Controller
public class LocationController {
	
	@Autowired
    private VaccineLocationService vaccineLocationService;
	
	@GetMapping("/location")
    public String index(Model model) {
        List<VaccineLocation> locations = vaccineLocationService.findAll();
        model.addAttribute("locations", locations);
        return "client/location"; // JSP để hiển thị
    }
}
