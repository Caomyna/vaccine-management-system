<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="utf-8">
<meta content="width=device-width, initial-scale=1.0" name="viewport">
<title>Vacxin System - Dashboard</title>
<meta content="" name="description">
<meta content="" name="keywords">
<!-- ======= CSS ======= -->
<jsp:include page="../layout/cssLink.jsp" />
<style>
.row {
	display: flex;
	flex-wrap: wrap;
	justify-content: space-between;
}

.card {
	margin: 10px;
	padding: 15px;
	flex: 1;
	border: 1px solid #ddd;
	border-radius: 5px;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}

.card .card-icon {
	width: 50px;
	height: 50px;
	background-color: #f1f1f1;
	border-radius: 50%;
	display: flex;
	justify-content: center;
	align-items: center;
}

.card-body {
	display: flex;
	flex-direction: column;
	align-items: flex-start;
}

.card-body h6 {
	margin: 5px 0;
}

.card-title {
    font-size: 1.2rem;
    font-weight: 600;
    margin-bottom: 8px;
    color: #333;
}

.card-title h5 {
	font-size: 1.5rem; /* Tăng kích thước font */
	font-weight: bold; /* Đặt font in đậm */
}

.divider {
    width: 100%;
    background-color: #ddd;
    height: 1px;
    margin: 40px 0;
}

.doctor-title, .receptionist-title {
	font-family: 'Roboto', 'Segoe UI', Arial, sans-serif;
    font-size: 1.7rem;
    font-weight: 600;
    margin-bottom: 25px;
    padding: 10px 20px;
    border-left: 6px solid;
    background: linear-gradient(to right, #f5f7fa, #e8f0fe);
    border-radius: 5px;
    display: inline-block;
}

.doctor-title {
    color: #1976d2;
    border-color: #1976d2;
}

.receptionist-title {
    color: #f57c00;
    border-color: #f57c00;
}

</style>
</head>

<body>
	<!-- ======= Header ======= -->
	<jsp:include page="../layout/header.jsp" />

	<!-- ======= SideBar ======= -->
	<jsp:include page="../layout/sidebar.jsp" />

	<main id="main" class="main">

		<div class="pagetitle">
			<h1>Liên Hệ</h1>
			<nav>
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="index.html">Home</a></li>
					<li class="breadcrumb-item active">Liên Hệ</li>
				</ol>
			</nav>
		</div>
		<!-- End Page Title -->

		<section class="section dashboard">
			<!-- Bác sĩ Section -->
			<h1 class="card-title doctor-title w-100">Bác sĩ</h1>
			<div class="row">
			    <c:forEach var="doctor" items="${doctors}">
			        <div class="col-xxl-4 col-md-6">
			            <div class="card">
			                <div class="card-body">
			                    <div class="card-icon">
			                        <i class="bi bi-person-fill"></i>
			                    </div>
			                    <h5 class="card-title">${doctor.employee.user.fullName}</h5>
			                    <h6>Số điện thoại: ${doctor.employee.user.phone}</h6>
			                    <h6>Địa chỉ: ${doctor.employee.user.address}</h6>
			                    <h6>Nơi làm việc: ${doctor.employee.location.nameLocation}</h6>
			                </div>
			            </div>
			        </div>
			    </c:forEach>
			</div>
			
			<div class="divider"></div>
			
			<!-- Lễ Tân Section -->
			<h1 class="card-title receptionist-title w-100">Lễ Tân</h1>
			<div class="row">
			    <c:forEach var="receptionist" items="${receptionists}">
			        <div class="col-xxl-4 col-md-6">
			            <div class="card">
			                <div class="card-body">
			                    <div class="card-icon">
			                        <i class="bi bi-person-fill"></i>
			                    </div>
			                    <h5 class="card-title">${receptionist.employee.user.fullName}</h5>
			                    <h6>Số điện thoại: ${receptionist.employee.user.phone}</h6>
			                    <h6>Địa chỉ: ${receptionist.employee.user.address}</h6>
			                    <h6>Nơi làm việc: ${receptionist.employee.location.nameLocation}</h6>
			                </div>
			            </div>
			        </div>
			    </c:forEach>
			</div>
		</section>

	</main>
	<!-- End #main -->
	<!-- ======= JS ======= -->
	<jsp:include page="../layout/jsLink.jsp" />

	<jsp:include page="../layout/footer.jsp" />
</body>

</html>
