import java.io.IOException;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

public class ResultSetToJSON {

	//=============ResultSet To List
	public List resultSetToArrayList(ResultSet rs) throws SQLException{
		  ResultSetMetaData md = rs.getMetaData();
		  int columns = md.getColumnCount();
		  ArrayList list = new ArrayList(150);
		  while (rs.next()){
		     HashMap row = new HashMap(columns);
		     for(int i=1; i<=columns; ++i){           
		      row.put(md.getColumnName(i),rs.getObject(i));
		     }
		      list.add(row);
		  }

		 return list;
		}
	
	void write(HttpServletResponse response,Map<String, Object> map) throws IOException {
		   try {
			   response.setContentType("application/json");
			    response.setCharacterEncoding("UTF-8");
			    response.getWriter().write(new Gson().toJson(map));//new Gson().toJson(rs)) //this is how simple GSON works
		   }catch(Exception e) {
			  System.out.println("class ResultSetToJSON write Error:"+e.getMessage());
		   }
		}
	
	
}
