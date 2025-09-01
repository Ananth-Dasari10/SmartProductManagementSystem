package login.com;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
@WebServlet("/product")

public class ProductServlet extends HttpServlet{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
//		HttpSession hs=req.getSession(false);
//		if(hs==null) {
//			req.setAttribute("msg", "session not found");
//			req.getRequestDispatcher("msg.jsp");
//		}
		//else
		//{
			ProductBean pb=new ProductBean();
			pb.setCode(req.getParameter("code"));
			pb.setName(req.getParameter("name"));
			pb.setPrice(Double.parseDouble(req.getParameter("price")));
			pb.setStock(Integer.parseInt(req.getParameter("stock")));
			int k=new ProductDao().insert(pb);
			if(k>0) {
				req.setAttribute("msg", "Product Successfulley Added...");
				req.getRequestDispatcher("addProductSuccess.jsp").forward(req, res);
			}
		//}
	}

}
