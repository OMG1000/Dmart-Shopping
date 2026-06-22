<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="utf-8"%>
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
      <h1 class="h3 mb-3 fw-normal">Forgot Password</h1>

      <div class="form-floating">
        <input type="email" class="form-control" id="email" placeholder="name@example.com" required>
        <label for="floatingInput">Email address</label>
      </div>


      <button onClick="ForgotPassword()" class="w-100 btn btn-lg btn-primary" type="submit">Send Password Reset Link</button>
      
      <div id="success" class="text-success">
      
      </div>
      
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