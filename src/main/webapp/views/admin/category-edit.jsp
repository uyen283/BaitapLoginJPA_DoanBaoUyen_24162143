<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Chỉnh sửa Category JPA</title>
</head>
<body>
    <h2>Chỉnh Sửa Danh Mục</h2>
    <form action="<c:url value="/admin/category/update"/>" method="post" enctype="multipart/form-data">
        <input type="hidden" name="categoryid" value="${cate.categoryid}">

        <label>Category name:</label><br>
        <input type="text" id="categoryname" name="categoryname" value="${cate.categoryname}"><br><br>

        <label>Link images (URL):</label><br>
        <input type="text" id="images" name="images" value="${cate.images}"><br><br>

        <c:choose>
            <c:when test="${not empty cate.images && cate.images.startsWith('http')}">
                <c:url value="${cate.images}" var="imgUrl"></c:url>
            </c:when>
            <c:otherwise>
                <c:url value="/image?fname=${cate.images}" var="imgUrl"></c:url>
            </c:otherwise>
        </c:choose>
        <img height="100" width="150" src="${imgUrl}" /><br><br>

        <label>Upload images mới (nếu muốn thay):</label><br>
        <input type="file" id="images1" name="images1"><br><br>

        <label>Status:</label><br>
        <input type="radio" id="ston" name="status" value="1" ${cate.status==1 ? 'checked' : ''}> <label>Hoạt động</label><br>
        <input type="radio" id="stoff" name="status" value="0" ${cate.status!=1 ? 'checked' : ''}> <label>Khóa</label><br><br>

        <input type="submit" value="Update">
    </form>
</body>
