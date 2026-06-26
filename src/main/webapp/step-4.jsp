<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%request.setCharacterEncoding("UTF-8");%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>step-4.jsp Area</h1>
	
	<!-- post 로 전송하게 되면 한글 깨짐 -->
	<h3>name : ${param.name}</h3>
	<h3>age : ${param.age}</h3>
	
	<hr />
	
	<form action="step-5.jsp" method="get">
		<input type="checkbox" name="food" value="과자" />과자 <br />
		<input type="checkbox" name="food" value="사탕" />사탕 <br />
		<input type="checkbox" name="food" value="음료수" />음료수 <br />
		<input type="checkbox" name="food" value="물" />물 <br />
		<input type="checkbox" name="food" value="젤리" />젤리 <br />
		<input type="checkbox" name="food" value="껌" />껌 <br />
		<button type="submit">전송</button>
	</form>
	
</body>
</html>