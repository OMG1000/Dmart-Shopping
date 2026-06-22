<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>


<%
Cookie[] cookies = null;
cookies = request.getCookies();
String UserType = "";

try{
	for (Cookie c : cookies) {
		String tname = c.getName();
		if (tname.equals("UserType")) {
			UserType = c.getValue();
		}
	}

	
}catch(Exception ex){}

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

<style type="text/css">
.image {
	width: 100px;
	object-fit: cover;
	height: 100px;
}
</style>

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


				<div class="card w-100 p-3">
					<div class="d-flex justify-content-between align-items-center">
						<h2 class="mb-0">Order</h2>
						
						<a href="PrintBill.jsp" class="btn btn-primary">Print</a>
						
						<select class="form-select w-auto"
							onchange="SearchProductByStatus(this.value)">
							<option value="Pending">Pending</option>
							<option value="Cancel">Cancel</option>
							<option value="Delivered">Delivered</option>
							<option value="Out of Delivery">Out of Delivery</option>
						</select>
					</div>
				</div>


				<!-- ========================Main Word====================== -->
				<div class="card mt-2 p-2 w-100">

					<table class="table">
						<thead>
							<tr>

								<th>#</th>
								<th>Image</th>
								<th>Product Name</th>
								<th>Description</th>
								<th>Billing Information</th>
								<th>QTY</th>
								<th>Amount</th>
								<th>Status</th>
							</tr>
						</thead>
						<tbody id="list">

						</tbody>
					</table>
				</div>

				<!-- ========================Main Word====================== -->

			</main>
		</div>
	</div>


	<jsp:include page="./componant/jsScript.jsp"></jsp:include>
	<script type="text/javascript" src="../assets/js/Admin/Order.js"></script>
</body>
</html>
