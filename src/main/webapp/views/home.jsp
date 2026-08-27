<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Trang Chủ - JPA</title>
</head>
<body>
    <h2>XIN CHÀO NGƯỜI DÙNG</h2>
    <p>Chào mừng <strong>${sessionScope.account.fullName}</strong> đến với hệ thống!</p>
    <a href="${pageContext.request.contextPath}/logout" style="color: red;">Đăng xuất</a>
</body>
</html>