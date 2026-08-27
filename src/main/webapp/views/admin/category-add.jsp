<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Thêm Category JPA</title>
</head>
<body>
    <h2>Thêm Danh Mục Mới</h2>
    <form action="<c:url value="/admin/category/insert"/>" method="post" enctype="multipart/form-data">
        <label>Category name:</label><br>
        <input type="text" id="categoryname" name="categoryname" required><br><br>

        <label>Link images (URL):</label><br>
        <input type="text" id="images" name="images"><br><br>

        <label>Upload images từ máy:</label><br>
        <input type="file" id="images1" name="images1"><br><br>

        <label>Status:</label><br>
        <input type="radio" id="ston" name="status" value="1" checked> <label>Hoạt động</label><br>
        <input type="radio" id="stoff" name="status" value="0"> <label>Khóa</label><br><br>

        <input type="submit" value="Insert">
    </form>
</body>
</html>