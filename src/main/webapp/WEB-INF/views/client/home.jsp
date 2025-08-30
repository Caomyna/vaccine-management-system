<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>

<head>
	<meta charset="UTF-8" />
	<title>Vacxin System - Đà Nẵng</title>
	<!-- ======= CSS ======= -->
	<jsp:include page="layout/cssLink.jsp" />
	<link rel="icon" href="<c:url value="/resources/assets/images/logo.png" />" />
</head>

<style>
	/* Các hình tròn trang trí */
	.circle {
		position: absolute;
		border-radius: 50%;
		z-index: 1;
		opacity: 0.7;
	}
	
	.circle.small {
		background: #EBF6FF;
		width: 80px;
		height: 80px;
		top: 10%;
		left: 5%;
	}
	
	.circle.medium {
		background: #EBF6FF;
		width: 200px;
		height: 200px;
		top: 60%;
		left: -5%;
	}
	
	.circle.large {
		width: 250px;
		height: 250px;
		bottom: 0%;
		right: -8%;
		z-index: 6;
	}
	
	/* Ảnh virus trang trí */
	.virus-icon {
		position: absolute;
		width: 70px;
		top: 15%;
		left: 8%;
		z-index: 2;
	}
	
	.virus-medium {
		position: absolute;
		width: 150px;
		bottom: 0%;
		left: 5%;
		z-index: 2;
	}
</style>

