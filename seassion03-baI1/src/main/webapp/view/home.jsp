<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Trang chính</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="p-4">

<div class="container">
    <h2>Xin chào, <%= session.getAttribute("username") %>!</h2>

    <a href="<%=request.getContextPath()%>/view/addStudent.jsp"> Thêm sinh viên</a>
    <a href="<%=request.getContextPath()%>/students"> Danh sách sinh viên</a>
</div>

</body>
</html>
