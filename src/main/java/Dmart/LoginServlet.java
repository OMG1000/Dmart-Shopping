package Dmart;

import java.io.IOException;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Dmart.JwtUtil;

@WebServlet("/LoginServlet")
@MultipartConfig
public class LoginServlet extends HttpServlet {
	
	DataBase db=new DataBase();
	ResultSetToJSON rstojson=new ResultSetToJSON(); 
	Cookies cookies=new Cookies();

    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		System.out.print("===============================");
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		
		String DocId= request.getParameter("DocId");
		//=======DocId Finde Database 
		boolean isUser=false;
		ResultSet rs=db.SignUp(DocId);
		
		try {
			while(rs.next()) {
					
				isUser=true;				
				 String token = JwtUtil.generateToken(DocId);
				response.setHeader("Authorization", "Bearer " + token);
				//cookies.StoreCookies("Authorization","Bearer " + token , response);
				cookies.StoreCookies("DocId",DocId , response);
				cookies.StoreCookies("UserType",rs.getString("UserType") , response);
			}
		}catch(Exception e) {
			
		}
		
		if(!isUser) {
			db.Reg(DocId, "User");
			//jwt.GenerateToken("DocID", request);
			 String token = JwtUtil.generateToken(DocId);
			response.setHeader("Authorization", "Bearer " + token);
			//store in db and coocies
			cookies.StoreCookies("DocId",DocId , response);
			cookies.StoreCookies("UserType","User" , response);
			
		}
		
		response.getWriter().println("Success.");
		
		
		/*
		 * 
		 *  String username = request.getParameter("username");
	      String password = request.getParameter("password");
	      
	      System.out.print("=========================");
	      System.out.print(username);
	      System.out.print(password);
	      
	      System.out.print("=========================");
	      
	      
	        // Simple check - replace with DB check
	        if ("admin".equals(username) && "1234".equals(password)) {
	            String token = JwtUtil.generateToken(username);

	            response.setContentType("application/json");
	            response.getWriter().write("{\"token\":\"" + token + "\"}");
	        } else {
	            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
	            response.getWriter().write("{\"error\":\"Invalid credentials\"}");
	        }

		 * 
		 * */
		 		
		
	}

	
	
}
