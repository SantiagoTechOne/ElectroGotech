<?php
session_start();
include "../conexion.php";
$id_user = $_SESSION['idUser'];
$permiso = "productos";
$sql = mysqli_query($conexion, "SELECT p.*, d.* FROM permisos p INNER JOIN detalle_permisos d ON p.id = d.id_permiso WHERE d.id_usuario = $id_user AND p.nombre = '$permiso'");
$existe = mysqli_fetch_all($sql);
if (empty($existe) && $id_user != 1) {
    header('Location: permisos.php');
}
if (!empty($_POST)) {
    $alert = "";
    $id = $_POST['id'];
    $codigo = $_POST['codigo'];
    $producto = $_POST['producto'];
    $precio = $_POST['precio'];
    $cantidad = $_POST['cantidad'];
    $categorias = $_POST['categoria'];
    $proveedor = $_POST['proveedor'];
    $servicio = $_POST['servicio'];
    $fechaingreso = $_POST['fecha_ingreso'];
    $imagen = $_FILES['imagen']['name'];
$tmp = $_FILES['imagen']['tmp_name'];
$nombreImagen = time() . "_" . $imagen;
$ruta = "../assets/img/productos/" . $nombreImagen;
    if (empty($codigo) || empty($producto) || empty($categorias) || empty($proveedor)  || empty($servicio) || empty($precio) || $precio <  0 || empty($cantidad) || $cantidad <  0) {
        $alert = '<div class="alert alert-warning alert-dismissible fade show" role="alert">
                        Todo los campos son obligatorios
                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>';
    } else {
        if (empty($id)) {
            $query = mysqli_query($conexion, "SELECT * FROM producto WHERE codigo = '$codigo'");
            $result = mysqli_fetch_array($query);
            if ($result > 0) {
                $alert = '<div class="alert alert-warning alert-dismissible fade show" role="alert">
                        El codigo ya existe
                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>';
            } else {
                if(move_uploaded_file($tmp, $ruta)){

    echo "Imagen subida correctamente";

}else{

    echo "Error al subir imagen";

}

$query_insert = mysqli_query($conexion, "
INSERT INTO producto(
codigo,
nomproducto,
precio,
existencia,
id_proveedor,
id_servicio,
id_categoria,
fecha_ingreso,
imagen
)
VALUES(
'$codigo',
'$producto',
'$precio',
'$cantidad',
$proveedor,
$servicio,
$categorias,
'$fechaingreso',
'$nombreImagen'
)
");
                if ($query_insert) {
                    $alert = '<div class="alert alert-success alert-dismissible fade show" role="alert">
                        Producto registrado
                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>';
                } else {
                    $alert = '<div class="alert alert-danger" role="alert">
                    Error al registrar el producto
                  </div>';
                }
            }
        } else {
            if(!empty($_FILES['imagen']['name'])){

    $imagen = $_FILES['imagen']['name'];

    $tmp = $_FILES['imagen']['tmp_name'];

    $nombreImagen = time() . "_" . $imagen;

    $ruta = "../assets/img/productos/" . $nombreImagen;

    move_uploaded_file($tmp, $ruta);

    $query_update = mysqli_query($conexion, "
    
    UPDATE producto SET
    
    codigo = '$codigo',
    nomproducto = '$producto',
    precio = '$precio',
    existencia = '$cantidad',
    id_categoria = '$categorias',
    id_proveedor = '$proveedor',
    id_servicio = '$servicio',
    fecha_ingreso = '$fechaingreso',
    imagen = '$nombreImagen'

    WHERE codproducto = $id

    ");

}else{

    $query_update = mysqli_query($conexion, "
    
    UPDATE producto SET
    
    codigo = '$codigo',
    nomproducto = '$producto',
    precio = '$precio',
    existencia = '$cantidad',
    id_categoria = '$categorias',
    id_proveedor = '$proveedor',
    id_servicio = '$servicio',
    fecha_ingreso = '$fechaingreso'

    WHERE codproducto = $id

    ");

}
            if ($query_update) {
                $alert = '<div class="alert alert-success alert-dismissible fade show" role="alert">
                        Producto Modificado
                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>';
            } else {
                $alert = '<div class="alert alert-warning alert-dismissible fade show" role="alert">
                        Error al modificar
                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>';
            }
        }
    }
}
include_once "includes/header.php";
?>
<div class="card shadow-lg">
    <div class="card-body">
        <div class="row">
            <div class="col-md-12">
                <div class="card shadow-lg">
                    <div class="card-header bg-primary text-white">
                        Productos
                    </div>
                    <div class="card-body">
                        <form action="" method="post" enctype="multipart/form-data" autocomplete="off" id="formulario">
                            <?php echo isset($alert) ? $alert : ''; ?>
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label for="codigo" class=" text-dark font-weight-bold"><i class="fas fa-barcode"></i> Código de Barras</label>
                                        <input type="text" placeholder="Ingrese código de barras" name="codigo" id="codigo" class="form-control">
                                        <input type="hidden" id="id" name="id">
                                    </div>
                                </div>
                                <div class="col-md-5">
                                    <div class="form-group">
                                        <label for="producto" class=" text-dark font-weight-bold">Producto</label>
                                        <input type="text" placeholder="Ingrese nombre del producto" name="producto" id="producto" class="form-control">
                                    </div>
                                </div>
                                <div class="col-md-2">
                                    <div class="form-group">
                                        <label for="precio" class=" text-dark font-weight-bold">Precio</label>
                                        <input type="text" placeholder="Ingrese precio" class="form-control" name="precio" id="precio">
                                    </div>
                                </div>
                                <div class="col-md-2">
                                    <div class="form-group">
                                        <label for="cantidad" class=" text-dark font-weight-bold">Existencias</label>
                                        <input type="number" placeholder="Ingrese cantidad" class="form-control" name="cantidad" id="cantidad">
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label for="categoria">Categoria</label>
                                        <select id="categoria" class="form-control" name="categoria" required>
                                            <?php
                                            $query_categoria = mysqli_query($conexion, "SELECT * FROM categorias");
                                            while ($datos = mysqli_fetch_assoc($query_categoria)) { ?>
                                                <option value="<?php echo $datos['id'] ?>"><?php echo $datos['categoria'] ?></option>
                                            <?php } ?>
                                        </select>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label for="proveedor">Proveedor</label>
                                        <select id="proveedor" class="form-control" name="proveedor" required>
                                            <?php
                                            $query_proveedor = mysqli_query($conexion, "SELECT * FROM proveedores");
                                            while ($datos = mysqli_fetch_assoc($query_proveedor)) { ?>
                                                <option value="<?php echo $datos['id'] ?>"><?php echo $datos['proveedor'] ?></option>
                                            <?php } ?>
                                        </select>
                                    </div>
                                </div>
                                <input type="hidden" name="servicio" value="1">
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <input id="accion" class="form-check-input" type="checkbox" name="accion" value="si">
                                        <label for="fecha_ingreso">Fecha</label>
                                        <input id="fecha_ingreso" class="form-control" type="date" name="fecha_ingreso">
                                    </div>
                                </div>
                              <div class="col-md-6">

    <div class="form-group">

        <label class="text-dark font-weight-bold d-block">
            Imagen Producto
        </label>

        <!-- Input oculto -->
        <input type="file"
               name="imagen"
               id="imagen"
               accept="image/*"
               style="display:none;">

        <!-- Botón personalizado -->
        <label for="imagen"
               class="btn btn-info">

            <i class="fas fa-image"></i>
            Seleccionar Imagen

        </label>

        <!-- Vista previa -->
        <div style="margin-top:15px;">

            <img id="preview"
                 src="../assets/img/productos/default.jpg"
                 style="
                    width:140px;
                    height:140px;
                    object-fit:cover;
                    border-radius:12px;
                    border:2px solid #ccc;
                 ">

        </div>

    </div>

</div>
                                <div class="col-md-6">
                                    <input type="submit" value="Registrar" class="btn btn-primary" id="btnAccion">
                                    <input type="button" value="Nuevo" onclick="limpiar()" class="btn btn-success" id="btnNuevo">
                                </div>
                            </div>

                        </form>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-12">
            <div class="table-responsive">
                <table class="table table-striped table-bordered" id="tbl">
                    <thead class="thead-dark">
                        <tr>
                            <th>#</th>
                            <th>Código</th>
                            <th>Producto</th>
                            <th>categoria</th>
                            <th>Proveedores</th>
                            <th>Precio</th>
                            <th>Existencias</th>
                            <th>Fecha</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        include "../conexion.php";

                        $query = mysqli_query($conexion, "SELECT p.*, c.categoria, pv.proveedor
FROM producto p
INNER JOIN categorias c ON p.id_categoria = c.id
INNER JOIN proveedores pv ON p.id_proveedor = pv.id");
                        $result = mysqli_num_rows($query);
                        if ($result > 0) {
                            while ($data = mysqli_fetch_assoc($query)) { ?>
                                <tr>
                                    <td><?php echo $data['codproducto']; ?></td>
                                    <td><?php echo $data['codigo']; ?></td>
                                    <td><?php echo $data['nomproducto']; ?></td>
                                    <td><?php echo $data['categoria']; ?></td>
                                    <td><?php echo $data['proveedor']; ?></td>
                                    <td><?php echo $data['precio']; ?></td>
                                    <td><?php echo $data['existencia']; ?></td>
                                    <td><?php echo $data['fecha_ingreso']; ?></td>
                                    <td>
                                        <a href="#" onclick="editarProducto(<?php echo $data['codproducto']; ?>)" class="btn btn-primary"><i class='fas fa-edit'></i></a>

                                        <form action="eliminar_producto.php?id=<?php echo $data['codproducto']; ?>" method="post" class="confirmar d-inline">
                                            <button class="btn btn-danger" type="submit"><i class='fas fa-trash-alt'></i> </button>
                                        </form>
                                    </td>
                                </tr>
                        <?php }
                        } ?>
                    </tbody>

                </table>
            </div>
        </div>
    </div>
</div>
<script>

document.getElementById("imagen").addEventListener("change", function(e){

    const archivo = e.target.files[0];

    if(archivo){

        const reader = new FileReader();

        reader.onload = function(event){

            document.getElementById("preview").src = event.target.result;

        }

        reader.readAsDataURL(archivo);

    }

});

</script>
<?php include_once "includes/footer.php"; ?>