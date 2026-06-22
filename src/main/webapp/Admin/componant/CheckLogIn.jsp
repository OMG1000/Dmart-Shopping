<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

    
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
    
	 if(UserType.equals("User")){
		 
		 //redirect to admin dashboard
		 
         response.sendRedirect("/Dmart/");
         return;

	 }else if(UserType.equals("")){
		 
		 //index
		 response.sendRedirect("/Dmart/SignIn.jsp");
		 return;
	 }
	 
    

    
    %>