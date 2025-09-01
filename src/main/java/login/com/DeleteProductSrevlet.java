package login.com;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/deleteProductServlet")
public class DeleteProductSrevlet extends HttpServlet{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		String code=req.getParameter("pcode");
		int k=new DeleteProductDao().delete(code);
		if(k>0) {
			req.setAttribute("msg", "Product Successfulley Deleted...");
			req.getRequestDispatcher("delete.jsp").forward(req, res);
		}
	}
}
