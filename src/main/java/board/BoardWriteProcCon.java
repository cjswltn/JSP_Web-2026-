package board;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BoardWriteProcCon.do")
public class BoardWriteProcCon extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		reqPro(request,response);
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		reqPro(request,response);
	}

	protected void reqPro(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		//-----------------java
		//String writer= request.getParameter("writer");
		String subject=request.getParameter("subject");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		String content=request.getParameter("content");
		
		//-------------java back
		BoardDTO bean = new BoardDTO();
		bean.setWriter(request.getParameter("writer"));
		bean.setSubject(subject);
		bean.setEmail(email);
		bean.setPassword(password);
		bean.setContent(content);
		
		//--------------mobel DB
		BoardDAO bdao = new BoardDAO();
		bdao.insertBoard(bean);
		
		//글번호 처리
		RequestDispatcher dis=request.getRequestDispatcher("BoardListCon.do");
		dis.forward(request, response);
	}

}
