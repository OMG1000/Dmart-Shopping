

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/logOut")
@MultipartConfig
public class logOut extends HttpServlet {
	Cookies cookies=new Cookies();
    public logOut() {
        super();

    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		cookies.DeleteCookies(response, "DocId");
		cookies.DeleteCookies(response, "UserType");
		
		 response.getWriter().println("Success.");
	}

}
