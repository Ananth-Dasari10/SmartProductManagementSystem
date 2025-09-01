package login.com;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
@WebServlet("/bill")
public class ProductBillServlet extends HttpServlet{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		HttpSession hs=req.getSession(false);
		if(hs==null) {
			req.setAttribute("msg", "session not created..");
			req.getRequestDispatcher("msg.jsp").forward(req, res);
		}
		else
		{
			ProductBean pb=new ProductBean();
			pb.setCode(req.getParameter("code"));
			pb.setName(req.getParameter("name"));
			pb.setPrice(Double.parseDouble(req.getParameter("price")));
			pb.setStock(Integer.parseInt(req.getParameter("stock")));
			//String code=req.getParameter("code");
			int qty=Integer.parseInt(req.getParameter("qty"));
			//int k=new ProductBillDao().billUpdate(code, qty);
			if(pb!=null) {
				req.setAttribute("quantity", qty);
				req.setAttribute("product",pb);
				req.getRequestDispatcher("bill.jsp").forward(req, res);
			}
		}
		
		
	}
}
