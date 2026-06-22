<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>D mart ecommerse </title>
 
 <jsp:include page="./Componant/cssCollection.jsp"></jsp:include>
 
 
 <link href="./assets/css/carousel.css" rel="stylesheet"/>
 <link href="./assets/css/carousel.rtl.css" rel="stylesheet"/>
  
 
</head>
<body class="pb-0 pt-0">

<!-- =================================Header========open======================== -->
 <jsp:include page="./Componant/header.jsp"></jsp:include>
<!-- =================================Header=========Close======================= -->

<!-- =================================Slider=========Open======================= -->

 <jsp:include page="./Componant/Home/HomeSlider.jsp"></jsp:include>
 
<!-- =================================Slider=========Close======================= -->


<!-- =================================Offer=========Close======================= -->

<jsp:include page="./Componant/Home/OfferProduct.jsp"></jsp:include>
  
  
<!-- =================================Offer=========Close======================= -->


   <!-- Footer -->

  <jsp:include page="./Componant/footer.jsp"></jsp:include>



 
 </body>
 
 



<!-- =================================Javascript ========open======================== -->
 <jsp:include page="./Componant/jsCollection.jsp"></jsp:include>
 <script src=".assets/js/bootstrap.bundle.min.js"></script>
 <script type="text/javascript" src="assets/js/Home/index.js"></script>
<!-- =================================Javascript=========Close======================= -->
</html>