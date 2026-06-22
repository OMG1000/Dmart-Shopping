

import java.io.IOException;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import Dmart.*;

@WebServlet("/Order")
@MultipartConfig
public class Order extends HttpServlet {
	DataBase db=new DataBase();
	ResultSetToJSON rstojson=new ResultSetToJSON();   
	Cookies cookies=new Cookies();
	public Order() {
        super();
      
    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		db.updateOrderStatusForPintbil();
		response.getWriter().println("Success.");
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String Type= request.getParameter("Type");
		
		if(Type.equals("Insert")) {
			String DocId   = cookies.GetCookies("DocId", request);//request.getParameter("DocId");
			String Name    = request.getParameter("Name");
			String Mobile  = request.getParameter("Mobile");
			String Address = request.getParameter("Address");
			String Product = request.getParameter("Product");
			String amt = request.getParameter("Amount");
			String qty = request.getParameter("Qty");
			
			db.insertOrder(DocId, Name, Mobile, Address, Product, amt, qty);
			response.getWriter().println("Success.");
			
		}else if(Type.equals("Myorder")) {
			String DocId   = cookies.GetCookies("DocId", request);//request.getParameter("DocId");
			
			ResultSet rs=db.readmyOrder(DocId);
			Map<String,Object> map=new HashMap<String,Object>();
			
			try {
				map.put("Data",rstojson.resultSetToArrayList(rs));
				}catch(Exception ex) {
					db.ErrorMesage("readCourse Post Error:"+ex.getMessage());
				}
			try {
				rstojson.write(response,map);
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
		}else if(Type.equals("ReadordersAdmin")) {
			
            String Status   = request.getParameter("Status");
			
			ResultSet rs=db.readOrdersByAdmin(Status);
			Map<String,Object> map=new HashMap<String,Object>();
			
			try {
				map.put("Data",rstojson.resultSetToArrayList(rs));
				}catch(Exception ex) {
					db.ErrorMesage("readCourse Post Error:"+ex.getMessage());
				}
			try {
				rstojson.write(response,map);
			} catch (Exception e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
		}else if(Type.equals("UpdateStatus")) {
			
            String Id   = request.getParameter("Id");
        	
            String Status   = request.getParameter("Status");
            db.updateOrderStatus(Id, Status);
        	response.getWriter().println("Success.");
		}
		
	
		
	}

}
