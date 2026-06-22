package Dmart;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;


public class DataBase {
	
	 Connection conn=null ;
	 private final String DBDRIVER = "com.mysql.cj.jdbc.Driver";
	 private final int PORT = 3306;
	 private final String DBNAME = "dmart";
	 private final String CONN_STRING = "jdbc:mysql://localhost:"+PORT+"/"+DBNAME+"?useSSL=false";
	 private final String DBUSER = "root";
	 private final String DBPASSWORD ="omg123@123";//mypersonal,ytl
	 java.sql.Statement stmt=null;
	 String recordimit="10";
	 
	 
	 
	 //==================LogIn============
	 
	 public void Reg(String DocId,String UserType) {
		 String sql="INSERT INTO reg(DocID,UserType)VALUES('"+DocId+"','"+UserType+"');";
			
		 System.out.println(sql);
		 ExcuteSqlStatment("insertProduct Error:",sql);
	 }
	 
	 
	 public ResultSet SignUp(String DocId) {
		 String sql="SELECT * FROM reg WHERE DocID='"+DocId+"'";

		 System.out.println(sql);
		 return ReadRecords("Read Product Error",sql);
	 }
	 
	 
	 
	 
	 //====================Admin===================
	 
	 public void insertProduct(String ProductTitle,String Image,String Description,String Category,String Stoke,String Price) {
		 
		 String sql="INSERT INTO product(ProductTitle,Image,Description,Category,Stoke,Price)VALUES('"+ProductTitle+"','"+Image+"','"+Description+"','"+Category+"',"+Stoke+","+Price+");";
		
		 System.out.println(sql);
		 ExcuteSqlStatment("insertProduct Error:",sql);
	 }
	 
	 
	 public void deleteProduct(String id) {
		 
		 String sql="DELETE FROM product WHERE Id="+id;
		 ExcuteSqlStatment("deleteProduct Error:",sql);
	 }
	 
	 public void updateProduct(String Id,String ProductTitle,String Description,String Category,String Stoke,String Price) {
		
		 String sql="UPDATE  product SET ProductTitle = '"+ProductTitle+"',Description = '"+Description+"',Category = '"+Category+"',Stoke = "+Stoke+",Price = "+Price+" WHERE Id = "+Id;
			
		 System.out.println(sql);
		 ExcuteSqlStatment("insertProduct Error:",sql);
	 }
	 
	 public ResultSet ReadProductHome(String SearchText) {
		 
		 String sql="SELECT * FROM product WHERE ProductTitle LIKE '%"+SearchText+"%' OR Category LIKE '%"+SearchText+"%' ORDER BY Id DESC";

		 System.out.println(sql);
		 return ReadRecords("Read Product Error",sql);
	 }
	 
	 public ResultSet ReadProductHomeTop10() {
		 
		 String sql="SELECT * FROM product  ORDER BY Id DESC LIMIT 10";

		 System.out.println(sql);
		 return ReadRecords("Read Product Error",sql);
	 }
	 
	 public ResultSet ReadProductById(String Id) {
		 
		 String sql="SELECT * FROM product Where Id="+Id;

		 System.out.println(sql);
		 return ReadRecords("Read Product Error",sql);
	 }
	 
	 
	 
	 //===============oreder=============
	 public void insertOrder(String DocId, String Name, String Mobile, String Address, String Product, String Amount, String Qty) {

		    String sql = "INSERT INTO `order` (DocId, Name, Mobile, Address, ProductId, Amout, Qty,Status) " +
		                 "VALUES ('" + DocId + "', '" + Name + "', '" + Mobile + "', '" + Address + "', " + Product + ", " + Amount + ", " + Qty + ",'Pending');";

		    System.out.println(sql);
		    ExcuteSqlStatment("insertOrder Error:", sql);
		}
	 
	 public ResultSet readmyOrder(String DocId) {
		    String sql = "SELECT o.*, p.ProductTitle, p.Image, p.Description, p.Category, p.Price " +
		                 "FROM dmart.order o " +
		                 "JOIN product p ON o.ProductId = p.Id " +
		                 "WHERE o.DocId = '" + DocId + "' " +
		                 "ORDER BY o.Id DESC";

		    System.out.println(sql);
		    return ReadRecords("Read Product Error", sql);
		}

	 public ResultSet readOrdersByAdmin(String Status) {
		    String sql = "SELECT o.*, p.ProductTitle, p.Image, p.Description, p.Category, p.Price " +
		                 "FROM dmart.order o " +
		                 "JOIN product p ON o.ProductId = p.Id " +
		                 "WHERE o.Status = '" + Status + "' " +
		                 "ORDER BY o.Id DESC";

		    System.out.println(sql);
		    return ReadRecords("Read Product Error", sql);
		}

	 
	 public void updateOrderStatus(String id, String status) {
		    String sql = "UPDATE `order` SET Status = '" + status + "' WHERE id = " + id + ";";

		    System.out.println(sql);
		    ExcuteSqlStatment("updateOrderStatus Error:", sql);
		}

	 
	 public void updateOrderStatusForPintbil( ) {
		    String sql = "UPDATE `order` SET Status = 'Out of Delivery' WHERE Status='Pending' ;";

		    System.out.println(sql);
		    ExcuteSqlStatment("updateOrderStatus Error:", sql);
		}


	 
	 
	 //===================Home=========
    public ResultSet ReadProduct(String SearchText,String Catogory) {
		 
		 String sql="SELECT * FROM product WHERE ProductTitle LIKE '%"+SearchText+"%' AND Category LIKE '%"+Catogory+"%' ORDER BY Id DESC";

		 System.out.println(sql);
		 return ReadRecords("Read Product Error",sql);
	 }
	 
	 
 	 public void ExcuteSqlStatment(String ErrorLable,String SqlStatemt)
	 {
		 try {
			 Class.forName(DBDRIVER);
			 conn = DriverManager.getConnection(CONN_STRING,DBUSER,DBPASSWORD);
		     stmt = conn.createStatement();
			 stmt.executeUpdate(SqlStatemt);
			 conn.close();
		     stmt.close();
		 }catch(Exception e) {
			 ErrorMesage(ErrorLable+e.getMessage());
		 }
	 }
	 Connection connection;
	 ResultSet rs=null;
	 public ResultSet ReadRecords(String ErrorLable,String SqlStatemt)
	 {
		// CloseConnection();

			try {
				Class.forName(DBDRIVER);
				connection = DriverManager.getConnection(CONN_STRING,DBUSER,DBPASSWORD);
				stmt = connection.createStatement();
				rs = stmt.executeQuery(SqlStatemt);

			} catch (Exception e) {
				 ErrorMesage(ErrorLable+e.getMessage());
			}

			return rs;
	 }
	 public void CloseConnection()
	 {
		 try {
			 connection.close();
			 rs.close();
			 stmt.close();
			 connection=null;
			 rs=null;
			 stmt=null;
		} catch (SQLException e) {

			e.printStackTrace();
		}
	 }

	 public void ErrorMesage(String Error)
	 {
		 System.out.println(Error);
	 }

}
