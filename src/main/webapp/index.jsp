<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>welcome to JSP</h1>
	
	<h3><%= "스크립틀릿 방식으로 html (jsp) 내부에서 java 코드 처리" %></h3>
	<% for(int i=0; i<10; i++){ %>
	<%= i %>
	<% } %>
	

	<a href="step-1.jsp?name=test&age=17">step-1.jsp 로 이동</a>
</body>
</html>