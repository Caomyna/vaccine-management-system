<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Hoàn Thành Đăng Ký Tiêm Chủng</title>
    <jsp:include page="layout/cssLink.jsp" />

</head>
<body>
<!-- ======= Header ======= -->
<jsp:include page="layout/header.jsp" />
<p>${message}</p>
<main class="container" style="margin-top: 100px">
    <div class="card">
        <div class="card-body mx-4">
            <div class="container">
                <p class="my-3" style="font-size: 30px; text-align: center; text-transform: uppercase; color: red">Bạn đã hủy đăng ký tiểm chủng</p>
            </div>
        </div>
    </div>
</main>

<jsp:include page="layout/jsLink.jsp" />
</body>
</html>