<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>twitter_list</title>
</head>
<body>
<%
request.setCharacterEncoding("UTF-8");

String id = request.getParameter("id");

if(id == null){
	id=(String)session.getAttribute("id");
	//세션에도 없으면
	if(id == null){
		response.sendRedirect("08_twitter_login.jsp");
		return;
	}
}

session.setAttribute("id", id);
%>

<div align="center">
		<h2>My Simple Twitter</h2>
		<p>
		환영합니다, <strong><%=id%></strong>님
		</p>
		<form action="tweet.jsp" method="POST">
			<label>트윗입력:</label>
			<input type="text" name="msg" placeholder="메세지를 입력하세요" required /> 
				<input type="submit" value="tweet" />
		</form>
		<hr/>
		<h4>트윗 목록</h4>
		
		<ul>
			<%
			ArrayList<String> msgs = (ArrayList<String>) application.getAttribute("msgs");

			if (msgs != null && !msgs.isEmpty()) {
				int index = 0;
				for (String msg : msgs) {
			%>
				
							<li><%=msg%></li>
				
			<%
					index++;
				}
			} else {
			%>
			<p>트윗이 없습니다. 첫 번째 트윗을 남겨보세요!</p>
			<%
			}
			%>
		</ul>
		</div>

</body>
</html>