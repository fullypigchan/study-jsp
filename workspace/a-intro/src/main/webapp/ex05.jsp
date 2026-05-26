<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ex05</title>
<style>
.error{
	color:"red";
}
</style>
</head>
<body>
	<form action="ex05" method="post" name="form"> 
		<input type="text" name="id" placeholder="아이디 입력" >
		<input type="password" name="password" placeholder="비밀번호 입력" >
		<button>로그인</button>
	</form>
</body>
<p class = "error"><%=request.getAttribute("error") %></p>
</html>