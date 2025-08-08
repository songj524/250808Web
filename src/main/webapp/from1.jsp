<%@page import="java.util.ArrayList"%>
<%@ page import="study.Student" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
<jsp:forward page="to2.jsp" />