<%--
  Created by IntelliJ IDEA.
  User: bexame
  Date: 01/08/2025
  Time: 10:40
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>

</head>
<body>
<form action="<%=request.getContextPath()%>/students" method="post">
    <lable for="nameId">Name</lable>
    <input type="text" id="nameId" name="name">
    <label for="adressId">Age</label>
    <input type="text" id="ageId" name="age">
    <label for="adressId">Adress</label>
    <input type="text" id="adressId" name="address">
    <button>Send</button>
</form>

</body>
</html>
