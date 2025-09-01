package login.com;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
	public static Connection con=null;
	static {
		try {
			Class.forName(DBInfo.driver);
			con=DriverManager.getConnection(DBInfo.Url, DBInfo.User, DBInfo.Password);
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	public static Connection getCon() {
		return con;
	}
}
