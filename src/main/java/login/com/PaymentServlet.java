package login.com;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@SuppressWarnings("serial")
@WebServlet("/payment")
public class PaymentServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		HttpSession hs=req.getSession(false);
		if(hs==null) {
			req.setAttribute("msg", "session not created..");
			req.getRequestDispatcher("msg.jsp").forward(req, res);
		}
		else
		{
			double bill=Double.parseDouble(req.getParameter("bill"));
			String code=req.getParameter("code");
			int qty=Integer.parseInt(req.getParameter("qty"));
			int k=new ProductBillDao().billUpdate(code, qty);
			if(k>0) {
				req.setAttribute("msg", "payment successfullet completed...!");
				req.getRequestDispatcher("payment.jsp").forward(req, res);
			}
		}
	}
}
