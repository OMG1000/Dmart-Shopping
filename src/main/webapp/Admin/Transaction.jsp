<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>

<%
Cookie[] cookies = null;
cookies = request.getCookies();
String UserType = "";

try {
	for (Cookie c : cookies) {
		String tname = c.getName();
		if (tname.equals("UserType")) {
	UserType = c.getValue();
		}
	}

} catch (Exception ex) {
}

if (UserType.equals("User")) {

	//redirect to admin dashboard

	response.sendRedirect("/Dmart/");
	return;

} else if (UserType.equals("")) {

	//index
	response.sendRedirect("/Dmart/SignIn.jsp");
	return;
}
%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<meta name="description" content="">
<meta name="author" content="">
<link rel="icon" href="../../../../favicon.ico">

<title>Dashboard Template for Bootstrap</title>


<jsp:include page="../Componant/cssCollection.jsp"></jsp:include>

<link href="../assets/css/bootstrap.min.css" rel="stylesheet">

<!-- Custom styles for this template -->
<link href="../assets/css/dashboard.css" rel="stylesheet">


</head>

<body>

	<jsp:include page="./componant/header.jsp"></jsp:include>

	<div class="container-fluid">
		<div class="row">

			<div class="col-md-2 d-none d-md-block bg-light sidebar">
				<div class="card">
					<h2>col1</h2>
				</div>

			</div>

			<main role="main" class="col-md-9 ml-sm-auto col-lg-10 pt-3 px-4">


				<jsp:include page="./componant/SideNav.jsp"></jsp:include>


				<div class="card w-100">
					<h2>Transaction</h2>
				</div>

				<!-- ========================Main Word====================== -->
				<div class="card mt-2 p-2 w-100">
					<table class="table">
						<thead>
							<tr>
								<th>#</th>
								<th>Payment ID</th>
								<th>Name</th>
								<th>Amount</th>
								<th>Payment Type</th>

							</tr>
						</thead>
						<tbody id="list">

						</tbody>
					</table>


					<div class="w-100 text-end mt-2">
						<label id="total" class="fw-bold fs-5">Total:  000</label>
					</div>

				</div>


				<!-- ========================Main Word====================== -->

			</main>
		</div>
	</div>


	<jsp:include page="./componant/jsScript.jsp"></jsp:include>

	<script type="text/javascript" src="../assets/js/Admin/Transactions.js"></script>

</body>
</html>
