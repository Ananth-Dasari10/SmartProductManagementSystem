package login.com;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CustomerRegisterDao {
	int k=0;
	public int insert(CustomerBean cb) {
		try {
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("insert into Customer values(?,?,?,?,?,?)");
			ps.setString(1, cb.getUserName());
			ps.setString(2, cb.getPassword());
			ps.setString(3, cb.getFirstName());
			ps.setString(4, cb.getLastName());
			ps.setString(5, cb.getGmail());
			ps.setLong(6, cb.getPhno());
			k=ps.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return k;
	}
}
