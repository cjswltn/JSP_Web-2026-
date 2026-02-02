<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>상품등록</title>
<link rel="stylesheet" type="text/css" href="../css/formcss.css">
</head>
<body>
<%
request.setCharacterEncoding("UTF-8");

// 선택상품 가져오기 (이름 정확히!)
String productname = request.getParameter("product");

// 세션에서 리스트 가져오기
ArrayList<String> list = (ArrayList<String>)session.getAttribute("list");

// 최초 장바구니 생성
if(list == null){
    list = new ArrayList<String>();
    session.setAttribute("list", list);
}

// productname이 null이면 추가하지 않도록 방어
if(productname != null && !productname.trim().isEmpty()){
    list.add(productname);
}
%>

<div align="center">
    <h2>상품 추가 완료</h2>
    <p>
        <strong><%= productname %></strong>가(이) 장바구니에 추가되었습니다.
    </p>

    <a href="selectProduct.jsp">쇼핑 계속하기</a><br><br>
    <a href="viewCart.jsp">장바구니 확인</a>
</div>
</body>
</html>
