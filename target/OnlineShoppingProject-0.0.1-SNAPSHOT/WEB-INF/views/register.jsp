<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
<link rel="stylesheet" href='<c:url value="/resources/css/style.css"/>' />
</head>
<body>
	<div class="main">
		
		<div class="form-box">
		<h1>Register Here</h1>
			<form action="register" method="post">
				<table>
					<tr>
						<td>Name :-</td>
						<td><input type="text" name="name" autofocus="autofocus" required="required"></td>
					</tr>
					<tr>
						<td>Email :-</td>
						<td><input type="email" name="email" required="required"></td>
					</tr>
					<tr>
						<td>Password :-</td>
						<td><input type="password" name="password" required="required"></td>
					</tr>
					<tr>
						<td>Contact :-</td>
						<td><input type="text" name="contact" required="required"></td>
					</tr>
					<tr>
						<td>Address :-</td>
						<td><input type="text" name="address" required="required"></td>
					</tr>
					<tr>
						<td colspan="2" align="center">
							<button class="btn">Register</button>
						</td>
					</tr>
				</table>
			</form>
		</div>
	</div>
</body>
</html>
