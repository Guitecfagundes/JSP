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
        <title>Venda</title>
        
    </head>
    <body >
<form class="form-horizontal" action="salvar_venda.jsp">
<fieldset>

<!-- Form Name -->
<legend>VENDA</legend>

<div class="card">
    <div class="circle">
    <img src="bd.png" alt="bd" class="logo" width="250" height="205">
    </div>
                
</div>

<!-- Text input-->
<div class="form-group">
  <label class="col-md-4 control-label" for="codigo">Código</label>  
  <div class="col-md-4">
  <input id="codigo" name="codigo" placeholder="Código" class="form-control input-md" required="" type="text">
    
  </div>
</div>

<!-- Text input-->
<div class="form-group">
    
  <label class="col-md-4 control-label" for="codcliente">Código do produto</label>  
  <div class="col-md-4">
      
  <input id="codigo_produto" name="codigo_produto" placeholder="codproduto" class="form-control input-md" required="" type="text" maxlength="50">
    
  </div>
</div>

<div class="form-group">
  <label class="col-md-4 control-label" for="codcliente">Nome do cliente</label>  
  <div class="col-md-4">
  <input id="codigo_cliente" name="codigo_cliente" placeholder="codcliente" class="form-control input-md" required="" type="text" maxlength="50">
    
  </div>
</div>

<div class="form-group">
  <label class="col-md-4 control-label" for="data">Data</label>  
  <div class="col-md-4">
  <input id="data" name="data" placeholder="data" class="form-control input-md" required="" type="text" maxlength="50">
    
  </div>
</div>

<div class="form-group">
  <label class="col-md-4 control-label" for="valor">Preço</label>  
  <div class="col-md-4">
  <input id="valor" name="valor" placeholder="valor" class="form-control input-md" required="" type="text" maxlength="50">
    
  </div>
</div>


<!-- Text input-->
<div class="form-group">
  <label class="col-md-4 control-label" for="comentario">Comentário</label>  
  <div class="col-md-4">
      <input id="comentario" name="comentario" placeholder="Comentário" class="form-control input-md" required="" type="text" maxlength="100">
    
  </div>
</div>

<!-- Button -->
<div class="form-group">
  <label class="col-md-4 control-label" for="confirmar"></label>
  <div class="col-md-4">
    <button id="confirmar" name="confirmar" class="btn btn-primary">Confirmar pedido</button>
  </div>
  </div>

</fieldset>
</form>


</body>
</html>