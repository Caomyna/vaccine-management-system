<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top py-0">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand d-flex align-items-center" href="/vacxin-system/home">
            <img src="<c:url value='/resources/assets/images/logo.png' />" alt="Vacxin Logo" width="90" class="me-2">
            <!-- <span class="fw-bold text-primary d-none d-md-inline"></span> -->
        </a>

        <!-- Toggle button (mobile) -->
        <button class="navbar-toggler" type="button" data-bs-toggle="offcanvas" data-bs-target="#mainNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Menu -->
        <div class="offcanvas offcanvas-end" tabindex="-1" id="mainNavbar">
            <div class="offcanvas-header">
                <h5 class="offcanvas-title">Menu</h5>
                <button type="button" class="btn-close" data-bs-dismiss="offcanvas"></button>
            </div>
            <div class="offcanvas-body">
                <ul class="navbar-nav ms-auto align-items-lg-center gap-3">
                    <li class="nav-item">
                        <a class="nav-link" href="/vacxin-system/home">Trang chủ</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/vacxin-system/introduce">Giới thiệu</a>
                    </li>
                    <!-- <li class="nav-item">
                        <a class="nav-link" href="/vacxin-system/news">Tin tức</a>
                    </li> -->
                    <li class="nav-item">
                        <a class="nav-link" href="/vacxin-system/price_list">Bảng giá</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/vacxin-system/camnang">Cẩm nang</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/vacxin-system/contact">Liên hệ</a>
                    </li>

                    <!-- Nút Kho vắc xin -->
                    <li class="nav-item">
                        <a href="/vacxin-system/store" class="btn btn-primary">
                            <i class="fas fa-warehouse me-2"></i> Kho vắc xin
                        </a>
                    </li>

                    <!-- Nút Vị trí -->
                    <li class="nav-item">
                        <a href="/vacxin-system/location" class="btn btn-outline-secondary">
                            <i class="feather-icon icon-map-pin me-2"></i> Nơi tiêm
                        </a>
                    </li>

                    <!-- User -->
                    <c:choose>
                        <c:when test="${not empty sessionScope.username}">
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle d-flex align-items-center" href="#" id="userMenu" role="button" data-bs-toggle="dropdown">
                                    <i class="feather-icon icon-user me-1"></i> ${sessionScope.username}
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end">
                                    <li><a class="dropdown-item" href="/vacxin-system/profile">Hồ sơ</a></li>
                                    <li><a class="dropdown-item" href="/vacxin-system/lichsutiem">Lịch sử tiêm</a></li>
                                    <li>
									  <a class="dropdown-item gap-2" href="#" data-bs-toggle="offcanvas" data-bs-target="#notificationOffcanvas">
									    Thông báo 
									    <c:choose>
									        <c:when test="${not empty userNotifications}">
									            <span class="badge bg-danger"><c:out value="${fn:length(userNotifications)}"/></span>
									        </c:when>
									        <c:otherwise>
									            <span class="badge bg-danger">0</span>
									        </c:otherwise>
									    </c:choose>
									</a>
									</li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li>
                                        <form action="/vacxin-system/logout" method="post">
                                            <button class="dropdown-item" type="submit">Đăng xuất</button>
                                        </form>
                                    </li>
                                </ul>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item d-flex gap-2 mt-3 mt-lg-0">
                                <a class="btn btn-outline-primary" href="/vacxin-system/login">Login</a>
                               <!--  <a class="btn btn-primary" href="/vacxin-system/register">Register</a> -->
                            </li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </div>
</nav>

<!-- Offcanvas thông báo -->
<div class="offcanvas offcanvas-end" tabindex="-1" id="notificationOffcanvas">
  <div class="offcanvas-header">
    <h3>Thông báo</h3>
    <button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas"></button>
  </div>
  <div class="offcanvas-body">  
    <c:if test="${not empty userNotifications}">
      <ul class="list-group">
        <c:forEach var="n" items="${userNotifications}">
          <li class="list-group-item">${n.message}</li>
        </c:forEach>
      </ul>
    </c:if>
    <c:if test="${empty userNotifications}">
      <p>Không có thông báo</p>
    </c:if>
  </div>
</div>



<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<nav class="navbar navbar-light py-lg-5 pt-3 px-0 pb-0">
	<div class="container">
		<div class="row w-100 align-items-center g-3">
			<div class="col-md-2 col-lg-3">
				<a class="navbar-brand d-none d-lg-block" href="/vacxin-system/home">
					<img src="<c:url value='/resources/images/logo.png' />" width="80"
					alt="eCommerce HTML Template"> 
					<!-- <img src="https://cdn-icons-png.flaticon.com/512/1802/1802511.png" width="50"
					alt="eCommerce HTML Template"> -->
					
				</a>
			</div>
			<div class="col-md-6 col-lg-4 d-none d-lg-block">
				<form action="#" class="search-header">
					<div class="input-group">
						<input type="text" class="form-control border-end-0"
							placeholder="Tìm kiếm sản phẩm..."
							aria-label="Search for products.."
							aria-describedby="basic-addon2"> <span
							class="input-group-text bg-transparent" id="basic-addon2">
							<svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"
								viewBox="0 0 24 24" fill="none" stroke="currentColor"
								stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
								class="feather feather-search">
                    <circle cx="11" cy="11" r="8"></circle>
                    <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                  </svg>
						</span>
					</div>
				</form>
			</div>
			<div class="col-md-2 col-lg-3 d-none d-lg-block">
				<!-- Button trigger modal -->
				<a href="/vacxin-system/location"
					class="btn btn-outline-gray-400 text-muted"> <i
					class="feather-icon icon-map-pin me-2"></i>Vị trí nơi tiêm chủng
				</a>


			</div>

			<c:choose>
				<c:when test="${not empty sessionScope.username}">
					<div class="col-md-2 col-lg-1 text-end d-none d-lg-block">
						<div class="list-inline">
							<div class="list-inline-item">
								<div class="dropdown">
									<a data-bs-toggle="dropdown" aria-expanded="false"> <svg
											xmlns="http://www.w3.org/2000/svg" width="30" height="30"
											viewBox="0 0 24 24" fill="none" stroke="currentColor"
											stroke-width="2" stroke-linecap="round" 
											stroke-linejoin="round" class="feather feather-user">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                    <circle cx="12" cy="7" r="4"></circle>
                  </svg>
									</a>
									<ul class="dropdown-menu">

										<li><a class="dropdown-item"
											href="/vacxin-system/profile"><i class="bi bi-box-person"></i>Hồ sơ</a></li>
										<li>	
										<li><a class="dropdown-item"
											href="/vacxin-system/lichsutiem"><i class="bi bi-box-hospital"></i>Lịch sử tiêm</a></li>
										<li>
											<form action="/vacxin-system/logout" method="post">
												<button class="dropdown-item d-flex align-items-center"
													type="submit">Đăng xuất</button>
											</form>
										</li>
									</ul>
								</div>
							</div>
							

						</div>
					</div>
				</c:when>
				<c:otherwise>
					<div class="col-md-2 col-lg-2 d-flex">
						<a class="btn btn-primary mx-2" href="/vacxin-system/login">Login</a>
						<a class="btn btn-primary" href="/vacxin-system/register">Register</a>
					</div>
				</c:otherwise>
			</c:choose>
		</div>
	</div>
</nav>
 --%>