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
<link rel="stylesheet" href='<c:url value="/resources/css/add.css"/>' />
</head>
<body>
	<div class="main">
	<div class="form-box">
		<form action="addCategory" method="post">
			<table>
				<tr>
					<td>Name :- </td>
					<td><input type="text" name="name" value="" ></td>
				</tr>
				<tr>
					<td colspan="2" align="center" >
						<button class="btn">Add Category</button>
					</td>
				</tr>
			</table>
		</form>
		<div class="form-group m-2 text-white  " >
				<h3>${msg}</h3>
		</div>	
		</div>
	</div>
</body>
</html>