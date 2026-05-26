<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
String fruitName = request.getParameter("fruitName");
String fruitPrice = request.getParameter("fruitPrice");
%>
<h1> <%=fruitName%>는(은) <%=fruitPrice%>원 입니다. </h1>
</body>
</html>