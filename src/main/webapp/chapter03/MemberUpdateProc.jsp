<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@page import="model.MenberDAO"%>
    <%@page import="model.MemberDTO"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>업데이트</title>
<link rel="stylesheet" type="text/css" href="../CSS/member.css">

</head>
<body>
<%
	request.setCharacterEncoding("UTF-8");
%>
<jsp:useBean class="model.MemberDTO" id="mdto">
<jsp:setProperty name="mdto" property="*"/>
</jsp:useBean>

<%
MenberDAO mdao = new MenberDAO();
String pass=mdao.getPass(mdto.getId());
if(pass.equals(mdto.getPass1())) {
	mdao.updateMember(mdto);
	response.sendRedirect("MemberList.jsp");
}else{
	%>
	<script type="test/javascript">
	alert("패스워드가 일치하지 않음")
	history.go(-1);
	
</script>
	<%
}
%>
</body>
</html>