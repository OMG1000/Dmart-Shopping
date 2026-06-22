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
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

<style type="text/css">

.img-product{

    height: 200px;
    width: 200px;
    object-fit: scale-down;

}

</style>

</head>

<body>

	<jsp:include page="./componant/header.jsp"></jsp:include>

	<div class="container-fluid">
		<div class="row">

			<main role="main" class="col-md-9 ml-sm-auto col-lg-10 pt-3 px-4">


				<jsp:include page="./componant/SideNav.jsp"></jsp:include>


				<div class="card w-100 p-3">
					<h5>Product</h5>

					<!-- ============================ -->
					<div class="">
						<div
							class="d-flex flex-column flex-md-row align-items-stretch align-items-md-center gap-2">

							<!-- Search Field -->
							<input type="text" id="searchText" class="form-control flex-grow-1"
								placeholder="Search..." style="min-width: 200px;">

							<!-- Category Dropdown -->
							<select class="form-select" id="catogory" style="min-width: 150px;">
								<option value="">Select Category</option>
								<option value="books">Books</option>
								<option value="electronics">Electronics</option>
								<option value="fashion">Fashion</option>
							</select>

							<!-- Popup Button -->
							<button class="btn btn-primary" data-bs-toggle="modal"
								data-bs-target="#popupModal">Open Popup</button>

						</div>
					</div>


					<!-- ==================================== -->
				</div>

				<div class="card mt-3 p-2 w-100">

					<table class="table ">
						<thead>
							<tr>
								<th>#</th>
								<th>Image</th>
								<th>Name</th>
								<th>Description</th>
								<th>Price</th>
								<th>Stoke</th>
								<th>Action</th>

							</tr>
						</thead>
						<tbody id="list">
						
						</tbody>

					</table>

				</div>
				<!-- ========================Main Word====================== -->

				<!-- ========================Main Word====================== -->

			</main>
		</div>
	</div>


	<!-- ======================PopUp============== -->

	<!-- Popup Modal -->
	<!-- Popup Modal -->
<div class="modal fade" id="popupModal" tabindex="-1" aria-labelledby="popupModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="ProductTitle">Product</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"
                    aria-label="Close"></button>
            </div>

            <div class="p-2">
                <div class="card-body">
                    <input type="hidden" id="Type" value="insert">

                    <!-- Product Title -->
                    <div class="mb-3">
                        <label class="form-label">Product Title</label>
                        <input type="text" class="form-control" id="Title" placeholder="Enter product title" required>
                    </div>

                    <!-- Product Images -->
                    <div class="mb-3">
                        <label class="form-label">Product Images</label>
                        <input type="file" class="form-control" id="Image" accept="image/*" multiple>
                        <div class="form-text">You can upload multiple images</div>
                    </div>

                    <!-- Description -->
                    <div class="mb-3">
                        <label class="form-label">Description</label>
                        <textarea class="form-control" rows="4" placeholder="Enter product description" id="Descripton" required></textarea>
                    </div>

                    <!-- Price & Stock -->
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Price</label>
                            <input type="number" class="form-control" placeholder="Enter price" id="Price" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Stock</label>
                            <input type="number" class="form-control" placeholder="Enter stock quantity" id="Stoke" required>
                        </div>
                    </div>

                    <!-- Category -->
                    <div class="mb-3">
                        <label class="form-label">Category</label>
                        <select class="form-select" id="Catogory" required>
                            <option value="">Select category</option>
                            <option value="electronics">Electronics</option>
                            <option value="fashion">Fashion</option>
                            <option value="books">Books</option>
                            <option value="home">Home & Kitchen</option>
                        </select>
                    </div>

                    <!-- Submit -->
                    <button type="button" id="uploadProductBtn" class="btn btn-success">Upload Product</button>
                </div>
            </div>
        </div>
    </div>
</div>
	

	<!-- =====================PopUp============= -->
	
	
	<!-- -------------------Edit Popup-------------- -->
	
		<div class="modal fade" id="popupEditModal" tabindex="-1"
		aria-labelledby="popupModalLabel" aria-hidden="true">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="ProductTitle">Product Edit</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"
						aria-label="Close"></button>
				</div>

				<div class="p-2">

					<div class="">
						<div class="">
							<div class="card-body">

								<form action="/Dmart/Product" method="post" enctype="multipart/form-data" >
								
									<input type="hidden" name="Type" value="update"  />
									<input type="hidden" id="id" name="Id" value="update"  />
									<!-- Product Title -->
									<div class="mb-3">
										<label class="form-label">Product Title</label> 
										<input type="text" class="form-control" id="title" name="Title" placeholder="Enter product title" required>
									</div>

							
									<!-- Description -->
									<div class="mb-3">
										<label class="form-label">Description</label>
										<textarea class="form-control" rows="4" 
											placeholder="Enter product description" id="descripton" name="Descripton" required></textarea>
									</div>

									<!-- Price & Stock (Row) -->
									<div class="row">
										<div class="col-md-6 mb-3">
											<label class="form-label">Price</label> <input type="number"
												class="form-control" placeholder="Enter price" id="price" name="Price" required>
										</div>
										<div class="col-md-6 mb-3">
											<label class="form-label">Stock</label> <input type="number"
												class="form-control" placeholder="Enter stock quantity" id="stoke" name="Stoke"
												required>
										</div>
									</div>

									<!-- Category -->
									<div class="mb-3">
										<label class="form-label">Category</label> <select
											class="form-select" id="catagery" name="Catogory" required>
											<option value="">Select category</option>
											<option value="electronics">Electronics</option>
											<option value="fashion">Fashion</option>
											<option value="books">Books</option>
											<option value="home">Home & Kitchen</option>
										</select>
									</div>

									<!-- Submit -->
									<button type="submit" class="btn btn-success">Update
										Product</button>
								</form>
							</div>
						</div>
					</div>


				</div>

			</div>
		</div>
	</div>
	
	
	

	<jsp:include page="./componant/jsScript.jsp"></jsp:include>
	<!-- Bootstrap JS (for modal) -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script src="../assets/js/Admin/Product.js"></script>		

</body>
</html>
