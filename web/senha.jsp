

<%@page import="java.io.InputStream"%>
<%@page import="java.sql.Blob"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.ResultSet"%>

<%@page import="java.awt.Image"%>
<%@page import="java.util.Date"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>


<!DOCTYPE html> 

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
            String nome = request.getParameter("nome");
            String senha = request.getParameter("senha");
            
             // Lógica de validação (exemplo com banco de dados)
            String mensagem = "";
            
        try {
            
            
        // Cria a conexão com o banco de dados (substitua pelos seus dados)
        //Class.forName("com.mysql.cj.jdbc.Driver");
         Class.forName("org.postgresql.Driver");
        Connection conexao;
        //conexao = DriverManager.getConnection("jdbc:mysql://localhost:3306/banco","root","root");
        conexao = DriverManager.getConnection("jdbc:postgresql://localhost:5433/banco","postgres","root");
        // Cria a consulta SQL para verificar se o usuário existe e a senha está correta
        PreparedStatement stmt = conexao.prepareStatement("SELECT * FROM senha WHERE nome = ? AND senha = ?");
        stmt.setString(1, nome);
        stmt.setString(2, senha);

        // Executa a consulta e verifica se houve resultados
        ResultSet rs = stmt.executeQuery();

        if (rs.next()) {
            // Usuário e senha corretos, redireciona para uma página de sucesso
            mensagem = "Login bem-sucedido!";
             response.sendRedirect("menu.jsp");
        } else {
            // Senha incorreta, mostra mensagem de erro
            %>
           <link href="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
            <script src="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.min.js"></script>
            <script src="//cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
            <!------ Include the above in your HEAD tag ---------->
            <link rel="stylesheet" href="acesso.css">
            <div style="text-align: center;"> <font color="white" size="100" align="center">Acesso</font> </div>
            <div style="text-align: center;">
                <font color="white" size="50" align="center">Senha incorreta</font> </div>
            <div id="circle">
                <div class="loader">
                <div class="loader">
                <div class="loader">
                <div class="loader">

                        </div>
                    </div>
                </div>
            </div>
            </div> <%
        }
    } catch (ClassNotFoundException | SQLException e) {
        mensagem = "Erro ao conectar com o banco de dados: " + e.getMessage();
    }
                       
                                    
    %>
    </body>
</html>