<body>
    <!-- ======= Header ======= -->
    <jsp:include page="layout/header.jsp" />

	<!-- Banner -->
	<section class="container-fluid position-relative"
		style="background: #ffffff; overflow: hidden; height: 500px;">

		<!-- Các hình tròn -->
		<div class="circle small"></div>
		<div class="circle medium"></div>
		<div class="circle medium"></div>
		<div class="circle large"></div>

		<!-- Ảnh virus chèn vào -->
		<img class="virus-icon"
			src="<c:url value='/resources/assets/images/virus.png'/>"
			alt="Virus Decor" />
			
		<img class="circle large"
			src="<c:url value='/resources/assets/images/virus.png'/>"
			alt="Virus Decor" />
		
		<img class="virus-medium"
			src="<c:url value='/resources/assets/images/virus.png'/>"
			alt="Virus Decor" />

		<div class="container position-relative h-100" style="z-index: 5;">
			<div class="row d-flex justify-content-between"> <!-- align-items-center -->
				<!-- Text -->
				<div class="col-md-6 pt-16">
					<h1 class="fw-bold mb-3">Bảo vệ sức khỏe gia đình bạn</h1>
					<p class="lead">Tiêm chủng vắc-xin giúp phòng ngừa bệnh
						tật, an tâm tận hưởng cuộc sống. Đăng ký trực tuyến nhanh chóng,
						tiện lợi và hoàn toàn bảo mật.</p>
					<a href="/register" class="btn btn-primary btn-lg shadow">Đăng ký ngay</a>
				</div>

				<!-- Ảnh minh họa chính -->
				<div class="col-md-5 text-end">
					<img src="<c:url value='/resources/assets/images/bg-1.avif'/>"
						alt="Banner" class="d-none d-lg-block w-90 img-fluid rounded-3"
						style="z-index: 5;">
				</div>
			</div>
		</div>
		
		
	</section>

   
    <!-- Category Vaccine Start-->
    <section class="vaccine">
        <div class="container">
			<div class="row mb-4 text-center">
				<div class="col-12">
					<h2 class="section-title">Vaccine</h2>
					<p class="text-muted">Danh sách các loại vaccine đang có tại trung tâm</p>
				</div>
			</div>
			<div class="category-slider">
                <c:forEach var="item" items="${listVacxin}">
                    <div class="item">
                        <a href="/vacxin-system/store" class="text-decoration-none text-inherit">
                            <div class="card mb-4">
                                <div class="card-body text-center py-6">
									<div class="img-container mb-3">
										<img src="${item.image}" class="img-fluid" alt="${item.name}">
									</div>
									<div class="shorten-text">${item.name}</div>
                                </div>
                            </div>
                        </a>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

	<!-- Giới thiệu-->
	<section class="introduce">
		<div class="container">
			<div class="row">
				<div class="col-12 mb-6 text-center">					
					<h2 class="section-title" >
						Về<span> chúng tôi</span>
					</h2>

				</div>
			</div>
			<div class="card mb-3" style="width: 100%; border: none;">
				<div class="row g-0">
					<div class="col-md-6">
						<img src="<c:url value='/resources/assets/images/about-us.jpg' />"
							class="img-fluid rounded-start" alt="..." style="height: 100%;">
					</div>
					<div class="col-md-6">
						<div class="card-body">

							<p class="card-text" style="text-align: justify;">Chúng tôi tự hào giới thiệu hệ thống
								vaccine tiên tiến của mình, được thiết kế để bảo vệ sức khỏe
								cộng đồng và giúp bạn dễ dàng quản lý thông tin về tiêm chủng.
								Hệ thống của chúng tôi cung cấp thông tin chi tiết về các loại
								vaccine, lịch tiêm chủng, và các hướng dẫn quan trọng nhằm đảm
								bảo bạn và gia đình luôn được bảo vệ tốt nhất. Với giao diện
								thân thiện và dễ sử dụng, hệ thống của chúng tôi cho phép bạn
								theo dõi lịch tiêm, nhắc nhở các mũi tiêm sắp tới, và cung cấp
								các tài liệu hướng dẫn để bạn có thể đưa ra các quyết định thông
								thái về sức khỏe. Đảm bảo sức khỏe và sự an toàn của bạn là ưu
								tiên hàng đầu của chúng tôi. Hãy để chúng tôi đồng hành cùng bạn
								trên con đường chăm sóc sức khỏe toàn diện.</p>
							<p class="card-text">
								<a href="/vacxin-system/introduce" class="btn btn-outline-primary">Tìm hiểu</a>
							</p>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
	
		
    <!-- Hướng dẫn sử dụng -->
	<section class="guideline">
		<div class="container ">
			<div class="text-center">
				<h2 class="section-title">Quy trình <span>đặt lịch tiêm</span></h2>
			</div>

			<div class="row g-4">
				<!-- Bước 1 -->
				<div class="col-md-6 col-lg-3">
					<div
						class="card h-100 shadow-sm border-0 rounded-4 text-center p-4">
						<div class="icon mb-3 text-primary fs-1">
							<i class="bi bi-box-arrow-in-right"></i>
						</div>
						<h5 class="fw-bold">Bước 1</h5>
						<p>Đăng nhập vào hệ thống bằng tài khoản của bạn.</p>
					</div>
				</div>

				<!-- Bước 2 -->
				<div class="col-md-6 col-lg-3">
					<div
						class="card h-100 shadow-sm border-0 rounded-4 text-center p-4">
						<div class="icon mb-3 text-success fs-1">
							<i class="bi bi-calendar-week"></i>
						</div>
						<h5 class="fw-bold">Bước 2</h5>
						<p>Chọn loại vacxin và lịch tiêm phù hợp.</p>
					</div>
				</div>

				<!-- Bước 3 -->
				<div class="col-md-6 col-lg-3">
					<div
						class="card h-100 shadow-sm border-0 rounded-4 text-center p-4">
						<div class="icon mb-3 text-warning fs-1">
							<i class="bi bi-pencil-square"></i>
						</div>
						<h5 class="fw-bold">Bước 3</h5>
						<p>Điền thông tin cần thiết và xác nhận đăng ký.</p>
					</div>
				</div>

				<!-- Bước 4 -->
				<div class="col-md-6 col-lg-3">
					<div
						class="card h-100 shadow-sm border-0 rounded-4 text-center p-4">
						<div class="icon mb-3 text-danger fs-1">
							<i class="bi bi-hospital"></i>
						</div>
						<h5 class="fw-bold">Bước 4</h5>
						<p>Đến trung tâm y tế vào ngày đã đăng ký để tiêm chủng.</p>
					</div>
				</div>
			</div>

			<div class="text-center mt-5">
				<p class="text-muted">
					Sau khi hoàn tất, hệ thống sẽ tự động cập nhật <br> <span
						class="fw-bold text-dark">lịch sử tiêm vacxin</span> của bạn.
				</p>
			</div>
		</div>
	</section>


	<!-- Các dịch vụ-->
	<section class="service">
	  <div class="container">
	    <!-- Tiêu đề -->
	    <div class="row mb-4">
	      <div class="col-12 text-center">
	        <h2 class="section-title"><span>Dịch vụ</span></h2>
	      </div>
	    </div>
	
	    <!-- Card services -->
	    <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 g-4">
	      <div class="col">
	        <div class="card h-100 border-0">
	          <img src="<c:url value='/resources/assets/images/img4.png' />" class="card-img-top" alt="Tra cứu thông tin">
	          <div class="card-body">
	            <h5 class="card-title">Tra cứu thông tin</h5>
	            <p class="card-text">Tra cứu dễ dàng hơn với những từ khóa đơn giản, ngoài ra việc tra cứu sẽ giúp người dùng có thể nắm bắt được tình hình dịch vụ cũng như vaccine để có những kiến thức hơn.</p>
	          </div>
	        </div>
	      </div>
	
	      <div class="col">
	        <div class="card h-100 border-0">
	          <img src="<c:url value='/resources/assets/images/img5.png' />" class="card-img-top" alt="Điều trị">
	          <div class="card-body">
	            <h5 class="card-title">Điều trị</h5>
	            <p class="card-text">Chuẩn đoán kịp thời để có thể ngăn ngừa các loại bênh một cách nhanh chóng. Dịch vụ chúng tôi là nơi uy tín chất lượng và đảm bảo quý khách có thể yên tâm sử dụng.</p>
	          </div>
	        </div>
	      </div>
	
	      <div class="col">
	        <div class="card h-100 border-0">
	          <img src="<c:url value='/resources/assets/images/img6.png' />" class="card-img-top" alt="Chuẩn đoán bệnh">
	          <div class="card-body">
	            <h5 class="card-title">Chuẩn đoán bệnh</h5>
	            <p class="card-text">Cung cấp các dịch vụ chuẩn đoán nhanh chóng, kịp thời để xử lý các vấn đề cấp bách hơn, nhanh chóng hơn và hiệu quả hơn.</p>
	          </div>
	        </div>
	      </div>
	
	      <div class="col">
	        <div class="card h-100 border-0">
	          <img src="<c:url value='/resources/assets/images/img7.png' />" class="card-img-top" alt="Dịch vụ uy tín 24h">
	          <div class="card-body">
	            <h5 class="card-title">Dịch vụ uy tín 24h</h5>
	            <p class="card-text">Gọi đâu có đấy, chúng tôi sẵn sàng phục vụ quý khách 24/7, quý khách có thể yên tâm và sử dụng.</p>
	          </div>
	        </div>
	      </div>
	
	    </div>
	  </div>
	</section>
	

	<!-- Tin tức -->
	<section class="news-section">
		<div class="container">
		    <!-- Tiêu đề -->
		    <div class="text-center">
				<h2 class="section-title">Tin tức</h2>
			</div>
			<jsp:include page="news.jsp" />
	    	 			<!-- Navigation arrows -->
			<div class="swiper-button-prev"></div>
			<div class="swiper-button-next"></div>
		</div>
		    
	    <script>
		  const newsSwiper = new Swiper('.news-slider', {
		    slidesPerView: 1,        // Mặc định 1 card trên mobile
		    spaceBetween: 20,
		    loop: true,
		    navigation: {
		      nextEl: '.swiper-button-next',
		      prevEl: '.swiper-button-prev',
		    },
		    breakpoints: {
		      768: { slidesPerView: 2 },   // tablet
		      992: { slidesPerView: 3 },   // desktop
		      1200: { slidesPerView: 3 },
		    },
		    slidesPerGroup: 1, // ← mỗi lần bấm lướt 1 card
		  });
		</script>
	</section>
	
	
	<!-- QA -->
    <section class="section-QA" id="QA" style="background-color: white;">
        <div class="container justify-content-center">
						
			<div class="text-center">
				<h2 class="section-title">Các <span>câu hỏi</span> thường gặp</h2>
			</div>
			
            <div class="row d-flex justify-content-between">
                <div class="col-sm-7">
                    <div class="row">
                        <div class="col-11">
                            <div class="faq">
                                <div class="question">Khi nào bé không nên đi tiêm vắc-xin?
                                </div>
                                <div class="answer">
                                    <p>Mỗi loại vắc-xin chống chỉ định với từng nhóm trẻ khác nhau. Ví dụ: vắc-xin phòng lao nên được tiêm trong tháng đầu tiên đến 2 tháng tuổi; nhưng đối với những trẻ sinh non, cân nặng dưới 2,5 kg thì có thể phải tạm thời lùi thời điểm tiêm dựa theo ý kiến của bác sĩ khi khám tiêm chủng.</p>
                                    <p>Một số trường hợp khác trẻ cũng cần tạm hoãn tiêm phòng, như khi trẻ đang mắc bệnh cấp tính, có biểu hiện sốt cao, mệt mỏi, ho gà, sổ mũi, tiêu chảy; trẻ mắc bệnh liên quan đến dị ứng, miễn dịch...</p>
                                    <p>Do đó, trước khi đi tiêm phòng cho trẻ, mẹ cần tìm hiểu bằng cách trao đổi với bác sĩ về tình hình hiện tại của trẻ để được tư vấn cụ thể nhé!</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-auto ques">
                            <i class="fa-solid fa-chevron-right arrow"></i>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-11">
                            <div class="faq">
                                <div class="question">We Build and Create?
                                </div>
                                <div class="answer">
                                    Veniam quae. Nostrum facere repellendus minus quod aut aliquam neque reiciendis.
                                </div>
                            </div>
                        </div>
                        <div class="col-md-auto ques">
                            <i class="fa-solid fa-chevron-right arrow"></i>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-11">
                            <div class="faq">
                                <div class="question">Water Delivery in Africa?
                                </div>
                                <div class="answer">
                                    Veniam quae. Nostrum facere repellendus minus quod aut aliquam neque reiciendis.
                                </div>
                            </div>
                        </div>
                        <div class="col-md-auto ques">
                            <i class="fa-solid fa-chevron-right arrow"></i>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-11">
                            <div class="faq">
                                <div class="question">How to became a volunteer?
                                </div>
                                <div class="answer">
                                    Veniam quae. Nostrum facere repellendus minus quod aut aliquam neque reiciendis.
                                </div>
                            </div>
                        </div>
                        <div class="col-md-auto ques">
                            <i class="fa-solid fa-chevron-right arrow"></i>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-11">
                            <div class="faq">
                                <div class="question">How Do I Make Donation
                                </div>
                                <div class="answer">
                                    Veniam quae. Nostrum facere repellendus minus quod aut aliquam neque reiciendis.
                                </div>
                            </div>
                        </div>
                        <div class="col-md-auto ques">
                            <i class="fa-solid fa-chevron-right arrow"></i>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-11">
                            <div class="faq">
                                <div class="question">How Do I Make Donation
                                </div>
                                <div class="answer">
                                    Veniam quae. Nostrum facere repellendus minus quod aut aliquam neque reiciendis.
                                </div>
                            </div>
                        </div>
                        <div class="col-md-auto ques">
                            <i class="fa-solid fa-chevron-right arrow"></i>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-11">
                            <div class="faq">
                                <div class="question">Health in other Countries?
                                </div>
                                <div class="answer">
                                    Veniam quae. Nostrum facere repellendus minus quod aut aliquam neque reiciendis.
                                </div>
                            </div>
                        </div>
                        <div class="col-md-auto ques">
                            <i class="fa-solid fa-chevron-right arrow"></i>
                        </div>
                    </div>
                </div>

                <div class="col-sm-4">
                    <img src="<c:url value='/resources/assets/images/QA.jpg' />" style="width: 350px;">
                    <div class="anyquestion"> Any Question ?</div>
                    <p class="text">
                       <i> "The meaning of life is to find your gift. The purpose of life is to give it away."</i>
                    </p>
                </div>
            </div>
        </div>	  
        <script>
	        window.addEventListener('DOMContentLoaded', (event) => {
	            const arrows = document.querySelectorAll('.arrow');
	
	            arrows.forEach(arrow => {
	                arrow.addEventListener('click', () => {
	                    arrow.classList.toggle('active');
	                    const faq = arrow.parentNode.parentNode;
	                    const answer = faq.querySelector('.answer');
	                    answer.classList.toggle('show');
	                });
	            });
	        });
	    </script>  
    </section>
    
    
	<!-- ======= FOOTER ======= -->
	<jsp:include page="layout/footer.jsp" />

	<!-- ======= JS ======= -->
	<jsp:include page="layout/jsLink.jsp" />
	
	<!--Start of Fchat.vn-->
<!-- 	<script type="text/javascript" src="https://cdn.fchat.vn/assets/embed/webchat.js?id=66c8ada9f388e47b452b4a72" async="async"></script>
 -->	<!--End of Fchat.vn-->	

</body>


</html>
