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
				<h1 class="mb-1">Quản lý người dùng</h1>
				<nav>
					<ol class="breadcrumb mb-0">
						<li class="breadcrumb-item"><a href="index.html">Home</a></li>
						<li class="breadcrumb-item">Pages</li>
						<li class="breadcrumb-item active">Users</li>
					</ol>
				</nav>
			</div>
			<div>				
				<a href="/vacxin-system/admin/qluser/add"" class="btn btn-primary d-flex align-items-center">
				    <i class="bi bi-plus-lg"></i>
				    <span class="ms-1 d-none d-sm-inline">Thêm mới</span>
				</a>
			</div>
		</div>


		<section class="section">
			<div class="row">

				<div class="card">
					<div class="card-body scrollable-y">
						<!-- Form tìm kiếm chỉ theo Username -->
						<form action="/vacxin-system/admin/qluser/" method="get" class="mb-4 mt-4">
						  <div class="input-group">
						    <input type="text" class="form-control" name="username"
						           placeholder="Tìm kiếm theo username..."
						           value="${param.username}" aria-label="Tìm kiếm người dùng" aria-describedby="button-search">
						    <button class="btn btn-primary" type="submit" id="button-search">
						      <i class="bi bi-search"></i>
						    </button>
						  </div>
						</form>

						<table class="table table-striped table-bordered">
							<thead>
								<tr>
									<th scope="col">#</th>
									<th scope="col" style="width: 250px">Username</th>
									<th scope="col">Phone</th>
									<th scope="col">Email</th>
									<th scope="col">Birthday</th>
									<th scope="col">Address</th>
									<th scope="col">ROLE</th>
									<th scope="col">Edit</th>
									<th scope="col">Delete</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="user" items="${listUser}" varStatus="status">
									<tr>
										<th scope="row">${status.index + 1}</th>
										<td>${user.username}</td>
										<td>${user.phone}</td>
										<td>${user.email}</td>
										<td>${user.birthday}</td>
										<td>${user.address}</td>
										<td>${user.role.value}</td>

										<td class="text-center"><a
											href="/vacxin-system/admin/qluser/edit/${user.id}"
											class="btn btn-success btn-sm"> <i
												class="bi bi-pencil-square"></i>
										</a></td>

										<td class="text-center">
											<!-- Form to delete user -->
											<form action="/vacxin-system/admin/qluser/delete"
												method="post" style="display: inline;">
												<input type="hidden" name="userId" value="${user.id}" />
												<button type="submit" class="btn btn-danger btn-sm"
													onclick="return confirm('Are you sure you want to delete this user?');">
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