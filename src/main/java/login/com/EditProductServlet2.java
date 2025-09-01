package login.com;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/edit")
public class EditProductServlet2 extends HttpServlet{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		String code=req.getParameter("code");
		double price=Double.parseDouble(req.getParameter("price"));
		int qty=Integer.parseInt(req.getParameter("stock"));
		int k=new EditProductDao2().edit(code, price, qty);
		if(k>0) {
			req.setAttribute("msg", "product successfulley updated....");
			req.getRequestDispatcher("edit2.jsp").forward(req, res);
		}
		
	}
}
