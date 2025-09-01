package login.com;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class BuyDao {
	ProductBean pb=null;
	public ProductBean get(String code) {
		try {
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("select * from Products where pcode=?");
			ps.setString(1, code);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				pb=new ProductBean();
				pb.setCode(rs.getString(1));
				pb.setName(rs.getString(2));
				pb.setPrice(rs.getDouble(3));
				pb.setStock(rs.getInt(4));
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return pb;
	}
}
