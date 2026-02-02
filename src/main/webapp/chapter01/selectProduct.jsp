<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SelectProduct</title>
<link rel="stylesheet" href="../css/formcss.css">
</head>
<body>
<%
request.setCharacterEncoding("UTF-8");

String username = request.getParameter("username");
if(username == null){
    username = (String)session.getAttribute("username");
}
session.setAttribute("username", username);
%>

<div align="center">
    <h2>상품선택</h2>
    <p>
        <strong><%= session.getAttribute("username") %></strong>님 환영합니다
    </p>

    <!-- 한글 안정적으로 처리하려면 POST 권장 -->
    <form action="addProduct.jsp" method="post">
        <label>원하는 상품을 선택</label>
        <select name="product">
            <option value="사과">사과</option>
            <option value="귤">귤</option>
            <option value="파인애플">파인애플</option>
            <option value="복숭아">복숭아</option>
            <option value="자몽">자몽</option>
        </select>
        <p/>
        <input type="submit" value="추가" />
    </form>

    <hr/>
    <a href="viewCart.jsp">장바구니 확인</a>
</div>
</body>
</html>
