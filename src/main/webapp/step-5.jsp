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
	<h1>step-5.jsp Area</h1>
	<h1>paramValues 로 데이터 받기</h1>

	<!-- 해당 값을 배열로 전송 -->
	<h3>
		음식 1 : ${paramValues.food[0] } <br />
		음식 2 : ${paramValues.food[1] } <br />
		음식 3 : ${paramValues.food[2] } <br />
		음식 4 : ${paramValues.food[3] } <br />
		음식 5 : ${paramValues.food[4] } <br />
	</h3>
	
	<hr />
	<!-- list 로 데이터를 받게 되면 c:forEach 를 사용하여 출력 -->
	<!-- items="list" var:변수 varStatus:index(0~), count(1~) -->
	<c:forEach items="${paramValues.food }" var="f" varStatus="i">
		<h3>음식 ${i.count } : ${f }</h3>		
	</c:forEach>
	
	<hr />
	<%
		String friends[] = {"삼겹살", "족발", "소주", "맥주", "사이다"};
		// java에서 controller => jsp 데이터 전송
		request.setAttribute("friends", friends);
	%>
	<c:forEach items="${friends}" var="f" varStatus="i">
		<h3>음식 ${i.count } : ${f }</h3>
	</c:forEach>
	
	<hr />
	<!-- 메뉴판을 체크박스 형태로 만들어서 post 로 step-6.jsp 에 전송 -> forEach로 받아서 출력 -->
	<form action="step-6.jsp" method="post">
		<input type="checkbox" name="menu" value="test1" />test1 <br />
		<input type="checkbox" name="menu" value="test2" />test2 <br />
		<input type="checkbox" name="menu" value="test3" />test3 <br />
		<input type="checkbox" name="menu" value="test4" />test4 <br />
		<input type="checkbox" name="menu" value="test5" />test5 <br />
		<input type="checkbox" name="menu" value="test6" />test6 <br />
		<input type="checkbox" name="menu" value="test7" />test7 <br />
		<button type="submit">전송</button>
	</form>
</body>
</html>