package group7.springmvc.controller.client;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TimeZone;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.apache.commons.codec.binary.Hex;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;

import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import group7.springmvc.model.Payment;
import group7.springmvc.model.User;
import group7.springmvc.model.Vaccine;
import group7.springmvc.model.VaccineSchedule;
import group7.springmvc.service.PatientService;
import group7.springmvc.service.PaymentService;
import group7.springmvc.service.ReceptionistService;
import group7.springmvc.service.ScheduleService;
import group7.springmvc.service.UserService;
import group7.springmvc.service.VaccineLocationService;
import group7.springmvc.service.VaccineService;

@Controller
public class DangKyTiemController {

	@Autowired
	private VaccineService vaccineService;

	@Autowired
	private UserService userService;

	@Autowired
	private PatientService patientService;

	@Autowired
	private VaccineLocationService vaccineLocationService;

	@Autowired
	private ScheduleService scheduleService;

	@Autowired
	private PaymentService paymentService;

	@Autowired
	private ReceptionistService receptionistService;

	@GetMapping("/dangkytiem/{id}")
	public String dangkytiem(@PathVariable("id") long id, Model model, HttpSession session,
			RedirectAttributes redirectAttributes) {
		if (!session.getAttribute("role").toString().equals("PATIENT")) {
			redirectAttributes.addFlashAttribute("message", "Chỉ có bệnh nhân mới đăng ký lịch tiêm!");
			return "redirect:/access-dine";
		}

		User user = userService.findByUsername(session.getAttribute("username").toString());
		model.addAttribute("locations", vaccineLocationService.findAll());
		model.addAttribute("patient", patientService.findByUser(user));

		Vaccine vaccine = vaccineService.findById(id).get();
		if (vaccine.getQuantity() > 0) {
			model.addAttribute("vaccine", vaccine);
		} else {
			redirectAttributes.addFlashAttribute("message", "Loại vắc xin " + vaccine.getName() + " hiện không có sẵn");
			return "redirect:/store";
		}

		return "client/dangkytiem/index";
	}

	@RequestMapping("/xacnhantiem")
	public String xacnhantiem(@RequestParam("payment_method") String paymentMethod,
			@ModelAttribute VaccineSchedule schedule, HttpSession session) throws UnsupportedEncodingException {
		Vaccine vaccine = vaccineService.findById(schedule.getVaccine().getId()).get();
		if (paymentMethod.equals("cash")) {
			Payment payment = new Payment();
			vaccine.setQuantity(vaccine.getQuantity() - 1);
			schedule.setStatus(VaccineSchedule.Status.NOT_DUE);
			payment.setTotalAmount(vaccine.getPrice());
			payment.setSchedule(schedule);
			/* payment.setReceptionist(receptionistService.findById((long) 1).get()); */
			payment.setPaymentDate(LocalDateTime.now());
			payment.setPayment_method(Payment.PaymentMethod.CASH);
			payment.setStatus(Payment.Status.NON_PAYMENT);
			schedule = scheduleService.addSchedule(schedule);
			vaccineService.save(vaccine);
			paymentService.save(payment);
			return "redirect:/thank-you?vaccineID=" + schedule.getVaccine().getId();
		}
		session.setAttribute("vaccineSchedule", schedule);
		return "redirect:" + infoVNPay(schedule.getVaccine().getId(), vaccine.getPrice());
	}

	@RequestMapping("/thank-you")
	public String vnpayReturn(HttpServletRequest request, Model model, HttpSession session)
			throws UnsupportedEncodingException {
		// Nhận vaccineID từ request
		String vaccineID = request.getParameter("vaccineID");

		// Kiểm tra chữ ký bảo mật
		String vnp_SecureHash = request.getParameter("vnp_SecureHash");
		if (vnp_SecureHash != null) {
			Map<String, String> vnp_Params = new HashMap<>();
			Map<String, String[]> requestParams = request.getParameterMap();
			for (Map.Entry<String, String[]> entry : requestParams.entrySet()) {
				vnp_Params.put(entry.getKey(), entry.getValue()[0]);
			}

			vnp_Params.remove("vnp_SecureHash");

			String responseCode = vnp_Params.get("vnp_ResponseCode");
			String vnp_BankCode = vnp_Params.get("vnp_BankCode");
			if (!"00".equals(responseCode)) {
				return "redirect:/cancel";
			}

			VaccineSchedule schedule = (VaccineSchedule) session.getAttribute("vaccineSchedule");
			Vaccine vaccine = vaccineService.findById(Long.decode(vaccineID)).get();
			Payment payment = new Payment();
			vaccine.setQuantity(vaccine.getQuantity() - 1);
			schedule.setStatus(VaccineSchedule.Status.NOT_DUE);
			payment.setTotalAmount(vaccine.getPrice());
			schedule = scheduleService.addSchedule(schedule);
			payment.setSchedule(schedule);
			payment.setReceptionist(receptionistService.findById((long) 1).get());
			payment.setPaymentDate(LocalDateTime.now());
			payment.setPayment_method(Payment.PaymentMethod.ATM);
			payment.setStatus(Payment.Status.PAYMENT);
			payment.setBankName(vnp_BankCode + " Bank");
			vaccineService.save(vaccine);
			paymentService.save(payment);
			session.removeAttribute("vaccineSchedule");
		}
		model.addAttribute("patient",
				patientService.getPatientByUser(userService.findByEmail((String) session.getAttribute("email"))));
		model.addAttribute("vaccine", vaccineService.findById(Long.parseLong(vaccineID)).get());

		return "client/thank-you"; // Trang JSP hiển thị kết quả
	}

