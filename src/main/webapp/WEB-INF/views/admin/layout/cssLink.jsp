<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style type="text/css">
/* =============================
   Search Form
   ============================= */
.search-form {
	width: 100%;
	margin-bottom: 15px; /* khoảng cách dưới form */
}

.search-form input {
	border: 1px solid rgba(1, 41, 112, 0.2);
	font-size: 14px;
	color: #012970;
	padding: 7px 10px; /* padding chuẩn, tránh quá lớn */
	border-radius: 3px;
	transition: 0.3s;
	width: 100%;
}

.search-form input:focus, .search-form input:hover {
	outline: none;
	box-shadow: 0 0 10px 0 rgba(1, 41, 112, 0.15);
	border-color: rgba(1, 41, 112, 0.3);
}

/* =============================
   Table
   ============================= */

/* Cố định layout cho table */
.table-fixed {
	table-layout: fixed; /* chữ trong td bị cắt nếu quá dài */
	width: 100%;
}

.table-fixed th, .table-fixed td {
	word-wrap: break-word;
	vertical-align: middle;
	
	/* white-space: nowrap; */ /* chữ không xuống dòng */
}

/* Dùng khi cần scroll dọc cho table */
.table-scroll {
	max-height: 500px;
	overflow-y: auto;
}

/* Scroll dọc */
.scrollable-y {
	max-height: 550px;
	overflow-y: auto;
}

/* Scroll dọc full màn hình */
.scrollable-y-full {
	max-height: calc(100vh - 250px);
	overflow-y: auto;
}

/* Scroll ngang */
.scrollable-x {
	overflow-x: auto;
	white-space: nowrap; /* giữ nội dung trên 1 dòng */
}

/* Scroll ngang full */
.scrollable-x-full {
	max-width: 100%;
	overflow-x: auto;
	white-space: nowrap;
}

/* Cột dài hiển thị ellipsis */
.shorten-text {
	text-align: left;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
	max-width: 150px; /* điều chỉnh theo cột */
}

/* =============================
   Scrollbar đẹp trên Webkit
   ============================= */
.scrollable-y::-webkit-scrollbar, .scrollable-x::-webkit-scrollbar {
	height: 8px; /* scrollbar ngang */
	width: 8px; /* scrollbar dọc */
}

.scrollable-y::-webkit-scrollbar-track, .scrollable-x::-webkit-scrollbar-track
	{
	background: #f1f1f1;
}

.scrollable-y::-webkit-scrollbar-thumb, .scrollable-x::-webkit-scrollbar-thumb
	{
	background: #888;
	border-radius: 4px;
}

.scrollable-y::-webkit-scrollbar-thumb:hover, .scrollable-x::-webkit-scrollbar-thumb:hover
	{
	background: #555;
}

.table th {
	background-color: #EBF6FF !important;
}

.table th, .table td {
	vertical-align: middle;
	text-align: center;
}

.table-hover tbody tr:hover {
	background-color: rgba(0, 0, 0, 0.05);
}

@media ( max-width : 768px) {
	.table {
		font-size: 0.9rem;
	}
}
</style>

<!-- <style type="text/css">
.search-form {
	width: 100%;
}

.search-form input {
	border: 0;
	font-size: 14px;
	color: #012970;
	border: 1px solid rgba(1, 41, 112, 0.2);
	padding: 7px 38px 7px 8px;
	border-radius: 3px;
	transition: 0.3s;
	width: 100%;
}

.search-form input:focus, .search-form input:hover {
	outline: none;
	box-shadow: 0 0 10px 0 rgba(1, 41, 112, 0.15);
	border: 1px solid rgba(1, 41, 112, 0.3);
}

.shorten-text {

	text-align: left; /* Align text to the left for specific columns */
	white-space: nowrap; /* Prevent text from wrapping */
	overflow: hidden;
	text-overflow: ellipsis; /* Add ellipsis (...) for overflowed text */
	max-width: 150px; /* Set a maximum width */
}

/*Table  */

/* Cố định layout để width theo % hoạt động chuẩn */
.table-fixed {
	table-layout: fixed;
	width: 100%;
}

.table-fixed th, .table-fixed td {
	word-wrap: break-word;
	vertical-align: middle;
	 white-space: nowrap;
}
/* Giới hạn chiều cao bảng để cuộn dọc */
.table-scroll {
	max-height: 500px;
	overflow-y: auto;
}

/* Scrollable content với thanh cuộn dọc */
.scrollable-y {
	max-height: 550px;
	overflow-y: auto;
}

/* Scroll theo chiều cao màn hình */
.scrollable-y-full {
	max-height: calc(100vh - 250px); /* trừ phần header/footer */
	overflow-y: auto;
}

/* Scrollable content với thanh cuộn ngang */
.scrollable-x {
	overflow-x: auto;
	white-space: nowrap; /* Giữ nội dung trên 1 dòng để cuộn ngang */
}

/* Scroll theo chiều rộng màn hình */
.scrollable-x-full {
	max-width: 100%;
	overflow-x: auto;
	white-space: nowrap;
}

/* Hiển thị scrollbar trên mọi trình duyệt */
.scrollable-y::-webkit-scrollbar, .scrollable-x::-webkit-scrollbar {
	height: 8px; /* Chiều cao cho scrollbar ngang */
	width: 8px; /* Chiều rộng cho scrollbar dọc */
}

.scrollable-y::-webkit-scrollbar-track, .scrollable-x::-webkit-scrollbar-track
	{
	background: #f1f1f1;
}

.scrollable-y::-webkit-scrollbar-thumb, .scrollable-x::-webkit-scrollbar-thumb
	{
	background: #888;
	border-radius: 4px;
}

.scrollable-y::-webkit-scrollbar-thumb:hover, .scrollable-x::-webkit-scrollbar-thumb:hover
	{
	background: #555;
}
</style>
 -->
<!-- Favicons -->
<link rel="icon" href="<c:url value="/resources/images/logo.png" />" />
<link rel="apple-touch-icon"
	href="<c:url value="/resources/images/logo.png" />" />

<!-- Google Fonts -->
<link href="https://fonts.gstatic.com" rel="preconnect">
<link
	href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i|Nunito:300,300i,400,400i,600,600i,700,700i|Poppins:300,300i,400,400i,500,500i,600,600i,700,700i"
	rel="stylesheet">

<!-- Vendor CSS Files -->
<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="<c:url value="/resources/admin/vendor/bootstrap/css/bootstrap.min.css" />" />
<link rel="stylesheet"
	href="<c:url value="/resources/admin/vendor/bootstrap-icons/bootstrap-icons.css" />" />

<!-- Template Main CSS File -->
<link rel="stylesheet"
	href="<c:url value="/resources/admin/css/style.css" />">
	