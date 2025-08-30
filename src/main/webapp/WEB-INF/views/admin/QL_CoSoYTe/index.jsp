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
</head>

<body>
	<!-- ======= Header ======= -->
	<jsp:include page="../layout/header.jsp" />

	<!-- ======= SideBar ======= -->
	<jsp:include page="../layout/sidebar.jsp" />

	<main id="main" class="main">

		<div
			class="pagetitle d-flex flex-column flex-md-row justify-content-between align-items-md-center align-items-start gap-2">
			<div>
				<h1 class="mb-1">Quản lý Cơ sở y tế</h1>
				<nav>
					<ol class="breadcrumb">
						<li class="breadcrumb-item"><a href="index.html">Home</a></li>
						<li class="breadcrumb-item">Pages</li>
						<li class="breadcrumb-item active">Vaccine Locations</li>
					</ol>
				</nav>
			</div>
			<div>
				<a href="/vacxin-system/admin/qlvaccinelocation/add" class="btn btn-primary d-flex align-items-center">
			    <i class="bi bi-plus-lg"></i>
			    <span class="ms-1 d-none d-sm-inline">Thêm mới</span>
			</a>
			</div>
		</div>
		<section class="section">
			<div class="row">
				<div class="card" >
					<div class="card-body scrollable-y">
					
						<!-- Form tìm kiếm chỉ theo Name Location -->
						<form action="/vacxin-system/admin/qlvaccinelocation/" method="get" class="row mb-4 mt-4">
						  <div class="input-group">
						    <input type="text" class="form-control" name="nameLocation"
						           placeholder="Tìm kiếm theo tên cơ sở y tế..."
						           value="${param.nameLocation}" aria-describedby="button-search">
						    <button class="btn btn-primary" type="submit" id="button-search">
						      <i class="bi bi-search"></i>
						    </button>
						  </div>
						</form>

						<table class="table table-striped table-bordered">
							<thead>
								<tr>
									<th scope="col">STT</th>
									<th scope="col">Tên trung tâm</th>
									<th scope="col">Hình ảnh</th>
									<th scope="col">Địa chỉ</th>
									<th scope="col">SĐT</th>
									<th scope="col">Email</th>
									<th scope="col">Website</th>
									<!-- <th scope="col">Fanpage</th> -->
									<th scope="col">Giờ làm việc</th>
									<th scope="col">Sửa</th>
									<th scope="col">Xóa</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="location" items="${listVaccineLocation}"
									varStatus="status">

									<tr>
										<th scope="row">${status.index + 1}</th>
										<td>${location.nameLocation}</td>
										<td><img src="${location.imageLink}" width="90px" /></td>
										<td>${location.address}</td>
										<td>${location.phone}</td>
										<td class="shorten-text">${location.email}</td>
										<td class="shorten-text">${location.website}</td>
										<%-- <td class="shorten-text">${location.fanpage}</td> --%>
										<td>${location.openingHours}-${location.closingHours}</td>

										<td class="text-center"><a
											href="/vacxin-system/admin/qlvaccinelocation/edit/${location.id}"
											class="btn btn-success btn-sm"> <i
												class="bi bi-pencil-square"></i>
										</a></td>

										<td class="text-center">
											<!-- Form to delete location -->
											<form action="/vacxin-system/admin/qlvaccinelocation/delete"
												method="post" style="display: inline;">
												<input type="hidden" name="locationId"
													value="${location.id}" />
												<button type="submit" class="btn btn-danger btn-sm"
													onclick="return confirm('Are you sure you want to delete this location?');">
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
	<!-- ======= JS ======= -->
	<jsp:include page="../layout/jsLink.jsp" />

	<jsp:include page="../layout/footer.jsp" />
</body>

</html>
