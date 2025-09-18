<%@page import="com.mysql.cj.protocol.Resultset"%>

<%@page import="java.util.ArrayList"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.io.InputStream"%>
<%@page import="java.sql.Blob"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.awt.Image"%>
<%@page import="java.util.Date"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>


<link href="//netdna.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
<link href="estilo.css" rel="stylesheet">

<script src="//netdna.bootstrapcdn.com/bootstrap/3.2.0/js/bootstrap.min.js"></script>
<script src="//code.jquery.com/jquery-1.11.1.min.js"></script>
<!------ Include the above in your HEAD tag ---------->
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta http-equiv="X-UA-Compatible" content="ie=edge">
        <title>LISTA DE PRODUTOS</title>
        
    </head>
    <body >
<form class="form-horizontal" action="Lista_produtos.jsp" style="color:white"  >



    <%
         String nome;
         
         nome = request.getParameter("nome");
        
        try{
            Connection conecta;
            PreparedStatement st;
            //Class.forName("com.mysql.cj.jdbc.Driver");
            Class.forName("org.postgresql.Driver");
            //conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/banco","root","root");
            conecta = DriverManager.getConnection("jdbc:postgresql://localhost:5433/banco","postgres","root");
            st = conecta.prepareStatement("select * from produto where nome like ?");
            st.setString(1,"%"+nome+"%");
            ResultSet rs = st.executeQuery();
            %>
            <b>
            <p style ="font-size: 50px;"  align="center">Lista de Produtos</p>
            <b>
             
            <table border="1" style="background-color:white;" align="center" width="80%" height="300px">
            <!-- Form Name -->
               

                <tr>
                    <th > Código </th>
                    <th> nome </th>
                    <th> Descrição </th>
                    <th> Comentário </th>
                 </tr>
                 <%
            while(rs.next()){
            %>
            
           
            <tr>
                <td><%=rs.getString("codigo")%></td>
                <td><%=rs.getString("nome")%></td>
                <td><%=rs.getString("descricao")%></dh>
                <td><%=rs.getString("comentario")%></td>
                <td><a href="confirmar_excluir.jsp?codigo=<%=rs.getString("codigo")%>">Excluir</a></td>
                
            </tr>
            
            <%
                }
            %>
            </table>
            
            <br>
            <a href="menu.jsp" style ="font-size: 20px;" > VOLTAR PARA O MENU</a>
            
            <%
        
        } catch (Exception x){
                out.print(x.getMessage());
            }
        %>



>
</form>


</body>
</html>
