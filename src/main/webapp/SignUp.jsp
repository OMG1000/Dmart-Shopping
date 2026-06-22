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
  <main class="form-signin card mt-6 shadow mt-4 mb-4">
    <div>
      <img class="mb-4 mt-3" src="https://getbootstrap.com/docs/5.0/assets/brand/bootstrap-logo.svg" alt="" width="72" height="57">
      <h1 class="h3 mb-3 fw-normal">Create Account</h1>

      <div class="form-floating mb-2">
        <input type="text" class="form-control" id="floatingName" placeholder="Full Name" required>
        <label for="floatingName">Full Name</label>
      </div>

      <div class="form-floating mb-2">
        <input type="email" class="form-control" id="floatingEmail" placeholder="name@example.com" required>
        <label for="floatingEmail">Email address</label>
      </div>

      <div class="form-floating mb-2">
        <input type="password" class="form-control" id="floatingPassword" placeholder="Password" required>
        <label for="floatingPassword">Password</label>
      </div>

      <div class="form-floating mb-3">
        <input type="password" class="form-control" id="floatingConfirmPassword" placeholder="Confirm Password" required>
        <label for="floatingConfirmPassword">Confirm Password</label>
      </div>

      <div class="d-flex justify-content-between align-items-center mb-3 px-2">
        <a href="ForgotPassword.jsp" class="small">Forgot password?</a>
      </div>
      <div class="mt-2 mb-2 text-danger" id="error">
      
      </div>
      <button onClick="SignUp();" class="w-100 btn btn-lg btn-success" type="submit">Sign Up</button>
      <p class="mt-4 mb-3 text-muted">Already have an account? <a href="SignIn.jsp">Sign in</a></p>
      <p class="mb-3 text-muted">© 2021–2025</p>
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