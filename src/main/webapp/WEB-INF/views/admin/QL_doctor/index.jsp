<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="utf-8">
<meta content="width=device-width, initial-scale=1.0" name="viewport">
<title>Quản lý Doctor - Dashboard</title>
<jsp:include page="../layout/cssLink.jsp" />

</head>

<body>
	<jsp:include page="../layout/header.jsp" />
	<jsp:include page="../layout/sidebar.jsp" />

	<main id="main" class="main">

		<div
			class="pagetitle d-flex justify-content-between align-items-center mb-3">
			<h1>Danh sách Bác sĩ</h1>
			<a href="/vacxin-system/admin/doctor/add" class="btn btn-primary d-flex align-items-center">
			    <i class="bi bi-plus-lg"></i>
			    <span class="ms-1 d-none d-sm-inline">Thêm mới</span>
			</a>
		</div>

		<section class="section">
			<div class="row">

				<div class="card">
					<div class="card-body scrollable-y">						
						<form action="/vacxin-system/admin/doctor" method="get" class="mb-4 mt-4">
						  <div class="input-group">
						    <input type="text" class="form-control" name="search"
						           placeholder="Tìm kiếm theo ID hoặc tên bác sĩ..."
						           value="${param.search}" aria-label="Tìm kiếm bác sĩ" aria-describedby="button-search">
						    <button class="btn btn-primary" type="submit" id="button-search">
						      <i class="bi bi-search"></i>
						    </button>
						  </div>
						</form>

						<table class="table table-striped table-bordered">
							<thead>
								<tr>
									<th scope="col">ID</th>
									<th scope="col">Họ và tên</th>
									<th scope="col">SĐT</th>
									<th scope="col">Giới tính</th>
									<th scope="col">Ngày sinh</th>
									<th scope="col" class="shorten-text">Địa chỉ</th>
									<th scope="col">Khoa</th>
									<!-- <th scope="col" style="width: 100px;">Lương</th> -->
									<th scope="col">Số giấy phép</th>
									<th scope="col" class="shorten-text">Chuyên khoa</th>
									<!-- <th scope="col">Kinh nghiệm (năm)</th> -->
									<th scope="col">Sửa</th>
									<th scope="col">Xóa</th> 
								</tr>
							</thead>
							<tbody>
								<c:forEach var="doctor" items="${doctors}">
									<tr>
										<td>${doctor.employee.id}</td>
										<td>${doctor.employee.user.fullName}</td>
										<td>${doctor.employee.user.phone}</td>
										<td>${doctor.employee.user.gender}</td>
										<td>${doctor.employee.user.birthday}</td>
										<td>${doctor.employee.user.address}</td>
										<td>${doctor.employee.department}</td>
										<%-- <td>${doctor.employee.salary}</td> --%>
										<td>${doctor.licenseNumber}</td>
										<td>${doctor.specialization}</td>
										<%-- <td>${doctor.yearsOfExperience}</td> --%>
										<td class="text-center"><a
											href="/vacxin-system/admin/doctor/edit/${doctor.employee.id}"
											class="btn btn-success btn-sm"> <i
												class="bi bi-pencil-square"></i>
										</a></td>
										<td class="text-center">
											<form action="/vacxin-system/admin/doctor/delete"
												method="post" style="display: inline;">
												<input type="hidden" name="doctorId" value="${doctor.id}" />
												<button type="submit" class="btn btn-danger btn-sm"
													onclick="return confirm('Bạn chắc chắn muốn xóa bác sĩ này?');">
													<i class="bi bi-trash"></i>
												</button>
											</form>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>

					</div>
				</div>
			</div>
		</section>

	</main>

	<jsp:include page="../layout/jsLink.jsp" />
	<jsp:include page="../layout/footer.jsp" />
</body>
</html>
