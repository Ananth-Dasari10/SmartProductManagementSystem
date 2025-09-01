package login.com;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
public class CustomerLoginDao {
	CustomerBean cb=null;
	public CustomerBean select(String name,String password) {
		try {
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("select * from Customer where username=? and password=?");
			ps.setString(1, name);
			ps.setString(2, password);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				cb=new CustomerBean();
				cb.setUserName(rs.getString(1));
				cb.setPassword(rs.getString(2));
				cb.setFirstName(rs.getString(3));
				cb.setLastName(rs.getString(4));
				cb.setGmail(rs.getString(5));
				cb.setPhno(rs.getLong(6));
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return cb;
	}
}
