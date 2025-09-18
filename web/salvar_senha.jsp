<%@page import="java.io.InputStream"%>
<%@page import="java.sql.Blob"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>

<%@page import="java.awt.Image"%>
<%@page import="java.util.Date"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta http-equiv="X-UA-Compatible" content="ie=edge">
        <title>Salva</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <%
            
            String nome, senha;
            
            
            nome = request.getParameter("nome");
            senha = request.getParameter("senha");
            
            try{
            Connection conecta;
            PreparedStatement st;
            //Class.forName("com.mysql.cj.jdbc.Driver");
            Class.forName("org.postgresql.Driver");
            //conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/banco","root","root");
            conecta = DriverManager.getConnection("jdbc:postgresql://localhost:5433/banco","postgres","root");
            st = conecta.prepareStatement("INSERT INTO senha VALUES(?,?)");
            st.setString(1,nome);
            st.setString(2,senha);
            st.executeUpdate();%>
            <div class="card">
                <div class="circle">
                <img src="bd.png" alt="bd" class="logo">
            </div>
                <img src="bd.png" alt="bd" class="product_img" >
            <div class="content">
                <h2>Banco de Dados</h2>
                <p>Senha Cadastrada com Sucesso !!!</p>
                <a href="menu.jsp">Voltar para o Menu</a>
            </div>
            </div><%
            } catch (Exception x){
                out.print(x.getMessage());
            }
            %>
    </body>
</html>
