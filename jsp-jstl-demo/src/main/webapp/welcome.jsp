<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>

<%
List<String>list=new ArrayList<String>();
list.add("Bini");
list.add("Aleena");
list.add("Sona");
request.setAttribute("alist", list);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
First Name:<c:out value="${param.firstName }"></c:out> <!-- EL (Expression Language -->
Last Name:<c:out value="${param.lastName }"></c:out>

<br>
ArrayList values <br>
<c:forEach items="${alist }" var="listItem"> <!-- for loop for(Students stu: students) -->
${listItem } <br/>
</c:forEach>

<br>
For loop demo <br>
<c:forEach var="counter" begin="1" end="10"><!-- for(int i=1;i<=10;i++) -->
<c:out value="${counter}"/>
</c:forEach>

<br>
variable initialization <br>
<c:set var="num" value="10" ></c:set> <!-- num=10 -->

condition checking (like ...if..else)<br>
<c:choose>
<c:when test="${num%2==0 }"> <!-- if(num%2==0) -->
<c:out value="${num }is even number"></c:out>
</c:when>
<c:otherwise>
<c:out value="${num } is odd number"></c:out>
</c:otherwise>
</c:choose>

<br>
String function<br>
<c:set var="st" value="welcome to luminar"/>
<c:if test="${fn:contains(st, 'luminar')}">
<p>Found luminar!<p>
</c:if>
Length of the string is:${fn:length(st) }<br>

<br>
Integer part only<br>
<c:set var="billAmount" value="496.789"/>

<fmt:parseNumber var="b" integerOnly="true" type="number" value="${billAmount }"/>
<p><b>Amount is:</b> <c:out  value="${b }"/></p>

<br>
	Database Connection<br>
	<sql:setDataSource var="db"
	driver="com.mysql.cj.jdbc.Driver"
	url="jdbc:mysql://localhost:3306/luminar-jsp"
	user="root" password="aleena@20"/>
	
	<sql:query dataSource="${db}" var="rs">
    SELECT * FROM category
</sql:query>
	
	<table border="1">
    <tr>
        <th>ca_id</th>
        <th>ca_name</th>
    </tr>

    <c:forEach var="i" items="${rs.rows}">
        <tr>
            <td><c:out value="${i.ca_id}" /></td>
            <td><c:out value="${i.ca_name}" /></td>
        </tr>
    </c:forEach>
</table>
</body>
</html>