<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.ArrayList" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>学生一覧</title>
</head>
<body>

<h1>学生一覧</h1>

<ul>
<%
ArrayList<String> students = (ArrayList<String>) request.getAttribute("studentList");

for(String name : students){
%>
    <li><%= name %></li>
<%
}
%>
</ul>

<a href="menu.jsp">メニューに戻る</a>

</body>
</html>