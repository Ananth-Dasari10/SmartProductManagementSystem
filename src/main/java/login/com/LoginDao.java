package login.com;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class LoginDao {
	public AdminBean ab=null;
	public AdminBean retrive(String name,String password) {
		try {
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("select * from Admin where name=? and password=?");
			ps.setString(1, name);
			ps.setString(2, password);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				ab=new AdminBean();
				ab.setFname(rs.getString(1));
				ab.setEmail(rs.getString(2));
				ab.setPhno(rs.getLong(3));
				ab.setPassword(rs.getString(4));
				ab.setConfirmPassword(rs.getString(5));
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return ab;
	}
}
