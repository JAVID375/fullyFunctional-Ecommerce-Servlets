<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Request Header info</title>
</head>
<body >
<h2>REQUEST HEADER INFORMATION</h2>
<ol>
<li>Request Method: <%=request.getMethod() %></li>
<li>Request URL: <%=request.getRequestURI() %></li>
<li>Request Name: <%=request.getServerName() %></li>
<li>Request Port: <%=request.getServerPort() %></li>
<li>Request Address: <%=request.getRemoteAddr() %></li>
<li>Browser: <%=request.getHeader("User-Agent") %></li>
</ol>

</body>
</html>