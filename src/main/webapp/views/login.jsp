<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng nhập JPA</title>
</head>
<body>
    <h2>ĐĂNG NHẬP HỆ THỐNG JPA</h2>
    <c:if test="${not empty alert}">
        <p style="color: red;">${alert}</p>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">
        Tài khoản: <input type="text" name="username" required><br><br>
        Mật khẩu: <input type="password" name="password" required><br><br>
        <input type="checkbox" name="remember"> Nhớ mật khẩu (Cookie)<br><br>
        <input type="submit" value="Đăng nhập"><br><br>
        <a href="${pageContext.request.contextPath}/register">Chưa có tài khoản? Đăng ký ngay</a>
    </form>
</body>
</html>