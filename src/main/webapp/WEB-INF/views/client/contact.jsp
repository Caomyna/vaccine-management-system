<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="UTF-8" />
<title>Vacxin System - Đà Nẵng</title>
<jsp:include page="layout/cssLink.jsp" />
<link rel="icon"
	href="<c:url value='/resources/assets/images/logo.png' />" />
<style>
.contact-info {
	display: flex;
	flex-wrap: wrap;
	gap: 20px;
	margin-bottom: 40px;
}

.contact-card {
	flex: 1 1 150px;
	background-color: #fff;
	padding: 20px;
	border-radius: 10px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
	text-align: center;
}

.contact-card h3 {
	margin-bottom: 15px;
	color: #007bff;
}


form.contact-form {
	background-color: #fff;
	padding: 30px;
	border-radius: 10px;
	margin-bottom: 40px;
}

form.contact-form input, form.contact-form textarea {
	width: 100%;
	padding: 10px;
	margin-bottom: 15px;
	border: 1px solid #D3D3D3;
	border-radius: 3px;
	font-size: 16px;
}

.map-container {
	width: 100%;
	height: 400px;
	margin-bottom: 40px;
}

@media ( max-width : 768px) {
	.contact-info {
		flex-direction: column;
	}
}
</style>
</head>

<body>

	<!-- ======= Header ======= -->
    <jsp:include page="layout/header.jsp" />

	<section>
		<div class="text-center">
			<h2 class="section-title">Liên hệ với chúng tôi</h2>
		</div>

		<div class="contact-info">
			<div class="contact-card">
				<h3>Địa chỉ</h3>
				<p>123 Đường ABC, Quận X, TP. Đà Nẵng</p>
			</div>
			<div class="contact-card">
				<h3>Hotline</h3>
				<p>028.7102.6595</p>
			</div>
			<div class="contact-card">
				<h3>Email</h3>
				<p>support@vacxin-dn.vn</p>
			</div>
		</div>

		<div class="d-flex bg-white">
			<form class="contact-form" action="<c:url value='/sendContact' />"
				method="post">
				<input type="text" name="name" placeholder="Họ và tên" required /> 
				<input type="email" name="email" placeholder="Email" required /> 
				<input type="number" name="phone" placeholder="Số điện thoại" required />
				<textarea name="message" rows="6" placeholder="Nội dung liên hệ" required></textarea>
				<button type="submit" class="btn btn-primary">Gửi liên hệ</button>
			</form>
			<img src="<c:url value='/resources/assets/images/img-contact.png' />" class="d-none d-lg-block" width="40%" height="50%"/>
		
		</div>

		<div class="map-container">
			<iframe
				src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3834.123456789!2d108.220987654321!3d16.054123456789!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x314218123456789%3A0xabcdef123456789!2sĐà%20Nẵng!5e0!3m2!1svi!2s!4v1690000000000!5m2!1svi!2s"
				width="100%" height="100%" style="border: 0;" allowfullscreen=""
				loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
		</div>
	</section>

	<!-- ======= Footer ======= -->
	<jsp:include page="layout/footer.jsp" />
	<jsp:include page="layout/jsLink.jsp" />

</body>
</html>

















