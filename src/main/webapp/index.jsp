<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Tự động chuyển hướng về trang /login khi vào trang gốc
    response.sendRedirect(request.getContextPath() + "/login");
%>