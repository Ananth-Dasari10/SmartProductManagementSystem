package login.com;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class ProductBillDao {
	public int k=0;
	public int billUpdate(String code,int qty) {
		try {
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("update Products set stock=stock-? where pcode=?");
			ps.setInt(1, qty);
			ps.setString(2, code);
			k=ps.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return k;
	}
}
