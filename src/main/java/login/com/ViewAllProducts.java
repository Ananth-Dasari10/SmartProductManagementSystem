package login.com;
import java.io.*;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/ViewAllProducts")
public class ViewAllProducts extends HttpServlet{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	@Override
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		HttpSession hs=req.getSession(false);
		if(hs==null) {
			req.setAttribute("msg", "session not available....");
			req.getRequestDispatcher("msg.jsp").forward(req, res);
		}
		else
		{
			List<ProductBean> li=new ArrayList<>();
			li=new ViewAllProductsDao().retrive();
			if(li!=null) {
				req.setAttribute("pbean", li);
				req.getRequestDispatcher("ViewAllProducts.jsp").forward(req, res);
			}
		}
		
	}
}
