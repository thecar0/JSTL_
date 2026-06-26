<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>step-2.jsp Area</h1>
	
	<h3>상품명 : ${param.name}</h3>
	<h3>원산지 : ${param.address}</h3>
	
	<!-- 스크립틀릿 방식으로 파라미터 전달받기 -->
	<%= request.getParameter("name") %>
	<%= request.getParameter("address") %>
	
	<hr />
	
	<!-- form tag 로 데이터 전송 -->
	<!-- form tag 로 데이터 전송 방식 : GET / POST -->
	<!-- GET = ?queryString 같은 방식으로 전송 -->
	<!-- POST : 보안이 필요한 자료 / 데이터 너무 길거나 Request 객체의 body 싸서 보냄 -->
	
	<form action="step-3.jsp" method="get">
		이름 : <input type="text" name="name" />
		나이 : <input type="text" name="age" />
		<button type="submit">전송</button>
	</form>
</body>
</html>