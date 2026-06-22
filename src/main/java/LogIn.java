

import java.io.IOException;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import Dmart.*;



@WebServlet("/LogIn")
@MultipartConfig
public class LogIn extends HttpServlet {

	DataBase db=new DataBase();
	ResultSetToJSON rstojson=new ResultSetToJSON(); 
	Cookies cookies=new Cookies();
	//JWTToken jwt=new JWTToken();

    public LogIn() {
        super();

    }


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        
    }

    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String DocId= request.getParameter("DocId");
		//=======DocId Finde Database 
		boolean isUser=false;
		ResultSet rs=db.SignUp(DocId);
		
		try {
			while(rs.next()) {
					
				isUser=true;				
		        
				cookies.StoreCookies("DocId",DocId , response);
				cookies.StoreCookies("UserType",rs.getString("UserType") , response);
			}
		}catch(Exception e) {
			
		}
		
		if(!isUser) {
			db.Reg(DocId, "User");
			//jwt.GenerateToken("DocID", request);
			
			//store in db and coocies
			cookies.StoreCookies("DocId",DocId , response);
			cookies.StoreCookies("UserType","User" , response);
			
		}
		
		response.getWriter().println("Success.");
		
	}

}
