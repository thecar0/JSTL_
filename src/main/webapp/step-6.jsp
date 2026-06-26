<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%request.setCharacterEncoding("UTF-8");%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>step-6.jsp Area</h1>
	
	<h3>table no. ${param.no}</h3>
	<c:forEach items="${paramValues.menu }" var="f" varStatus="i">
		<h3>메뉴 ${i.count } : ${f }</h3>		
	</c:forEach>
	
	<a href="step-7.jsp">step-7.jsp</a>
</body>
</html>