package Dmart;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class Cookies {
	
	
	public void StoreCookies(String Lable,String value,HttpServletResponse response)
	{
		  Cookie DocID = new Cookie(Lable, value);
		  DocID.setMaxAge(60 * 60*24);
          response.addCookie(DocID);
	}
	
	public void DeleteCookies(HttpServletResponse response,String Lable)
	{
		 Cookie DocID = new Cookie(Lable, "");
         DocID.setMaxAge(0);
         response.addCookie(DocID);
	}
	
	public String GetCookies(String labale,HttpServletRequest request) {
		String DocId="";
		 Cookie[] cookies = null;
			cookies = request.getCookies();
			 for (Cookie c : cookies) {
		       String tname = c.getName();
		       if (tname.equals(labale)) {
		    	   DocId=c.getValue();
		       }
		   }
		
		
		return DocId;
	}
	

}
