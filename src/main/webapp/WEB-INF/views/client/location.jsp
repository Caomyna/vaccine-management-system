<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css'
	rel='stylesheet'>
<title>Vacxin System - Đà Nẵng</title>
<!-- ======= CSS và Bootstrap ======= -->
<jsp:include page="layout/cssLink.jsp" />

<style>

/* Layout 2 cột */
.map-container {
	display: flex;
	gap: 20px;
}

/* Cột bên trái (danh sách địa điểm) */
.location-list {
	flex: 1;
	max-width: 30%;
	max-height: 500px; /* Chiều cao tối đa */
	overflow-y: auto; /* Tạo thanh cuộn */
	padding-right: 10px;
}

.location-list a {
	color: #007bff;
	text-decoration: none;
	font-size: 13px;
}

.location-list i {
	color: #1e3a8a;
}

.location-list a:hover {
	text-decoration: underline;
}

.location-card {
	transition: background-color 0.3s ease;
	cursor: pointer;
}

.location-card:hover {
	background-color: #f8f9fa;
}

.location-card.active {
	background-color: #e3f2fd; /* xanh nhạt, bạn có thể đổi */
	border-color: #2196f3; /* viền xanh khi active */
}

/* Cột bên phải (map) */
.map-fixed {
	flex: 2;
	height: 500px;
	border-radius: 10px;
	overflow: hidden;
	position: sticky;
	top: 20px; /* Giữ map cố định khi scroll */
}

.map-fixed iframe {
	width: 100%;
	height: 100%;
	border: none;
}
</style>
<script>
	function updateMap(url) {
		document.getElementById("mapIframe").src = url;
	}
</script>
<!-- Slick Carousel CSS -->
<link rel="stylesheet" type="text/css"
	href="https://cdn.jsdelivr.net/npm/slick-carousel@1.8.1/slick/slick.css" />
<link rel="stylesheet" type="text/css"
	href="https://cdn.jsdelivr.net/npm/slick-carousel@1.8.1/slick/slick-theme.css" />

<!-- Slick Carousel JS -->
<script type="text/javascript"
	src="https://cdn.jsdelivr.net/npm/slick-carousel@1.8.1/slick/slick.min.js"></script>

</head>
<body>
	<!-- ======= Header ======= -->
    <jsp:include page="layout/header.jsp" />

	<!-- Section giới thiệu -->
	<!-- <section class="info-section">
		<div class="container">
			<h3>Trung tâm tiêm chủng VNVC</h3>
			<p>Trung tâm tiêm chủng cho trẻ em và người lớn chất lượng hàng
				đầu, VNVC đang mở rộng hệ thống các trung tâm giúp mang chất lượng
				dịch vụ tốt nhất với giá cực kỳ ưu đãi đến người dân trên khắp cả
				nước. Tại hệ thống tiêm chủng VNVC, chúng tôi luôn mong muốn đem lại
				sự thuận tiện, thoải mái và yên tâm cho khách hàng.</p>
			<p>Khách hàng sẽ được Bác sĩ chuyên khoa kiểm tra sức khỏe và tư
				vấn các mũi tiêm phù hợp với lứa tuổi. Đội ngũ điều dưỡng được đào
				tạo chuyên biệt về tiêm chủng cùng với sự chu đáo và nhiệt tình chăm
				sóc trẻ. Phòng tiêm với đầy đủ các trang thiết bị y tế đạt chuẩn cao
				cấp. Không gian phòng chờ trước tiêm và sau tiêm rộng rãi, thoáng
				mát, đầy màu sắc cuốn hút, tạo sự thân thiện với trẻ.</p>
			<p>Ngoài ra mẹ và bé còn có khu vực riêng cho con bú, phòng thay
				tã, phòng pantry… để con được thoải mái như đang ở nhà. Với cơ sở
				vật chất và chất lượng dịch vụ 5 sao, giá vắc xin tại VNVC cực kỳ
				cạnh tranh và đặc biệt, chỉ tính phí vắc xin, các tiện ích kèm theo
				đều được miễn phí như: khám sàng lọc trước tiêm, gửi xe, khu vui
				chơi, nước uống, wifi, các phòng riêng cho mẹ và bé....</p>
		</div>
	</section> -->

	<!-- Section địa điểm và bản đồ -->
	<section class="section">		
		<div class="text-center">
			<h2 class="section-title">
			<span>Các địa điểm tiêm chủng tại TP.Đà Nẵng</span>
		</h2>
		</div>
		
		<div class="container map-container">
			<!-- Danh sách địa điểm (bên trái) -->
			<div class="location-list">
				<c:forEach var="location" items="${locations}">
					<div class="location-card border-bottom py-3 my-2"
						data-link="${location.linkMap}">
						<h4 class="location-title">${location.nameLocation}</h4>
						<div class="d-flex gap-3">
							<i class="bi bi-geo-alt-fill"></i>
							<p>
								<span class="fw-semibold text-dark">Địa chỉ:</span>
								${location.address}
							</p>
						</div>
						<div class="d-flex gap-3">
							<i class="bi bi-clock-fill"></i>
							<p>
								<span class="fw-semibold text-dark">Giờ mở cửa:</span>
								${location.openingHours} - ${location.closingHours}
							</p>
						</div>
					</div>
				</c:forEach>
			</div>

			<!-- Map cố định (bên phải) -->
			<div class="map-fixed">
				<iframe id="mapIframe"
					src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3833.787760021374!2d108.21995731433609!3d16.07585744353109!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3142184e99999999%3A0x9999999999999999!2sDaNang%20Vietnam!5e0!3m2!1sen!2s!4v1597852455971!5m2!1sen!2s"
					allowfullscreen="" loading="lazy"></iframe>

			</div>
		</div>
	</section>

	<script>
		document.addEventListener("DOMContentLoaded", function () {
		    const cards = document.querySelectorAll(".location-card");
		    const mapIframe = document.getElementById("mapIframe");
		
		    cards.forEach(card => {
		        card.addEventListener("click", function () {
		            const link = this.getAttribute("data-link");
		            if (link) {
		                mapIframe.src = link;
		            }
		        });
		    });
		});
	</script>

	<!-- ======= Footer ======= -->
	<jsp:include page="layout/footer.jsp" />
	<!-- ======= JavaScript ======= -->
	<jsp:include page="layout/jsLink.jsp" />


</body>
</html>
