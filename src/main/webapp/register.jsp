<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(to right, #fefcea, #f1da36);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}
.container {
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    width: 350px;
    text-align: center;
}
input, button {
    width: 100%;
    padding: 10px;
    margin: 8px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
    box-sizing: border-box;
}
button {
    background: #4CAF50;
    color: white;
    border: none;
    cursor: pointer;
}
button:hover { background: #45a049; }
#message { font-weight: bold; min-height: 20px; margin-bottom: 10px; }
</style>
</head>
<body>
<form id="registerForm" action="register" method="post">
    <input type="text" id="name" name="name" placeholder="Full Name" required>
    <input type="email" id="email" name="email" placeholder="Email" required>
    <input type="password" id="password" name="password" placeholder="Password" required>
    <button type="submit">Register</button>
</form>

<div id="message"></div>
<script>
document.getElementById("registerForm").addEventListener("submit", function(e) {
    e.preventDefault(); 
    
    let name = document.getElementById("name").value.trim();
    let email = document.getElementById("email").value.trim();
    let password = document.getElementById("password").value.trim();

    let xhr = new XMLHttpRequest();
    xhr.open("POST", "http://localhost/php-backend/Form.php", true);
    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    xhr.onload = function() {
        let res = xhr.responseText.trim();
        if (res === "valid") {
            e.target.submit();
        } else {
            document.getElementById("message").innerHTML = res;
        }
    };
    xhr.send("name=" + encodeURIComponent(name) +
             "&email=" + encodeURIComponent(email) +
             "&password=" + encodeURIComponent(password));
});
</script>
</body>
</html>
