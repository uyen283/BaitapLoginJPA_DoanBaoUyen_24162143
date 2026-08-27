<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng ký tài khoản</title>
</head>
<body>
    <h2>ĐĂNG KÝ TÀI KHOẢN MỚI</h2>
    <c:if test="${not empty alert}">
        <p style="color: red;">${alert}</p>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="post">
        Tài khoản: <input type="text" name="username" required><br><br>
        Mật khẩu: <input type="password" name="password" required><br><br>
        Họ và tên: <input type="text" name="fullname" required><br><br>
        Email: <input type="email" name="email" required><br><br>
        Số điện thoại: <input type="text" name="phone"><br><br>
        <input type="submit" value="Đăng ký"><br><br>
        <a href="${pageContext.request.contextPath}/login">Đã có tài khoản? Đăng nhập ngay</a>
    </form>
</body>
</html>