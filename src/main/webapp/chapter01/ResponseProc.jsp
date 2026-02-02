<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
//올라클에 저장된 데이터로 가설
String dbid ="soldesk";
String dbpass ="12345";

//request객체에 id, pass받아오기
String id=request.getParameter("id");
String pass=request.getParameter("pass");

if(dbid.equals(id) && dbpass.equals(pass)){
	session.setAttribute("id", id);
	session.setAttribute("pass", pass);
	response.sendRedirect("ResponesLogin.jsp");
}else{
%>
<<script>
alert("아이디와 비민번호 일치 하지 않습니다.")
history.go(-1);
</script>
<%
}
%>
</body>
</html>