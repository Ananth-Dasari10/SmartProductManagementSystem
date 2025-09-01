package login.com;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CustomerViewAllProductsDao {
	public List<ProductBean> retrive(){
		List<ProductBean> li=new ArrayList<>();
		try {
			Connection con=DBConnection.getCon();
			PreparedStatement ps=con.prepareStatement("select * from Products");
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				li.add(new ProductBean(rs.getString(1),rs.getString(2),rs.getDouble(3),rs.getInt(4)));
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return li;
	}
}
