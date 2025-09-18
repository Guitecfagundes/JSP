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
        <title>PRODUTOS</title>
        
    </head>
    <body >
<form class="form-horizontal" action="confirmar_excluir.jsp">
<fieldset>

<!-- Form Name -->
<legend>EXCLUIR PRODUTOS</legend>

<div class="card">
    <div class="circle">
    <img src="bd.png" alt="bd" class="logo" width="250" height="205">
    </div>
                
</div>

<!-- Text input-->
<div class="form-group">
  <label class="col-md-4 control-label" for="codigo">Digite o Código para exclusão</label>  
  <div class="col-md-4">
  <input id="codigo" name="codigo" placeholder="Código" class="form-control input-md" required="" type="text">
    
  </div>
</div>

<!-- Button -->
<div class="form-group">
  <label class="col-md-4 control-label" for="salvar"></label>
  <div class="col-md-4">
    <button id="excluir" name="excluir" class="btn btn-primary">Excluir</button>
  </div>
  </div>

</fieldset>
</form>


</body>
</html>