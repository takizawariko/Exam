<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List, bean.Student" %>

<h2>学生一覧</h2>

<%
List<Student> list = (List<Student>)request.getAttribute("students");
if (list == null || list.size() == 0) {
%>
    <p>学生情報が存在しませんでした。</p>
<%
} else {
%>
<table border="1">
<tr>
    <th>番号</th>
    <th>名前</th>
    <th>入学年</th>
    <th>クラス</th>
</tr>

<%
for (Student s : list) {
%>
<tr>
    <td><%= s.getNo() %></td>
    <td><%= s.getName() %></td>
    <td><%= s.getEntYear() %></td>
    <td><%= s.getClassNum() %></td>
</tr>
<%
}
%>
</table>
<%
}
%>