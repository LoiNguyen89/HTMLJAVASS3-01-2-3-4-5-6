<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.seassion03bai1.Student" %>

<html>
<head>
    <title>Danh sách student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="p-4">

<h3>Danh sách student da them:</h3>

<table class="table table-bordered text-center">
    <thead>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Adress</th>
        <th>Age</th>
        <th>Action</th>

    </tr>
    </thead>
    <tbody>
    <%
        List<Student> studentList = (List<Student>) request.getAttribute("studentList");
        if (studentList != null) {
            for (Student s : studentList) {
    %>
    <tr>
        <td><%= s.getId() %>
        </td>
        <td><%= s.getName() %>
        </td>
        <td><%= s.getAddress() %>
        </td>
        <td><%= s.getAge() %>
        </td>
        <td>
            <a href="<%=request.getContextPath()%>/edit-student?id=<%=s.getId()%>"
            >Edit</a>
            <a href="<%=request.getContextPath()%>/delete-student?id=<%=s.getId()%>"
            >Delete</a>
        </td>
    </tr>
    <% }
    } %>
    </tbody>
</table>

</body>
</html>
