package login.com;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class EditProductDao2 {
	public int k=0;
	public int edit(String code,double price,int qty) {
		try {
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("update Products set price=?,stock=? where pcode=?");
			ps.setDouble(1, price);
			ps.setInt(2, qty);
			ps.setString(3, code);
			k=ps.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return k;
		
	}
}
