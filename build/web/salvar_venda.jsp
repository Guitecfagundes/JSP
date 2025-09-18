

<%@page import="java.text.SimpleDateFormat"%>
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
            int codigo, codigo_produto;
            Double valor;
            String  codigo_cliente, comentario, data;
            
            
           
            
            codigo = Integer.parseInt(request.getParameter("codigo"));
            codigo_produto = Integer.parseInt(request.getParameter("codigo_produto"));
            codigo_cliente = request.getParameter("codigo_cliente");
            data = request.getParameter("data");  
            valor = Double.parseDouble(request.getParameter("valor"));
            comentario = request.getParameter("comentario");
            
            SimpleDateFormat formato = new SimpleDateFormat("dd/MM/yyyy");
            java.util.Date  dataf = formato.parse(data);
            long D = dataf.getTime();             
            java.sql.Date datac = new java.sql.Date(D);
            
            try{
            
            Connection conecta;
            PreparedStatement st;
            //Class.forName("com.mysql.cj.jdbc.Driver");
            Class.forName("org.postgresql.Driver");
            //conecta = DriverManager.getConnection("jdbc:mysql://localhost:3306/banco","root","root");
            conecta = DriverManager.getConnection("jdbc:postgresql://localhost:5433/banco","postgres","root");
            st = conecta.prepareStatement("INSERT INTO venda VALUES(?,?,?,?,?,?)");
            st.setInt(1,codigo);
            st.setInt(2,codigo_produto);
            st.setString(3,codigo_cliente);
            st.setDate(4,datac);
            st.setDouble(5,valor);
            st.setString(6,comentario);
            st.executeUpdate();%>
            <div class="card">
                <div class="circle">
                <img src="bd.png" alt="bd" class="logo">
            </div>
                <img src="bd.png" alt="bd" class="product_img" >
            <div class="content">
                <h2>Banco de Dados</h2>
                <p>Venda Cadastrado com Sucesso !!!</p>
                <a href="menu.jsp">Voltar para o Menu</a>
            </div>
            </div><%
            } catch (Exception x){
                out.print(x.getMessage());
            }
            %>
    </body>
</html>


