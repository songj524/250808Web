<%@ page import="study.Student" %>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
ArrayList<Student> list = new ArrayList<>(); 
list.add(new Student("홍", "서울", "1234"));
list.add(new Student("김", "부산", "5432"));
list.add(new Student("이", "인천", "7653"));
list.add(new Student("박", "대구", "1235"));

//for(Student stu : list){
//	out.println(stu + "<br/>");
//}
request.setAttribute("list", list);
%>

<c:forEach var="stu" items="${list}">
${stu.name}, ${stu.addr}, ${stu.phone}<br/>
</c:forEach>



</body>
</html>