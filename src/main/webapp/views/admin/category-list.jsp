<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quản lý Category JPA</title>
</head>
<body>
    <div style="background-color: #d4edda; padding: 10px; margin-bottom: 10px;">
        Xin chào Admin: <strong>${sessionScope.account.fullName}</strong> | 
        <a href="${pageContext.request.contextPath}/logout" style="color: red;">Đăng xuất</a>
    </div>

    <a href="<c:url value='/admin/category/add'/>">Add Category</a><br><hr>

    <table border="1" width="100%">
        <tr style="background-color: #f2f2f2;">
            <th>STT</th>
            <th>Images</th>
            <th>Category name</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        <c:forEach items="${listcate}" var="cate" varStatus="STT">
            <tr>
                <td align="center">${STT.index+1}</td>
                <c:choose>
                    <c:when test="${not empty cate.images && cate.images.startsWith('http')}">
                        <c:url value="${cate.images}" var="imgUrl"></c:url>
                    </c:when>
                    <c:otherwise>
                        <c:url value="/image?fname=${cate.images}" var="imgUrl"></c:url>
                    </c:otherwise>
                </c:choose>
                <td align="center"><img height="100" width="150" src="${imgUrl}" /></td>
                <td>${cate.categoryname}</td>
                <td align="center">
                    <c:choose>
                        <c:when test="${cate.status==1}">Hoạt động</c:when>
                        <c:otherwise>Khóa</c:otherwise>
                    </c:choose>
                </td>
                <td align="center">
                    <a href="<c:url value='/admin/category/edit?id=${cate.categoryid}'/>">Sửa</a> | 
                    <a href="<c:url value='/admin/category/delete?id=${cate.categoryid}'/>" onclick="return confirm('Bạn có chắc muốn xóa?')">Xóa</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>