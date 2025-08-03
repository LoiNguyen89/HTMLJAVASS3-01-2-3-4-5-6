<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>

<div>
    <h2>Đăng nhập</h2>

    <% String error = (String) request.getAttribute("error"); %>
    <% if (error != null) { %>
    <div><%= error %>
    </div>
    <% } %>

    <form action="login" method="post">
        <div class="mb-3">
            <label for="username">Username:</label>
            <input type="text" name="username" required/>
        </div>
        <div>
            <label for="password">Password:</label>
            <input type="password" name="password" required/>
        </div>
        <button type="submit">Login</button>
    </form>
</div>

</body>
</html>
