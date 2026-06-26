<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>step-3.jsp Area</h1>
	
	<!-- EL 방식은 내부적으로 형변환을 해서 연산이 가능함. -->
	<h3>name : ${param.name}</h3>
	<h3>age : ${param.age+1}</h3>
	
	<!-- 스크립틀릿 방식으로 파라미터 받은 경우는 ? -->
	<%= request.getParameter("name") %>
	<%= Integer.parseInt(request.getParameter("age"))+1 %>
	
	<!-- c:choose : 다중조건 처리 -->
	<!-- param.age 값이 20 이상이면 성인, 15 이상이면 청소년, 8 이상이면 어린이, 나머지 유아 -->
	<c:choose>
		<c:when test="${param.age >= 20 }">
			<h3>${param.name }님은 ${param.age }세 성인입니다.</h3>
		</c:when>
		<c:when test="${param.age >= 15 }">
			<h3>${param.name }님은 ${param.age }세 청소년입니다.</h3>
		</c:when>
		<c:when test="${param.age >= 8 }">
			<h3>${param.name }님은 ${param.age }세 어린이입니다.</h3>
		</c:when>
		<c:otherwise>
			<h3>${param.name }님은 ${param.age }세 유아입니다.</h3>
		</c:otherwise>
	</c:choose>
	
	<hr />
	
	<!-- POST 방식으로 전송 -->
	<form action="step-4.jsp" method="post">
		이름 : <input type="text" name="name" />
		나이 : <input type="text" name="age" />
		<button type="submit">전송</button>
	</form>
	
</body>
</html>