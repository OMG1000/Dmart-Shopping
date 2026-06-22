<%

Cookie[] cookies = null;
	cookies = request.getCookies();
	String UserType="";
	try{
		 for (Cookie c : cookies) {
		      String tname = c.getName();
		      if (tname.equals("UserType")) {
		   	   UserType=c.getValue();
		      }
		  }
		
	}catch(Exception e){}

%>



<!-- Responsive Navbar -->
<header class="navbar navbar-expand-lg navbar-dark bg-dark border-bottom shadow-sm p-3">
  <div class="container-fluid">
    <!-- Logo -->
    <a href="/" class="navbar-brand d-flex align-items-center desktop-show">
      <svg class="bi me-2" width="40" height="32" role="img" aria-label="Bootstrap">
        <use xlink:href="#bootstrap"></use>
      </svg>
      MyBrand
    </a>
    
    <!-- Mobile texbox -->
    <div class="navbar-brand d-flex align-items-center mobile-text">
    
     <input class="form-control" type="search" placeholder="Search..." aria-label="Search"/>
    </div>

    <!-- Toggler button (hamburger) -->
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent"
      aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- Collapsible content -->
    <div class="collapse navbar-collapse" id="navbarContent">
      <!-- Left menu -->
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="/Dmart/">Home</a>
        </li>

        
        <%
        	if(!UserType.equals("")){ %>
        	
        	  <li class="nav-item">
          <a class="nav-link" href="myOrders.jsp">My Order</a>
        </li>
       
       <% 		
        	}
        %>
        
        <li class="nav-item">
          <a class="nav-link" href="about.jsp">About</a>
        </li>
        
        <li class="nav-item">
          <a class="nav-link" href="Contact.jsp">Contact</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="FAQ.jsp">FAQ</a>
        </li>
      </ul>

      <!-- Search bar -->
      <!-- Desktop textbox -->
      <form class="d-flex me-lg-3 mb-3 mb-lg-0 desktop-show" role="search">
        <input class="form-control" type="search" placeholder="Search..." aria-label="Search">
      </form>

      <!-- Sign In / Sign Up Buttons -->
      <div class="d-flex gap-2">
      
         
        <%
        	if(!UserType.equals("")){ %>
        	 
        	 
        	  <span onClick="LogOut()" class="btn btn-warning" href="SignIn.jsp">Log Out</span>
        	<%} else{%>
      
        <a class="btn btn-warning" href="SignIn.jsp">Sign In</a>
        <a class="btn btn-outline-light" href="SignUp.jsp">Sign Up</a>
      <%} %>
      </div>
    </div>
  </div>
</header>




<!-- Floating Cart Button -->
<button class="btn btn-warning position-fixed bottom-0 end-0 m-4 rounded-circle d-flex justify-content-center align-items-center shadow-lg" style="width: 60px; height: 60px; z-index: 1000;" data-bs-toggle="modal" data-bs-target="#cartModal">
    <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" fill="currentColor" class="bi bi-bag-fill" viewBox="0 0 16 16">
      <path d="M8 1a2.5 2.5 0 0 1 2.5 2.5V4h-5v-.5A2.5 2.5 0 0 1 8 1m3.5 3v-.5a3.5 3.5 0 1 0-7 0V4H1v10a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V4z"/>
    </svg>
    <span id="cart-count" class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">0</span>
</button>

<!-- Shopping Cart Modal -->
<div class="modal fade" id="cartModal" tabindex="-1" aria-labelledby="cartModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title" id="cartModalLabel">Your Shopping Cart</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        
        <!-- Cart Items List -->
        <div id="cart-items-container" class="mb-4">
            <!-- Items will be injected here by cart.js -->
        </div>

        <div class="text-end mb-4">
            <h4>Total: <span id="cart-total">0.00</span></h4>
        </div>

        <!-- Checkout Details -->
        <hr>
        <h5>Delivery Details</h5>
        <div class="mb-2">
            <input type="text" id="checkout-name" class="form-control" placeholder="Full Name" required>
        </div>
        <div class="mb-2">
            <input type="text" id="checkout-mobile" class="form-control" placeholder="Mobile Number" required>
        </div>
        <div class="mb-3">
            <textarea id="checkout-address" class="form-control" placeholder="Full Delivery Address" required></textarea>
        </div>

      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Keep Shopping</button>
        <button type="button" class="btn btn-success" onclick="checkout()">Place Order</button>
      </div>
    </div>
  </div>
</div>
