

import java.io.File;
import java.io.IOException;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import com.google.gson.Gson;
import java.util.*;
import java.util.UUID;
import Dmart.*;

@WebServlet("/Product")
@MultipartConfig

public class Product extends HttpServlet {
DataBase db=new DataBase();
ResultSetToJSON rstojson=new ResultSetToJSON();

	
    public Product() {
        super();
        // TODO Auto-generated constructor stub
    }

    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("====================================");
		//db.insertProduct("ProductTitle","Image","Description","Category","100","10");
		
		
		String searchText= request.getParameter("searchText");
		String catogory= request.getParameter("catogory");
		
		
		searchText=searchText==null?"":searchText;
		catogory=catogory==null?"":catogory;
		
		
		ResultSet rs=db.ReadProduct(searchText,catogory);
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
		
		String Type= request.getParameter("Type");
		
		

		  String uploadDir = getServletContext().getRealPath("/Gallery");
	        File uploadPath = new File(uploadDir);
	        if (!uploadPath.exists()) {
	            uploadPath.mkdirs();
	        }
		
		
		if(Type.equals("insert")) {
			
			String title=request.getParameter("Title");
			String description=request.getParameter("Descripton");
			String price=request.getParameter("Price");
			String stoke=request.getParameter("Stoke");
			String catogory=request.getParameter("Catogory");
			
			List<String> img = new ArrayList<>();
	        for (Part part : request.getParts()) {
	            // Only process parts with name="Image"
	            if (part.getName().equals("Image") && part.getSubmittedFileName() != null) {
	               
	            	String originalFileName = part.getSubmittedFileName();
	            	String extension = "";
	            	int dotIndex = originalFileName.lastIndexOf('.');
	            	if (dotIndex >= 0) {
	            	    extension = originalFileName.substring(dotIndex);
	            	}
	            	String fileName = System.currentTimeMillis()+ UUID.randomUUID().toString() + extension;
	                
	            	img.add(fileName);
	                part.write(uploadPath + File.separator + fileName);

	                System.out.println("Saved: " + uploadPath + File.separator + fileName);
	            }
	        }

	        
	        Gson gson = new Gson();
	        String json = gson.toJson(img);
	        System.out.println(json);
			
			
	        //======================Insert product=============
	        System.out.println("Title: " + title);
	        System.out.println("JSON: " + json);
	        System.out.println("Description: " + description);
	        System.out.println("Category: " + catogory);
	        System.out.println("Stock: " + stoke);
	        System.out.println("Price: " + price);
	        db.insertProduct(title, json, description, catogory, stoke, price);
	        
	        response.sendRedirect("Admin/Product.jsp?ID=Product");
		}else if(Type.equals("Delete")) {
			String id= request.getParameter("Id");
			db.deleteProduct(id);
	        response.getWriter().println("Success.");
			
		}else if(Type.equals("update")) {
			
			String title=request.getParameter("Title");
			String description=request.getParameter("Descripton");
			String price=request.getParameter("Price");
			String stoke=request.getParameter("Stoke");
			String catogory=request.getParameter("Catogory");
			String id= request.getParameter("Id");
			
			db.updateProduct(id, title, description, catogory, stoke, price);
		    response.sendRedirect("Admin/Product.jsp?ID=Product");
		}

		
		
		


	        response.getWriter().println("Upload complete.");

		   
		
	}

}
