<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Tweet</title>
</head>
<body>
<%
request.setCharacterEncoding("UTF-8");

//로그인정보
	String id=(String)session.getAttribute("id");
//트윗 메세지
	String msg = request.getParameter("msg");
	
	ArrayList<String> msgs = (ArrayList<String>)application.getAttribute("msgs");

	if (msgs == null) {
		msgs = new ArrayList<String>();
		application.setAttribute("msgs", msgs);
	}
	//신규 메세지 추가
	msgs.add(id+": " +msg);
	
	response.sendRedirect("twitter_list.jsp");
%>
</body>
</html>