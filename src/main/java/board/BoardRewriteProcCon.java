package board;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BoardRewriteProcCon.do")
public class BoardRewriteProcCon extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		reqPor(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		reqPor(request, response);
	}
	
	protected void reqPor(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		request.setCharacterEncoding("utf-8");
        
        // ============ 원글 정보 (답글 위치 계산용) ============
        int num = Integer.parseInt(request.getParameter("num"));
        int ref = Integer.parseInt(request.getParameter("ref"));
        int re_step = Integer.parseInt(request.getParameter("re_step"));
        int re_level = Integer.parseInt(request.getParameter("re_level"));
        
        String writer =request.getParameter("writer");
        String Subject =request.getParameter("Subject");
        String email =request.getParameter("email");
        String Password =request.getParameter("password");
        String Content =request.getParameter("content");
        
        BoardDTO bean = new BoardDTO();
        bean.setWriter(writer);
        bean.setSubject(Subject);
        bean.setEmail(email);
        bean.setPassword(Password);
        bean.setContent(Content);
        
        BoardDAO bdao = new BoardDAO();
        bdao.insertReply(bean, ref, re_step, re_level);
        
        response.sendRedirect("BoardListCon.do");
	}
	
	

}
