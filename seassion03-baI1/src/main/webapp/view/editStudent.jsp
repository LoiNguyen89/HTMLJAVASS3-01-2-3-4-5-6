<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.seassion03bai1.Student" %>
<%
    Student student = (Student) request.getAttribute("student");
%>
<html>
<head>
    <title>Edit Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>

</head>
<body>
<h3>Edit Student</h3>
<form action="<%=request.getContextPath()%>/edit-student" method="post">
    <input type="hidden" name="id" value="<%= student.getId() %>">
    <label>Name:</label>
    <input type="text" name="name" value="<%= student.getName() %>"><br>

    <label>Age:</label>
    <input type="text" name="age" value="<%= student.getAge() %>"><br>

    <label>Address:</label>
    <input type="text" name="address" value="<%= student.getAddress() %>"><br>

    <button type="submit">Update</button>
</form>
</body>
</html>
