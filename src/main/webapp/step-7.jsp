<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="jstl_project.CarDTO"%>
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
	<h1>step-7.jsp Area</h1>
	
	<%
		CarDTO car1 = new CarDTO("1234","sonata",2000);
		request.setAttribute("car1", car1);
		
		CarDTO car2 = new CarDTO("5678","avante",1500);
		request.setAttribute("car2", car2);
	%>
	
	${car1 }
	
	<br />
	<!-- 객체명.멤버변수 => getter 를 호출해서 샤용 -->
	${car1.name } / ${car1.price }
	
	<hr />
	${car2 }
	
	<hr />
	<%
		List<CarDTO> list = new ArrayList<>();
		list.add(car1);
		list.add(car2);
		list.add(new CarDTO("9090","moning",800));
		list.add(new CarDTO("1212","granger",3000));
		list.add(new CarDTO("3434","lay",900));
		list.add(new CarDTO("5656","k5",1600));
		
		request.setAttribute("list", list);
	%>
	
	<c:forEach items="${list }" var="car">
		<h3> ${car.num } / ${car.name } = ${car.price } </h3>		
	</c:forEach>
	
	<!-- begin="시작" end="끝" var="i" -->
	<c:forEach begin="1" end="10" var="i">
		${i }
	</c:forEach>
	
	<hr />
	<!-- set : 변수를 생성 -->
	<%
		String str = "abcde";
	%>
	<%= str %> <br />
	
	<c:set var="aaa" value="aaaaaaaa"></c:set>
	${aaa } <br />
	
	<c:out value="${aaa }"></c:out>
</body>
</html>