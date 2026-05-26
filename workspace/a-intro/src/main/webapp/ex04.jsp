<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<form action="ex04" method="post" name="regionForm">
	<input type="text" name="region" placeholder="지역을 입력하세요">
	<button>전송</button>
	</form>
</body>
<script>
	const region = regionForm.region;
	const button = region.nextElementSibling;
	const tempBorder = region.style.border;
	const check = false;
	
	region.addEventListener("blur", (e) => {
		if(!e.target.value){
			e.target.style.border = "4px solid red";
			check = false;
			return;
		}
		
		e.target.style.border = tempBorder;
		check = true;
		
	});

	
	button.addEventListener("click", (e) => {
		if(check){
			regionForm.submit();
		}
	});
	
	
</script>
</html>