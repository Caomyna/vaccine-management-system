<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Vacxin System - Đà Nẵng</title>

	<!-- Bootstrap + Icon -->
	<jsp:include page="layout/cssLink.jsp" />
	<link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet">

	<style>
	.page-title {
		text-align: center;
		font-weight: bold;
		margin: 40px 0 20px;
		color: #2c3e50;
	}
	
	.table {
		width: 100%;
		table-layout: fixed;
	}
	
	/* Cột rộng hơn */
	.table .wide-col {
		width: 300px; /* đặt chiều rộng lớn hơn các cột còn lại */
	}
	
	.table thead th {
		background-color: #304095;
		color: #fff;
		text-align: center;
		vertical-align: middle;
	}
	
	.table tbody td {
		vertical-align: middle;
		text-align: center;
	}
	
	</style>
</head>

<body>
	<!-- ======= Header ======= -->
    <jsp:include page="layout/header.jsp" />

	<section>
		<div class="text-center">
			<h2 class="section-title">LỊCH TIÊM CHỦNG CHO TRẺ TỪ 0-8 TUỔI</h2>
		</div>

		<!-- Bảng cho trẻ 0-8 tuổi -->
		<div class="card shadow-sm"">
			<div class="table-responsive">

				<table class="table table-bordered table-hover align-middle">

					<thead>
						<tr>
							<th rowspan="2" class="wide-col">Tuổi/Vaccine</th>
							<th rowspan="2">Sơ sinh</th>
							<th colspan="10">Tháng</th>
							<th colspan="4">Tuổi</th>
						</tr>
						<tr>
							<th>2</th>
							<th>3</th>
							<th>4</th>
							<th>6</th>
							<th>7</th>
							<th>8</th>
							<th>9</th>
							<th>10-11</th>
							<th>12</th>
							<th>18</th>
							<th>2</th>
							<th>3-4</th>
							<th>5-6</th>
							<th>7-8</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>Lao</td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Viêm gan B</td>
							<td>x</td>
							<td>x</td>
							<td>x</td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Bạch hầu, ho gà, uốn ván</td>
							<td></td>
							<td>x</td>
							<td>x</td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
						</tr>
						<tr>
							<td>Bại liệt</td>
							<td></td>
							<td>x</td>
							<td>x</td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
						</tr>
						<tr>
							<td>Viêm phổi, viêm màng não mủ do Hib</td>
							<td></td>
							<td>x</td>
							<td>x</td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Tiêu chảy do Rota Virus</td>
							<td></td>
							<td colspan="4">Phác đồ 2 hoặc 3 liều, mỗi liều cách nhau
								tối thiểu 1 tháng</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Viêm phổi, viêm màng não, viêm tai giữa do phế cầu khuẩn</td>
							<td></td>
							<td>x</td>
							<td>x</td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Viêm màng não, nhiễm khuẩn huyết, viêm phổi do não mô
								cầu khuẩn B,C</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Cúm</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td colspan="11">Phác đồ tiêm 2 liều cách nhau tối thiểu 1
								tháng cho lần tiêm đầu tiên.<br> Tiêm nhắc lại 1 liều/năm.
							</td>
						</tr>
						<tr>
							<td>Sởi</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Viêm màng não, nhiễm khuẩn huyết, viêm phổi do não mô
								cầu khuẩn A,C,W,Y</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
							<td>x</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Vắc xin phòng viêm não Nhật Bản sống giảm độc lực tái tổ
								hợp</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td colspan="5">Phác đồ 2 liều cách nhau 1 năm</td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Vắc xin phòng viêm não Nhật Bản bất hoạt</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td colspan="6">Phác đồ 3 liều tiêm và các liều nhắc lại</td>
						</tr>
						<tr>
							<td>Sởi, Quai bị, Rubella</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td>x</td>
							<td></td>
							<td>x</td>
							<td colspan="2"></td>
							<td colspan="2">x (khuyến cáo)</td>
							<td></td>
						</tr>
						<tr>
							<td>Thủy đậu</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td colspan="8">Phác đồ 2 liều tiêm cách nhau tối thiểu 3
								tháng</td>
						</tr>
						<tr>
							<td>Viêm gan A</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td colspan="2">Phác đồ 2 liều tiêm cách nhau tối thiểu 6
								tháng</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Viêm gan A + B</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td colspan="2">Phác đồ 2 liều tiêm cách nhau tối thiểu 6
								tháng</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Thương hàn</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td colspan="4">1 liều, tiêm nhắc mỗi 3 năm</td>
						</tr>
						<tr>
							<td>Bệnh tả</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td colspan="4">Uống 2 liều cách nhau tối thiểu 2 tuần</td>
						</tr>
					</tbody>
				</table>
			</div>
		</div>

		<!-- Bảng cho tuổi vị thành niên và người lớn -->
				
		<div class="text-center pt-12">
			<h2 class="section-title">Lịch tiêm chủng vắc xin cho tuổi vị thành niên và người lớn</h2>		
		</div>
		
		<div class="card shadow-sm">

			<div class="table-responsive">

				<table class="table table-bordered table-hover align-middle">
					<thead>
						<tr>
							<th class="wide-col">Tuổi/Vaccine</th>
							<th>9-11 tuổi</th>
							<th>12-15 tuổi</th>
							<th>16-18 tuổi</th>
							<th>19-26 tuổi</th>
							<th>27-45 tuổi</th>
							<th>46-55 tuổi</th>
							<th>56-64 tuổi</th>
							<th>>= 65 tuổi</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>Cúm</td>
							<td colspan="8">Tiêm 1 liều và tiêm nhắc lại mỗi năm 1 lần.</td>
						</tr>
						<tr>
							<td>Viêm phổi do phế cầu khuẩn</td>
							<td colspan="8">Tiêm 1 liều duy nhất.</td>
						</tr>
						<tr>
							<td>Sởi – Quai bị – Rubella</td>
							<td colspan="8">Tiêm 2 liều cách nhau tối thiểu 1 tháng. Phụ
								nữ nên hoàn tất lịch tiêm trước khi mang thai tối thiểu 3 tháng.</td>
						</tr>
						<tr>
							<td>Thuỷ đậu</td>
							<td colspan="8">Tiêm 2 liều cách nhau tối thiểu 1 tháng. Phụ
								nữ nên hoàn tất lịch tiêm trước khi mang thai tối thiểu 3 tháng.</td>
						</tr>
						<tr>
							<td>Uốn ván</td>
							<td colspan="5">Phụ nữ trong độ tuổi sinh đẻ:
								<p>– Liều 1: Tiêm càng sớm càng tốt khi có thai lần đầu</p>
								<p>– Liều 2: cách liều đầu tiên 1 tháng</p>
								<p>– Liều 3: cách liều 2 tối thiểu 6 tháng hoặc trong thời
									kỳ có thai sau</p>
							</td>
							<td colspan="3">Tiêm 3 liều:
								<p>– Liều 1: Lần tiêm đầu tiên</p>
								<p>– Liều 2: cách liều 1 tối thiểu 1 tháng</p>
								<p>– Liều 3: cách liều 2 từ 6 tháng</p>
							</td>
						</tr>
						<tr>
							<td>Bạch hầu – Uốn ván – Ho gà</td>
							<td colspan="8">Tiêm 1 liều và nhắc lại mỗi 10 năm (đã hoàn
								thành lịch cơ bản)</td>
						</tr>
						<tr>
							<td>Viêm não Nhật Bản</td>
							<td colspan="3">Chưa từng tiêm vắc xin VNNB trước đó: Tiêm 2
								liều cách nhau 1 năm.</td>
							<td colspan="5">Tiêm 1 liều duy nhất.</td>
						</tr>
						<tr>
							<td>Viêm màng não, nhiễm khuẩn huyết, viêm phổi do não mô
								cầu khuẩn A,C,Y,W-135</td>
							<td colspan="8">Tiêm 1 liều duy nhất</td>
						</tr>
						<tr>
							<td>Viêm màng não, nhiễm khuẩn huyết, viêm phổi do não mô
								cầu khuẩn B, C</td>
							<td colspan="5">Tiêm 2 liều:
								<p>– Liều 1: Lần tiêm đầu tiên</p>
								<p>– Liều 2: cách liều đầu tiên 6-8 tuần</p>
							</td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Viêm gan A</td>
							<td colspan="3">Tiêm 2 liều, cách nhau từ 6-12 tháng</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Viêm gan B</td>
							<td colspan="8">Lịch tiêm 3 liều:
								<p>– Liều 1: Lần đầu tiên tiêm</p>
								<p>– Liều 2: 1 tháng sau liều 1</p>
								<p>– Liều 3: 5 tháng sau liều 2</p>
							</td>
						</tr>
						<tr>
							<td>Viêm gan A + B</td>
							<td colspan="2">Tiêm 2 liều, cách nhau từ 6-12 tháng</td>
							<td colspan="6">Tiêm 3 liều:
								<p>– Liều 1: Lần đầu tiên tiêm</p>
								<p>– Liều 2: 1 tháng sau liều 1</p>
								<p>– Liều 3: 5 tháng sau liều 2</p>
							</td>
						</tr>
						<tr>
							<td rowspan="4">Bệnh lây lan qua đường tình dục và ung thư
								cổ tử cung do HPV</td>
							<td colspan="8">Đối với nhóm tuổi từ 9 đến dưới 15 tuổi</td>
						</tr>
						<tr>
							<td colspan="2">Phác đồ 2 liều, mỗi liều cách nhau 6 tháng</td>
							<td></td>
							<td></td>
							<td><i>Khuyến cáo nếu có nguy cơ cao</i></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td colspan="8">Đối với nhóm tuổi từ tròn 15 đến 26 tuổi</td>
						</tr>
						<tr>
							<td></td>
							<td></td>
							<td colspan="2">Phác đồ 3 liều
								<p>– Liều 1: lần đầu tiên</p>
								<p>– Liều 2: cách liều 1 là 2 tháng</p>
								<p>– Liều 3: cách liều 2 là 4 tháng</p>
							</td>
							<td><i>Khuyến cáo nếu có nguy cơ cao</i></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Tả</td>
							<td colspan="8">Uống 2 liều cách nhau tối thiểu 2 tuần. Uống
								nhắc lại khi có dịch.</td>
						</tr>
						<tr>
							<td>Thương hàn</td>
							<td colspan="8">Tiêm 1 liều và nhắc lại mỗi 3 năm khi có
								nguy cơ</td>
						</tr>
						<tr>
							<td>Dại</td>
							<td colspan="8">Phác đồ dự phòng trước phơi nhiễm gồm 3 liều
								(nếu người có nguy cơ, có thể tiêm các liều nhắc). Phác đồ dự
								phòng sau phơi nhiễm là 4-5 liều (nếu trước đó chưa tiêm)</td>
						</tr>
						<tr>
							<td>Sốt vàng</td>
							<td colspan="7">Tiêm 1 liều khi đi du lịch đến những vùng có
								nguy cơ cao</td>
							<td></td>
						</tr>
					</tbody>
				</table>

			</div>
		</div>
		
		<div class="box_camnang bg-white p-10">
			<div class="box_camnang_title" role="tab" id="heading2">
				<h3 class="panel-title">
					QUY TRÌNH TIÊM VẮC XIN TẠI TRUNG TÂM TIÊM CHỦNG 
				</h3>
			</div>
			<div id="collapse2" class="panel-collapse collapse show"
				role="tabpanel" aria-labelledby="heading2" style="">
				<div class="panel-body">
					<p><strong>Bước 1:</strong> Đăng ký thông tin Khách hàng tại quầy lễ tân</p>
					<ul>
						<li>Đối với Khách hàng mới chưa có thông tin tại VNVC: Lấy số thứ tự hoặc theo hướng dẫn tới quầy đăng ký thông tin để lập hồ sơ tiêm chủng, mã số Khách hàng.</li>
						<li>Đối với Khách hàng đã có thông tin tiêm chủng tại VNVC: Lấy số thứ tự hoặc theo hướng dẫn để tới quầy đăng ký khám trước tiêm.</li>
						<li>Đối với Khách hàng mua Gói vắc xin: Được ưu tiên phục vụ tại các khu vực/vị trí riêng, Khách hàng vui lòng thông báo với nhân viên Lễ tân để được ưu tiên phục vụ.</li>
					</ul>

					<p>
						<strong>Bước 2:</strong> Khám sàng lọc tại phòng khám, theo thứ tự trên màn hình hiển thị.
					</p>
					<p>
						<strong>Bước 3:</strong> Bác sĩ khám, tư vấn và chỉ định tiêm vắc xin.
					</p>
					<p>
						<strong>Bước 4:</strong> Khách hàng nộp tiền tại quầy thu ngân(đối với Khách hàng chưa nộp tiền). Khách hàng mua Gói vắc xin không cần thực hiện bước này, được ưu tiên mời đến phòng tiêm.
					</p>
					<p>
						<strong>Bước 5:</strong> Tiêm vắc xin tại Phòng tiêm, theo thứ tự trên màn hình hiển thị.
					</p>
					<p>
						<strong>Bước 6:</strong> Nghỉ ngơi tại khu vực Theo dõi sau tiêm trong khoảng 30 phút.
					</p>
					<p>
						<strong>Bước 7:</strong> Nhân viên y tế kiểm tra sức khỏe cho người được tiêm và hướng dẫn theo dõi sau tiêm tại nhà trước khi về.
					</p>
					<p>
						<strong>Bước 8:</strong> Hỗ trợ, tư vấn Khách hàng về các phản ứng sau tiêm hoặc các nhu cầu khác về tiêm chủng vắc xin tại trung tâm hoặc qua Tổng đài điện thoại.
					</p>

				</div>
			</div>
		</div>
	</section>
	
	 
	<!-- ======= FOOTER ======= -->
	<jsp:include page="layout/footer.jsp" />

	<!-- ======= JS ======= -->
	<jsp:include page="layout/jsLink.jsp" />
</body>
</html>