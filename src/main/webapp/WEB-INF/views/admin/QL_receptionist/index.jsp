<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <title>Vaccine System</title>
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

        <div class="pagetitle d-flex justify-content-between align-items-center mb-3">
            <h1>Danh sách Nhân viên tiếp nhận lịch tiêm</h1>
     		<a href="/vacxin-system/admin/receptionist/add" class="btn btn-primary d-flex align-items-center">
			    <i class="bi bi-plus-lg"></i>
			    <span class="ms-1 d-none d-sm-inline">Thêm mới</span>
			</a>			
        </div>

        <section class="section">
            <div class="row">

                <div class="card">
                    <div class="card-body scrollable-y">
                    
                    <!-- Search Form -->
						<form action="/vacxin-system/admin/receptionist" method="get" class="row mb-4 mt-4">
						  <div class="input-group">
						    <input type="text" class="form-control" name="search"
						           placeholder="Tìm kiếm theo ID hoặc tên..."
						           value="${param.search}" aria-describedby="button-search">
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
                                    <th scope="col">Địa chỉ</th>
                                    <th scope="col">Khoa</th>
                                   <!--  <th scope="col">Salary</th> -->
                                    <th scope="col">Ca làm</th>
                                    <th scope="col">Ngôn ngữ</th>
                                    <th scope="col">Sửa</th>
                                    <th scope="col">Xóa</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="receptionist" items="${receptionists}">
                                    <tr>
                                        <th scope="row">${receptionist.employee.id}</th>
                                        <td>${receptionist.employee.user.fullName}</td>
                                        <td>${receptionist.employee.user.phone}</td>
                                        <td>${receptionist.employee.user.gender}</td>
                                        <td>${receptionist.employee.user.birthday}</td>
                                        <td>${receptionist.employee.user.address}</td>
                                        <td>${receptionist.employee.department}</td>
                                        <%-- <td>${receptionist.employee.salary}</td> --%>
                                        <td>${receptionist.shift}</td>
                                        <td>${receptionist.languagesSpoken}</td>
                                        <td class="text-center">
                                            <a href="/vacxin-system/admin/receptionist/edit/${receptionist.employee.id}" class="btn btn-success btn-sm">
                                                <i class="bi bi-pencil-square"></i>
                                            </a>
                                        </td>
                                        <td class="text-center">
                                            <form action="/vacxin-system/admin/receptionist/delete" method="post" style="display:inline;">
                                                <input type="hidden" name="receptionistId" value="${receptionist.id}" />
                                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this receptionist?');">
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
