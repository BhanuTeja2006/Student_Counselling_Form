<%@ page import="java.util.*, beans.Student, dao.StudentDao, dao.StudentDaoImpl" %>
<html>
<head><title>View Students</title></head>
<body>
<h2>Student Records</h2>

<%
    StudentDao dao = new StudentDaoImpl();
    List<Student> students = dao.getAllStudents();
%>

<table border="1">
<tr>
    <th>Name</th><th>Roll No</th><th>Gender</th><th>Branch</th><th>Year/Sem</th><th>Contact No</th>
</tr>
<%
for(Student s : students){
%>
<tr>
    <td><%= s.getName() %></td>
    <td><%= s.getRollNo() %></td>
    <td><%= s.getGender() %></td>
    <td><%= s.getBranch() %></td>
    <td><%= s.getYearSem() %></td>
    <td><%= s.getContactNo() %></td>
</tr>
<%
}
%>
</table>

<br>
<form action="DownloadExcelServlet" method="post">
    <input type="submit" value="Download Excel">
</form>
</body>
</html>
