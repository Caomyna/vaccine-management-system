<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8" />
    <title>Vacxin System - Đà Nẵng</title>
    <!-- ======= CSS và Bootstrap ======= -->
    <jsp:include page="./layout/cssLink.jsp" />
</head>

<body>
    <!-- ======= Header ======= -->
    <jsp:include page="layout/header.jsp" />

    <!-- ======= Lịch sử tiêm ======= -->
    <section>
        
    	<div class="row justify-content-center">
                
	        <!-- Heading -->
	        <div class="text-center">
	            <h2 class="section-title">Lịch sử tiêm</h2>
	        </div>
	
	        <!-- Table -->
	        <div class="table-responsive">
	            <table class="table table-bordered align-middle bg-white">
	                <thead class="table-light text-center">
	                    <tr>
	                        <th>#</th>
	                        <th>Ngày Tiêm Chủng</th>
	                        <th>Bác Sĩ</th>
	                        <th>Địa điểm</th>
	                        <th>Bệnh nhân</th>
	                        <th>Vacxin</th>
	                        <th>Status</th>
	                        <th>Hủy lịch</th>
	                    </tr>
	                </thead>
	                <tbody>
	                    <c:set var="counter" value="1" />
	                    <c:forEach var="schedule" items="${schedules}">
	                        <tr>
	                            <!-- Số tự động -->
	                            <td>${counter}</td>
	
	                            <td><b>${schedule.vaccinationDate}</b><br>${schedule.vaccinationTime}</td>
	                            <td>${schedule.doctor.employee.user.fullName}</td>
	                            <td>${schedule.location.nameLocation}</td>
	                            <td>${schedule.patient.user.fullName}</td>
	                            <td>${schedule.vaccine.name}</td>
	                            <td>
	                                <span class="badge 
	                                    ${schedule.status == 'COMPLETED' ? 'bg-success' :
	                                    schedule.status == 'LATE' ? 'bg-danger' :
	                                    schedule.status == 'NOT_DUE' ? 'bg-warning' : 'bg-secondary'}">
	                                    ${schedule.status}
	                                </span>
	                            </td>
	
	                            <td>
	                                <c:if test="${schedule.status == 'NOT_DUE'}">
	                                    <form action="${pageContext.request.contextPath}/lichsutiem/cancel" method="post" style="display:inline;">
	                                        <input type="hidden" name="scheduleId" value="${schedule.id}" />
	                                        <button type="submit" class="btn btn-secondary btn-sm">Hủy lịch</button>
	                                    </form>
	                                </c:if>
	                            </td>
	                        </tr>
	                        <c:set var="counter" value="${counter + 1}" />
	                    </c:forEach>
	                </tbody>
	            </table>
	        </div>
	    </div>
    </section>

    <!-- ======= Footer ======= -->
    <jsp:include page="./layout/footer.jsp" />

    <!-- ======= JS ======= -->
    <jsp:include page="./layout/jsLink.jsp" />
</body>

</html>