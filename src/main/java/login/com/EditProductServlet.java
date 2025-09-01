package login.com;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/editProductServlet")
public class EditProductServlet extends HttpServlet{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		ProductBean pb=new ProductBean();
		String code=req.getParameter("pcode");
		pb=new EditProductDao().retrive(code);
		if(pb==null) {
			req.setAttribute("msg", "invalid code....");
			req.getRequestDispatcher("msg.jsp").forward(req, res);
		}
		else
		{
			HttpSession hs=req.getSession();
			hs.setAttribute("bean",pb);
			req.getRequestDispatcher("edit.jsp").forward(req, res);
		}
	}
}
