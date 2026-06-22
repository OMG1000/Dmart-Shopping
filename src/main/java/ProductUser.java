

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

@WebServlet("/ProductUser")
@MultipartConfig
public class ProductUser extends HttpServlet {
	DataBase db=new DataBase();
	ResultSetToJSON rstojson=new ResultSetToJSON();   
 
    public ProductUser() {
        super();
        // TODO Auto-generated constructor stub
    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String searchText= request.getParameter("searchText");

		searchText=searchText==null?"":searchText;
	
		
		ResultSet rs=db.ReadProductHome(searchText);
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
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		ResultSet rs=db.ReadProductHomeTop10();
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
	}

}
