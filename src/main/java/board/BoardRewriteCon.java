package board;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BoardRewriteCon.do")
public class BoardRewriteCon extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			reqPor(request, response);
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		reqPor(request, response);
	}
	
	protected void reqPor(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

			
			// 원글 정보 받기 (답글 작성에 필요)
	        int num = Integer.parseInt(request.getParameter("num"));
	        int ref = Integer.parseInt(request.getParameter("ref"));
	        int re_step = Integer.parseInt(request.getParameter("re_step"));
	        int re_level = Integer.parseInt(request.getParameter("re_level"));

	        BoardDAO bdao = new BoardDAO();
	        BoardDTO bean = bdao.getOneUpdateBoard(num);
	        
	        request.setAttribute("bean", bean);
	        request.setAttribute("num", num);
	        request.setAttribute("ref", ref);
	        request.setAttribute("re_step", re_step);
	        request.setAttribute("re_level", re_level);
	        
	        RequestDispatcher dis = request.getRequestDispatcher("BoardRewriteForm.jsp");

	        dis.forward(request, response);
	       
	}


}
