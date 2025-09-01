package login.com;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class EditProductDao {
	ProductBean pb=null;
	public ProductBean retrive(String code) {
		try {
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("select * from Products where pcode=?");
			ps.setString(1, code);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				pb=new ProductBean();
				pb.setCode(rs.getString(1));
				pb.setName(rs.getString(2));
				pb.setPrice(Double.parseDouble(rs.getString(3)));
				pb.setStock(Integer.parseInt(rs.getString(4)));
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return pb;
	}
}
