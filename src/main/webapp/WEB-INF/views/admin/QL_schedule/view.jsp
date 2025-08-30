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

        <div class="pagetitle">
			<h1>Quản lý tiêm chủng</h1>
		</div>

        <section class="section">
            <div class="row justify-content-center w-100">
                <div class="col-lg">
                    <div class="card shadow-sm border-0">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0">Chi tiết lịch tiêm chủng</h5>
                        </div>
                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Bác sĩ:</strong></p>
                                    <p>${schedule.doctor.employee.user.fullName}</p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Bệnh nhân:</strong></p>
                                    <p>${schedule.patient.user.fullName}</p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Ngày tiêm:</strong></p>
                                    <p>${schedule.vaccinationDate}</p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Giờ tiêm:</strong></p>
                                    <p>${schedule.vaccinationTime}</p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Vaccine:</strong></p>
                                    <p>${schedule.vaccine.name}</p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Địa điểm tiêm:</strong></p>
                                    <p>${schedule.location.nameLocation}</p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Trạng thái:</strong></p>
                                    <c:choose>
                                        <c:when test="${schedule.status == 'NOT_DUE'}">
                                            <span class="badge bg-secondary">Chưa tới lịch hẹn</span>
                                        </c:when>
                                        <c:when test="${schedule.status == 'COMPLETED'}">
                                            <span class="badge bg-success">Đã tiêm</span>
                                        </c:when>
                                        <c:when test="${schedule.status == 'CANCELLED'}">
                                            <span class="badge bg-danger">Hủy tiêm</span>
                                        </c:when>
                                        <c:when test="${schedule.status == 'LATE'}">
                                            <span class="badge bg-warning text-dark">Trễ hẹn</span>
                                        </c:when>
                                    </c:choose>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Nhân viên tiếp nhận lịch tiêm:</strong></p>
                                    <p>${schedule.receptionist.employee.user.fullName}</p>
                                </div>
                            </div>

                            <hr>

                            <div class="d-flex justify-content-end gap-2">
                                <a class="btn btn-warning"
                                   href="<c:url value='/admin/schedules/edit/${schedule.id}'/>">
                                    <i class="bi bi-pencil-square"></i> Sửa
                                </a>
                                <form action="<c:url value='/admin/schedules/delete/${schedule.id}'/>" method="post" onsubmit="return confirm('Bạn có chắc chắn muốn xóa lịch này?');">
                                    <button type="submit" class="btn btn-danger">
                                        <i class="bi bi-trash"></i> Xóa
                                    </button>
                                </form>
                                <a class="btn btn-secondary"
                                   href="<c:url value='/admin/schedules'/>">
                                    <i class="bi bi-arrow-left"></i> Quay lại danh sách
                                </a>
                            </div>
                        </div>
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