<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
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
</style>

</head>
<body class="pb-0 pt-0">

	<!-- =================================Header========open======================== -->
	<jsp:include page="./Componant/header.jsp"></jsp:include>
	<!-- =================================Header=========Close======================= -->

	<!-- =================================Product Details=========Open======================= -->
	
	<div class="container">
	
	
	<div class="row mt-3">
		<div class="col-12 col-md-6 p-2">

			<div class="slider-wrapper card  p-3 ">
				<img id="mainImage" class="main-image" src="" alt="Product"
					onclick="openFullscreen()" />

				<div class="nav-btns">
					<button class="btn btn-link" onclick="prevImage()">❮ Prev</button>
					<button class="btn btn-link"  onclick="nextImage()">Next ❯</button>
				</div>

				<div class="thumbnail-container" id="thumbnails">
					<!-- thumbnails here -->
				</div>
			</div>
		</div>
		<div class="col-12 col-md-6 p-2">

			<div class="card p-3 w-100">

				<h1 id="title"></h1>

				<p class="mt-2" id="description"></p>

				<label class="fw-bold" id="pricec">₹500</label>


				<div class="mb-3 mt-2">
					<label for="qty" class="form-label fw-bold">Quantity:</label> <input
						type="number" id="qty" class="form-control"
						placeholder="Enter quantity">
				</div>
				
				

				<div class="d-flex gap-2 mt-2">
					<button onClick="calculateTotal();" id="buy" class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#orderDetailsModal">Buy</button>
					<button onClick="addCurrentToCart();" class="btn btn-outline-primary">Add to Cart</button>
				</div>


			</div>

			

		</div>
	</div>
	
	
	</div>

	<!-- =================================Product Details=========Open======================= -->
	
	
	<!-- --===========================Product popup -->
	
<!-- Order Details Modal -->
<div
  class="modal fade"
  id="orderDetailsModal"
  tabindex="-1"
  aria-labelledby="orderDetailsModalLabel"
  aria-hidden="true"
>
  <div class="modal-dialog">
    <div class="modal-content">

      <!-- Header -->
      <div class="modal-header">
        <h5 class="modal-title" id="orderDetailsModalLabel">Product Order Details</h5>
        <button
          type="button"
          class="btn-close"
          data-bs-dismiss="modal"
          aria-label="Close"
        ></button>
      </div>

      <!-- Body -->
      <div class="modal-body">
        <div id="orderForm">
          <div class="mb-3">
            <label for="customerName" class="form-label">Full Name</label>
            <input type="text" class="form-control" id="customerName" required />
          </div>

          <div class="mb-3">
            <label for="mobileNumber" class="form-label">Mobile Number</label>
            <input type="tel" class="form-control" id="mobileNumber" required />
          </div>

          <div class="mb-3">
            <label for="address" class="form-label">Shipping Address</label>
            <textarea class="form-control" id="address" rows="3" required></textarea>
          </div>

          <div class="mb-3">
            <label for="productQuantity" class="form-label" id="total-Bill">Total</label>
          </div>
        </div>
      </div>

      <!-- Footer -->
      <div class="modal-footer">
        <button
          type="button"
          class="btn btn-secondary"
          data-bs-dismiss="modal"
        >
          Cancel
        </button>
        <button onClick="Order()" type="submit" class="btn btn-primary" form="orderForm">
          Place Order
        </button>
      </div>

    </div>
  </div>
</div>



<!-- --===========================Product popup -->
	

	  <!-- Fullscreen Modal -->
  <div class="fullscreen-modal" id="fullscreenModal" onclick="closeFullscreen()">
    <img id="fullscreenImage" src="">
  </div>

	<!-- Footer -->

	<jsp:include page="./Componant/footer.jsp"></jsp:include>



</body>





<!-- =================================Javascript ========open======================== -->
<jsp:include page="./Componant/jsCollection.jsp"></jsp:include>
<script src=".assets/js/bootstrap.bundle.min.js"></script>
<script type="text/javascript" src="assets/js/Home/ProductDetails.js"></script>
<!-- =================================Javascript=========Close======================= -->
</html>