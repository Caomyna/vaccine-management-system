<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">

<head>
<meta charset="UTF-8" />
<title>Vacxin System - Đà Nẵng</title>
<!-- ======= CSS và Bootstrap ======= -->
<jsp:include page="layout/cssLink.jsp" />


<!-- Thêm jQuery cho hiệu ứng -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
	$(document).ready(function() {
		$(".btn-primary-custom").click(function() {
			$(".more-info").slideToggle(); // Hiển thị hoặc ẩn phần thông tin chi tiết
		});
	});
</script>
</head>

<body>
	<!-- ======= Header ======= -->
    <jsp:include page="layout/header.jsp" />

	<section class="aboutUs">
		<div class="container intro-container">

			<!-- Tiêu đề -->
			<div class="text-center">
			<h2 class="section-title">Giới thiệu về Hệ thống
				Quản lý Tiêm chủng Vắc-xin</h2>
			</div>

			<!-- Hình minh họa + mô tả -->
			<div class="row align-items-center mb-5 d-flex">
				<div class="col-md-6 pb-3" style="object-fit:cover;">
					<img
						src="<c:url value='/resources/assets/images/img-intro.png'/>"
						alt="Vaccine Illustration" class="img-fluid rounded shadow" />
				</div>
				<div class="col-md-6" style="text-align: justify;">
					<p>Hệ thống Quản lý Tiêm chủng Vắc-xin của TP
					Đà Nẵng là một giải pháp công nghệ thông tin hiện đại, nhằm hỗ trợ
					công tác quản lý và giám sát quá trình tiêm chủng của cư dân. Hệ
					thống được phát triển với mục tiêu nâng cao hiệu quả và an toàn
					trong việc tiêm chủng, từ khâu đăng ký đến giám sát phản ứng sau
					tiêm.</p>
					<p>Với sự hỗ trợ của hệ thống này, các cơ
					quan y tế và chính quyền địa phương có thể quản lý thông tin tiêm
					chủng một cách chính xác và kịp thời. Hệ thống cung cấp các công cụ
					để theo dõi lịch sử tiêm chủng, lên lịch hẹn, và gửi thông báo nhắc
					nhở cho người dân. Điều này giúp giảm thiểu tình trạng quên lịch
					tiêm và đảm bảo mọi người dân đều được tiêm chủng đầy đủ và đúng
					thời gian</p>
					<p>
					Chúng tôi cam kết mang đến một
					hệ thống <span>an toàn, bảo mật, và dễ sử dụng</span>, nhằm phục vụ tốt nhất cho
					sức khỏe của người dân TP Đà Nẵng.
					</p>
				</div>
			</div>

			<!-- Biểu tượng giới thiệu -->
			<div class="row text-center my-8">
				<div class="col-md-4 mb-3">
					<div class="p-3 shadow-sm rounded bg-white h-100">
						<i class="bi bi-kanban fs-1 text-primary mb-2"></i>
						<p class="fw-semibold">Quản lý dễ dàng</p>
					</div>
				</div>
				<div class="col-md-4 mb-3">
					<div class="p-3 shadow-sm rounded bg-white h-100">
						<i class="bi bi-shield-lock fs-1 text-success mb-2"></i>
						<p class="fw-semibold">An toàn và bảo mật</p>
					</div>
				</div>
				<div class="col-md-4 mb-3">
					<div class="p-3 shadow-sm rounded bg-white h-100">
						<i class="bi bi-graph-up-arrow fs-1 text-danger mb-2"></i>
						<p class="fw-semibold">Hiệu quả cao</p>
					</div>
				</div>
			</div>

			<!-- Nút Tìm hiểu thêm -->
			<div class="text-center mb-8">
				<button class="btn btn-primary px-4 py-2 rounded-pill" type="button"
					data-bs-toggle="collapse" data-bs-target="#moreInfo">Tìm
					hiểu thêm</button>
			</div>

			<!-- Phần thông tin chi tiết (ẩn/hiện) -->
			<div id="moreInfo" class="collapse">
				<div class="card card-body shadow-sm mb-5">
					<h4>Chi tiết về các tính năng:</h4>
					<ul>
						<li><strong>Quản lý lịch tiêm chủng:</strong> Hệ thống tự
							động sắp xếp và quản lý lịch tiêm chủng, giúp người dân dễ dàng
							theo dõi và tuân thủ đúng lịch trình.</li>
						<li><strong>Thông báo nhắc nhở:</strong> Hệ thống gửi thông
							báo qua email hoặc tin nhắn SMS để nhắc nhở người dân về các lịch
							tiêm sắp tới.</li>
						<li><strong>Quản lý hồ sơ y tế:</strong> Tích hợp với các cơ
							sở dữ liệu y tế để cung cấp thông tin toàn diện về lịch sử sức
							khỏe và tiêm chủng của từng cá nhân.</li>
						<li><strong>Báo cáo và thống kê:</strong> Cung cấp các báo
							cáo chi tiết và thống kê giúp các cơ quan y tế theo dõi tình hình
							tiêm chủng và đưa ra các quyết định chính xác.</li>
						<li><strong>Hỗ trợ đa nền tảng:</strong> Hệ thống có thể truy
							cập từ máy tính, điện thoại di động và các thiết bị khác, đảm bảo
							tính tiện lợi và linh hoạt.</li>
					</ul>
				</div>
			</div>

			<!-- Video -->
			<div class="intro-video text-center mb-5">
				<video controls class="rounded shadow" width="70%">
					<source
						src="${pageContext.request.contextPath}/resources/assets/videos/vd.mp4"
						type="video/mp4">
				</video>
			</div>

			<!-- Success Stories -->
			<div class="success-stories p-4" style="text-align: justify;">
					
				<h4><span>Câu chuyện thành công</span></h4>
				<p>Hệ thống Quản lý Tiêm chủng đã giúp hàng nghìn người dân TP
					Đà Nẵng tiêm chủng đúng lịch và an toàn. Dưới đây là một số câu
					chuyện thành công từ người dùng và các cơ sở y tế.</p>
				<p>Tại TP Đà Nẵng, hệ thống Quản lý Tiêm chủng Vắc-xin đã giúp
					giảm đáng kể tỷ lệ quên lịch tiêm chủng. Trước khi triển khai hệ
					thống, nhiều gia đình thường xuyên quên lịch tiêm chủng của trẻ em,
					dẫn đến việc bỏ lỡ các mũi tiêm quan trọng. Sau khi hệ thống được
					đưa vào sử dụng, các thông báo nhắc nhở tự động đã giúp người dân
					nhớ đúng thời điểm và đảm bảo rằng các trẻ em được tiêm chủng đầy
					đủ và đúng lịch. Kết quả: Tỷ lệ quên lịch tiêm chủng đã giảm xuống
					chỉ còn 5%, so với mức 20% trước đây</p>
				<p>Trước khi có hệ thống mới, việc quản lý thông tin tiêm chủng
					tại Đà Nẵng chủ yếu dựa trên hồ sơ giấy tờ, gây khó khăn trong việc
					theo dõi và thống kê. Hệ thống Quản lý Tiêm chủng Vắc-xin đã thay
					đổi cách thức quản lý này bằng cách cung cấp một nền tảng số hóa
					cho các cơ quan y tế. Nhờ đó, việc truy cập và cập nhật thông tin
					về lịch sử tiêm chủng của mỗi cá nhân trở nên nhanh chóng và dễ
					dàng hơn. Kết quả: Thời gian xử lý và cập nhật thông tin đã giảm từ
					3 ngày xuống chỉ còn vài giờ, và các báo cáo tiêm chủng có thể được
					tạo ra trong thời gian thực.</p>
			</div>

		</div>
	</section>

	<!-- ======= FOOTER ======= -->
	<jsp:include page="layout/footer.jsp" />

	<!-- ======= JS ======= -->
	<jsp:include page="layout/jsLink.jsp" />
</body>

</html>