	@RequestMapping("/cancel")
	public String cancelTiemChung() {
		return "client/cancel";
	}

	private String hmacSHA512(String key, String data) throws UnsupportedEncodingException {
		try {
			Mac hmac512 = Mac.getInstance("HmacSHA512");
			SecretKeySpec secretKey = new SecretKeySpec(key.getBytes(), "HmacSHA512");
			hmac512.init(secretKey);
			byte[] hashBytes = hmac512.doFinal(data.getBytes("UTF-8"));
			return Hex.encodeHexString(hashBytes);
		} catch (Exception e) {
			throw new RuntimeException("Error generating HMAC SHA-512", e);
		}
	}

	private String infoVNPay(long vaccineID, double price) throws UnsupportedEncodingException {
		// Thông tin thanh toán
		String vnp_TmnCode = "W4YV410E";
		String vnp_HashSecret = "I54A2HLE6VI0BDRNR34IAKTJG9VORIMB";
		String vnp_Url = "https://sandbox.vnpayment.vn/paymentv2/vpcpay.html"; // URL VNPay (sandbox)

		// URL callback trả về sau khi thanh toán
		String vnp_ReturnUrl = "http://localhost:8880/vacxin-system/thank-you?vaccineID=" + vaccineID;

		// Tạo tham số cho request đến VNPay
		Map<String, String> vnp_Params = new HashMap<>();
		vnp_Params.put("vnp_Version", "2.1.0");
		vnp_Params.put("vnp_Command", "pay");
		vnp_Params.put("vnp_TmnCode", vnp_TmnCode);
		vnp_Params.put("vnp_Amount", String.valueOf((int) Math.round(price * 100))); // Số tiền (VNĐ)

		vnp_Params.put("vnp_CurrCode", "VND");
		vnp_Params.put("vnp_TxnRef", String.valueOf(System.currentTimeMillis())); // Mã giao dịch (unique)
		vnp_Params.put("vnp_OrderInfo", "Thanh toan hoa don");
		vnp_Params.put("vnp_OrderType", "other");
		vnp_Params.put("vnp_Locale", "vn");
		vnp_Params.put("vnp_ReturnUrl", vnp_ReturnUrl); // Gửi vaccineID cùng với URL
		vnp_Params.put("vnp_IpAddr", "127.0.0.1");

		Calendar cld = Calendar.getInstance(TimeZone.getTimeZone("Etc/GMT+7"));
		SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
		String vnp_CreateDate = formatter.format(cld.getTime());
		vnp_Params.put("vnp_CreateDate", vnp_CreateDate);

		cld.add(Calendar.MINUTE, 15);
		String vnp_ExpireDate = formatter.format(cld.getTime());
		vnp_Params.put("vnp_ExpireDate", vnp_ExpireDate);

		// Tạo URL query string
		List<String> fieldNames = new ArrayList<>(vnp_Params.keySet());
		Collections.sort(fieldNames);

		StringBuilder hashData = new StringBuilder();
		StringBuilder query = new StringBuilder();

		for (String fieldName : fieldNames) {
			String fieldValue = vnp_Params.get(fieldName);
			if ((fieldValue != null) && (fieldValue.length() > 0)) {
				// Build hashData
				if (hashData.length() > 0) {
					hashData.append("&");
				}
				hashData.append(fieldName);
				hashData.append("=");
				hashData.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));

				// Build query
				if (query.length() > 0) {
					query.append("&");
				}
				query.append(fieldName);
				query.append("=");
				query.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));
			}
		}

		// Tạo chữ ký bảo mật (hashData)
		String vnp_SecureHash = hmacSHA512(vnp_HashSecret, hashData.toString());
		query.append("&vnp_SecureHash=").append(vnp_SecureHash);

		// Chuyển hướng đến URL thanh toán của VNPay
		String paymentUrl = vnp_Url + "?" + query.toString();
		return paymentUrl;
	}
}
