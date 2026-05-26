<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<form action="ex03" method="post" name="form">
	<input type="text" name="fruitName" placeholder="과일 이름">
	<input type="text" name="fruitPrice" placeholder="과일 가격">
	<button>전송</button>
	</form>
</body>
<script>
const fruitName = form.fruitName;
const fruitPrice = form.fruitPrice;
const button = fruitPrice.nextElementSibling;

const fruitNameregex = /^[가-힣]+$/;
const fruitPriceregex = /^[0-9]+$/;

button.addEventListener("click",(e)=>{
	 if (!fruitNameregex.test(fruitName.value)) {
		    alert("과일 이름은 한글만 입력해주세요.");
	 }
	  if (!fruitPriceregex.test(fruitPrice.value)) {
		    alert("과일 가격은 숫자만 입력해주세요.");
	  }
});
</script>
</html>