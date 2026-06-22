<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
	  <%
    
    Cookie[] cookies = null;
	cookies = request.getCookies();
	String UserType="";
	 for (Cookie c : cookies) {
       String tname = c.getName();
       if (tname.equals("UserType")) {
    	   UserType=c.getValue();
       }
   }
    
	 if(UserType.equals("Admin")){
		 
		 //redirect to admin dashboard
		 
         response.sendRedirect("/Dmart/Admin/Dashboard.jsp");
         return;

	 }else if(UserType.equals("")){
		 
		 //index
		 response.sendRedirect("/Dmart/SignIn.jsp");
		 return;
	 }
	 
    

    
    %>
	
	
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>D mart ecommerse</title>

<jsp:include page="./Componant/cssCollection.jsp"></jsp:include>


<link href="./assets/css/carousel.css" rel="stylesheet" />
<link href="./assets/css/carousel.rtl.css" rel="stylesheet" />

<style>
* {
	box-sizing: border-box;
}

.slider-wrapper {
	width: 100%;
	max-width: 500px;
	margin: auto;
	text-align: center;
}

.main-image {
	width: 100%;
	max-height: 350px;
	object-fit: contain;
	border: 1px solid #ccc;
	border-radius: 10px;
	cursor: pointer;
}

.thumbnail-container {
	display: flex;
	gap: 10px;
	justify-content: center;
	margin-top: 10px;
	flex-wrap: wrap;
}

.thumbnail-container img {
	width: 70px;
	height: 70px;
	object-fit: cover;
	border-radius: 5px;
	cursor: pointer;
	border: 2px solid transparent;
}

.thumbnail-container img.active {
	border-color: #007bff;
}

.nav-btns {
	margin-top: 10px;
}

.nav-btns button {
	padding: 8px 16px;
	font-size: 16px;
	margin: 0 5px;
	cursor: pointer;
}

/* Fullscreen modal */
.fullscreen-modal {
	display: none;
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background-color: rgba(0, 0, 0, 0.9);
	justify-content: center;
	align-items: center;
	z-index: 9999;
}

.fullscreen-modal img {
	max-width: 90%;
	max-height: 90%;
}

.image{

    width: 100px;
    object-fit: cover;
    height: 100px;
}
</style>

</head>
<body class="pb-0 pt-0">

	<!-- =================================Header========open======================== -->
	<jsp:include page="./Componant/header.jsp"></jsp:include>
	<!-- =================================Header=========Close======================= -->

	<!-- =================================My orders=========Open======================= -->

	<div class="container">
		<h3>My Orders</h3>

		<table class="table">
			<thead>
				<tr>

					<th>#</th>
					<th>Image</th>
					<th>Product Name</th>
					<th>Description</th>
					<th>Billing Information</th>
					<th>Status</th>
				</tr>
			</thead>
			<tbody id="list">
				
			</tbody>

		</table>

	</div>

	<!-- =================================My orders=========Open======================= -->


	<jsp:include page="./Componant/footer.jsp"></jsp:include>



</body>





<!-- =================================Javascript ========open======================== -->
<jsp:include page="./Componant/jsCollection.jsp"></jsp:include>
<script src=".assets/js/bootstrap.bundle.min.js"></script>
<script type="text/javascript" src="assets/js/Home/myorders.js"></script>
<!-- =================================Javascript=========Close======================= -->
</html>