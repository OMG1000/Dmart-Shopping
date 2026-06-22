<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
    
    <%
    String UserType="";
    try{
    	
        Cookie[] cookies = null;
    	cookies = request.getCookies();
    	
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

    	 }else if(UserType.equals("User")){
    		 
    		 //index
    		 response.sendRedirect("/Dmart/");
    		 return;
    	 }
    	 
    }catch(Exception ex){}
    

    
    %>
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>D-Mart Sign In</title>
<jsp:include page="./Componant/cssCollection.jsp"></jsp:include>
 
 <jsp:include page="./Componant/SignInAndSignUpCss/SignInAndSignUp.jsp"></jsp:include>
 
 
 
</head>
<body>
<!-- =================================Header========open======================== -->
 <jsp:include page="./Componant/header.jsp"></jsp:include>
<!-- =================================Header=========Close======================= -->
<!-- =================================Sign In=========Close======================= -->
<div class="text-center pt-4 pb-4 mt-5 mb-4 h-74">
  <main class="form-signin card mt-4 mb-4 ">
    <div>
      <img class="mb-4 mt-3" src="https://getbootstrap.com/docs/5.0/assets/brand/bootstrap-logo.svg" alt="Bootstrap Logo" width="72" height="57">
      <h1 class="h3 mb-3 fw-normal">Please sign in</h1>
      <h1><%=UserType %></h1>

      <div class="form-floating">
        <input type="email" class="form-control" id="email" placeholder="name@example.com" required>
        <label for="floatingInput">Email address</label>
      </div>

      <div class="form-floating">
        <input type="password" class="form-control" id="password" placeholder="Password" required>
        <label for="floatingPassword">Password</label>
      </div>

      <div class="d-flex justify-content-between align-items-center mt-3 mb-3">
       
        <a href="ForgotPassword.jsp" class="small text-decoration-none">Forgot password?</a>
      </div>

      <button onClick="SignIn()" class="w-100 btn btn-lg btn-primary" type="submit">Sign in</button>

      <p class="mt-4 mb-2 text-muted">© 2017–2025</p>
    </div>
  </main>
</div>

<!-- =================================Sign In=========Close======================= -->
   <!-- Footer -->

  <jsp:include page="./Componant/footer.jsp"></jsp:include>



<!-- =================================Javascript ========open======================== -->
 <jsp:include page="./Componant/jsCollection.jsp"></jsp:include>
 <script src=".assets/js/bootstrap.bundle.min.js"></script>

<!-- =================================Javascript=========Close======================= -->

</body>
</html>