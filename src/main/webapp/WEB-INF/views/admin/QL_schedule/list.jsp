<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
    .section-card {
        padding: 1rem 0;
    }

    .card-header {
        font-size: 1.2rem;
        font-weight: 600;
    }

    .card {
        border-radius: 10px;
    }
    
    .card-body {
        padding: 0px;
        max-height: 500px; /* Chiều cao tối đa trước khi scroll */
    	overflow-y: auto;  /* Bật scroll dọc */
    	overflow-x: auto;
    }
    
    .table th{
    background-color: #EBF6FF;
    }

    .table th, .table td {
        vertical-align: middle;
        text-align: center;
    }

    .table-hover tbody tr:hover {
        background-color: rgba(0,0,0,0.05);
    }

    @media (max-width: 768px) {
        .table {
            font-size: 0.9rem;
        }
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
			<h1>Quản lý tiêm chủng</h1>
		</div>
					    
		<!-- Tabs navigation -->
		<ul class="nav nav-tabs mb-3" id="scheduleTabs" role="tablist">
  			<li class="nav-item" role="presentation">
    			<button class="nav-link active" id="all-tab" data-bs-toggle="tab" data-bs-target="#allSchedulesTab" type="button" role="tab">Danh sách lịch tiêm</button>
			</li>
			<li class="nav-item" role="presentation">
    			<button class="nav-link" id="no-doctor-tab" data-bs-toggle="tab" data-bs-target="#noDoctorTab" type="button" role="tab">Lịch chưa có bác sĩ tiếp nhận</button>
  			</li>
  			<li class="nav-item" role="presentation">
    			<button class="nav-link" id="today-tab" data-bs-toggle="tab" data-bs-target="#todayTab" type="button" role="tab">Lịch tiêm chủng hôm nay</button>
  			</li>
		</ul>

	<!-- Tabs content -->
		<div class="tab-content" id="scheduleTabsContent">

			<!-- Danh sách lịch tiêm -->
			<div class="tab-pane fade show active" id="allSchedulesTab"
				role="tabpanel">

				<section class="col">
					<!-- Tìm kiếm -->
					<div class="mb-4">
						<div class="card-body" style="background-color: #F6F9FF;">
							<form action="<c:url value='/admin/schedules/search'/>"
								method="get" class="row g-3 align-items-end">

								<!-- Bác sĩ -->
								<div class="col-md-3">
									<label for="doctorSearch" class="form-label">Bác sĩ</label> <input
										type="text" class="form-control" id="doctorSearch"
										name="doctorSearch" placeholder="Nhập tên hoặc ID">
								</div>

								<!-- Bệnh nhân -->
								<div class="col-md-3">
									<label for="patientSearch" class="form-label">Bệnh nhân</label>
									<input type="text" class="form-control" id="patientSearch"
										name="patientSearch" placeholder="Nhập tên hoặc ID">
								</div>

								<!-- Ngày tiêm -->
								<div class="col-md-2">
									<label for="dateSearch" class="form-label">Ngày</label> <input
										type="date" class="form-control" id="dateSearch"
										name="dateSearch">
								</div>

								<!-- Vaccine -->
								<div class="col-md-2">
									<label for="vaccineSearch" class="form-label">Vaccine</label> <select
										class="form-select" id="vaccineSearch" name="vaccineSearch">
										<option value="">Tất cả</option>
										<c:forEach var="v" items="${vaccines}">
											<option value="${v.id}">${v.name}</option>
										</c:forEach>
									</select>
								</div>

								<!-- Trạng thái -->
								<div class="col-md-2">
									<label for="statusSearch" class="form-label">Trạng thái</label>
									<select class="form-select" id="statusSearch"
										name="statusSearch">
										<option value="">Tất cả</option>
										<option value="COMPLETED">Đã tiêm</option>
										<option value="NOT_DUE">Chưa tới lịch hẹn</option>
										<option value="CANCELLED">Hủy tiêm</option>
										<option value="LATE">Trễ hẹn</option>
									</select>
								</div>

								<div class="col-12 text-end">
									<button type="submit" class="btn btn-primary mt-2">Tìm
										kiếm</button>
								</div>
							</form>
						</div>
					</div>

					<!-- Danh sách tiêm chủng -->
					<div class="card">
						<h5 class="card-header text-white bg-primary">Danh sách lịch tiêm chủng</h5>
						<div class="card-body table-responsive scrollable-y"
							style="max-height: 500px;">
							<table class="table table-striped table-bordered table-hover">
								<thead class="table-light">
									<tr>
										<th class="text-center">#</th>
										<th class="text-center">Bác sĩ</th>
										<th class="text-center">Mã bệnh nhân</th>
										<th class="text-center">Tên bệnh nhân</th>
										<th class="text-center">Ngày tiêm</th>
										<th class="text-center">Giờ tiêm</th>
										<th class="text-center">Vaccine</th>
										<th class="text-center">Địa điểm tiêm</th>
										<th class="text-center">Trạng thái</th>
										<th class="text-center">Hành động</th>
									</tr>
								</thead>
								<tbody>
									<c:set var="count" value="0" />
									<c:forEach var="schedule" items="${allSchedules}">
										<tr>
											<td class="text-center"><c:out value="${count + 1}" /></td>
											<td class="text-center">${schedule.doctor.employee.user.fullName}</td>
											<td class="text-center">${schedule.patient.idCard}</td>
											<td class="text-center">${schedule.patient.user.fullName}</td>
											<td class="text-center">${schedule.vaccinationDate}</td>
											<td class="text-center">${schedule.vaccinationTime}</td>
											<td class="text-center">${schedule.vaccine.name}</td>
											<td class="text-center">${schedule.location.nameLocation}</td>
											<td class="text-center"><c:choose>
													<c:when test="${schedule.status == 'COMPLETED'}">
														<i class="fas fa-check-circle text-success"
															title="Đã tiêm"></i> Đã tiêm
			                                    </c:when>
													<c:when test="${schedule.status == 'NOT_DUE'}">
														<i class="fas fa-calendar-times text-warning"
															title="Chưa tới lịch hẹn"></i> Chưa tới lịch hẹn
			                                    </c:when>
													<c:when test="${schedule.status == 'CANCELLED'}">
														<i class="fas fa-times-circle text-danger"
															title="Hủy tiêm"></i> Hủy tiêm
			                                    </c:when>
													<c:when test="${schedule.status == 'LATE'}">
														<i class="fas fa-clock text-secondary" title="Trễ hẹn"></i> Trễ hẹn
			                                    </c:when>
												</c:choose></td>
											<td class="text-center">
												<div class="d-flex gap-2 justify-content-center">
													<a class="btn btn-success btn-sm"
														href="<c:url value='/admin/schedules/view/${schedule.id}'/>"
														title="Xem"> <i class="fas fa-eye"></i>
													</a> <a class="btn btn-warning btn-sm text-white"
														href="<c:url value='/admin/schedules/edit/${schedule.id}'/>"
														title="Sửa"> <i class="fas fa-edit"></i>
													</a>
													<form
														action="<c:url value='/admin/schedules/delete/${schedule.id}'/>"
														method="post" style="display: inline;">
														<button type="submit" class="btn btn-danger btn-sm"
															title="Xóa">
															<i class="fas fa-trash-alt"></i>
														</button>
													</form>
												</div>
											</td>
										</tr>
										<c:set var="count" value="${count + 1}" />
									</c:forEach>
								</tbody>
							</table>
						</div>
					</div>
				</section>
			</div>

			<!-- Lịch tiêm chưa có bác sĩ -->
			<div class="tab-pane fade" id="noDoctorTab" role="tabpanel">
				<section class="section-card">
					<div class="card shadow-sm mb-4">
						<h5 class="card-header text-white bg-primary">Lịch tiêm chưa có bác sĩ tiếp nhận</h5>
						<div class="card-body">
							<c:if test="${not empty schedulesWithoutDoctor}">
								<table class="table table-striped table-bordered">
									<thead>
										<tr>
											<th class="text-center">STT</th>
											<th class="text-center">Mã bệnh nhân</th>
											<th class="text-center">Tên bệnh nhân</th>
											<th class="text-center">Tên bác sĩ</th>
											<th class="text-center">Ngày tiêm</th>
											<th class="text-center">Giờ tiêm</th>
											<th class="text-center">Vaccine</th>
											<th class="text-center">Địa điểm tiêm</th>
											<!-- <th class="text-center">Tên Receptionist</th> -->
											<th class="text-center"></th>
											<th></th>
										</tr>
									</thead>
									<tbody>
										<c:forEach var="item" items="${schedulesWithoutDoctor}"
											varStatus="status">
											<tr>
												<td class="text-center">${status.index + 1}</td>
												<td class="text-center">${item[0].patient.idCard}</td>
												<td class="text-center">${item[0].patient.user.fullName}</td>
												<td class="text-center">${item[0].doctor != null ? item[0].doctor.employee.user.fullName : 'Chưa có bác sĩ'}</td>
												<td class="text-center">${item[0].vaccinationDate}</td>
												<td class="text-center">${item[0].vaccinationTime}</td>
												<td class="text-center">${item[0].vaccine.name}</td>
												<td class="text-center">${item[0].location.nameLocation}</td>
												<%-- <td class="text-center">${item[1].receptionist.employee.user.fullName}</td> --%>
												<td class="text-center">
												<div class="d-flex gap-2 justify-content-center">
													<a class="btn btn-success btn-sm"
														href="<c:url value='/admin/schedules/view/${item[0].id}'/>"
														title="Xem"> <i class="fas fa-eye"></i>
													</a> <a class="btn btn-warning btn-sm text-white"
														href="<c:url value='/admin/schedules/edit/${item[0].id}'/>"
														title="Sửa"> <i class="fas fa-edit"></i>
													</a>
													<form
														action="<c:url value='/admin/schedules/delete/${item[0].id}'/>"
														method="post" style="display: inline;">
														<button type="submit" class="btn btn-danger btn-sm"
															title="Xóa">
															<i class="fas fa-trash-alt"></i>
														</button>
													</form>
												</div>
											</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</c:if>
							<c:if test="${empty schedulesWithoutDoctor}">
								<p>Không có lịch tiêm chưa có bác sĩ.</p>
							</c:if>
						</div>
					</div>
				</section>
			</div>

			<!-- Lịch tiêm hôm nay -->
			<div class="tab-pane fade" id="todayTab" role="tabpanel">
				<section class="section-card">
					<div class="card shadow-sm mb-4">
						<h5 class="card-header text-white bg-primary">Lịch tiêm chủng hôm nay</h5>
						<div class="card-body">
							<c:if test="${not empty todaySchedules}">
								<table class="table table-striped">
									<thead>
										<tr>
											<th class="text-center">STT</th>
											<th class="text-center">Bác sĩ</th>
											<th class="text-center">Mã bệnh nhân</th>
											<th class="text-center">Tên bệnh nhân</th>
											<th class="text-center">Ngày tiêm</th>
											<th class="text-center">Giờ tiêm</th>
											<th class="text-center">Vaccine</th>
											<th class="text-center">Địa điểm tiêm</th>
										</tr>
									</thead>
									<tbody>
										<c:set var="count" value="0" />
										<c:forEach var="schedule" items="${todaySchedules}">
											<tr>
												<td class="text-center"><c:out value="${count + 1}" /></td>
												<td class="text-center">${schedule.doctor.employee.user.fullName}</td>
												<td class="text-center">${schedule.patient.idCard}</td>
												<td class="text-center">${schedule.patient.user.fullName}</td>
												<td class="text-center">${schedule.vaccinationDate}</td>
												<td class="text-center">${schedule.vaccinationTime}</td>
												<td class="text-center">${schedule.vaccine.name}</td>
												<td class="text-center">${schedule.location.nameLocation}</td>
											</tr>
											<c:set var="count" value="${count + 1}" />
										</c:forEach>
									</tbody>
								</table>
							</c:if>
							<c:if test="${empty todaySchedules}">
								<p>Không có lịch tiêm hôm nay.</p>
							</c:if>
						</div>
					</div>
				</section>
			</div>
		</div>
	</main>

	<!-- ======= JS ======= -->
	<jsp:include page="../layout/jsLink.jsp" />

	<jsp:include page="../layout/footer.jsp" />
</body>
</html>