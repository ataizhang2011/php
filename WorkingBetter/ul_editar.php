<ul>
    <li id="li_x">
        <span><?= $tarea['nombre_tarea'] ?></span>
        <div id="pencil_x">
            <div>
                <form action="main_editar.php" method="POST">
                    <input type="hidden" name="id_tarea" value="<?= $tarea['id_tarea'] ?>">
                    <button type="submit" class="btn"><i class="bi bi-pencil-fill color_adaptado"></i></button>
                </form>
            </div>
            <div>
                <form action="delete.php" method="POST">
                    <input type="hidden" name="id_tarea" value="<?= $tarea['id_tarea'] ?>">
                    <button type="submit" class="btn">X</button>
                </form>
            </div>
        </div>
    </li>
    <?php if($tarea['id_tarea'] == $id_editar) { ?>
    <div id="editar_tarea">
        <form action="editar.php" method="POST" name="form_editar" id="form_editar">
            <input type="hidden" name="id_tarea" value="<?= $tarea['id_tarea'] ?>">
            <div>
                <label for="proyecto" name="proyecto">Nombre proyecto:</label><br>
                <input type="text" name="proyecto" id="proyecto" value="<?= $tarea['nombre_proyecto'] ?>">
            </div>
            <div>
                <label for="descripcion" name="descripcion">Descripcion:</label><br>
                <textarea id="descripcion" name="descripcion"><?= $tarea['descripcion_tarea'] ?></textarea>
                <!-- <input type="text" name="descripcion" id="descripcion" value="<?= $tarea['descripcion_tarea'] ?>"> -->
            </div>
            <!-- <div>
                <label for="tipo" name="tipo">Tipo:</label><br>
                <input list="tipo" name="tipo" placeholder="Eligir el tipo"/> 
                <datalist id="tipo">
                    <option value="frontend">frontend</option>
                    <option value="backend">backend</option>
                    <option value="diseñado">diseñado</option>
                    <option value="fotografia">fotografia</option>
                    <option value="database">database</option>
                </datalist>
            </div> -->
            <div>
                <label for="estado" name="estado">Estado:</label><br>
                <input list="estado" name="estado" placeholder="Eligir el estado"/>
                <datalist id="estado">
                    <option value="pendiente">pendiente</option>
                    <option value="en curso">en curso</option>
                    <option value="finalizado">finalizado</option>
                </datalist>
            </div>
            <div>
                <label for="usuario" name="usuario">Asigned to:</label><br>
                <input list="usuario" name="usuario" placeholder="Eligir un usuario"/>  
                    <datalist id="usuario">
                    <?php foreach ($usuarios as $usuario) : ?>
                        <option value="<?= $usuario['usuario'] ?>"><?= $usuario['usuario'] ?></option>
                    <?php endforeach; ?>
                    </datalist>
            </div>
            <?php if($error_editar) : ?>
                <p id="error_editar"><?= $error_editar ?></p>
            <?php endif; ?>
            <div class="btn_cc">
                <button type="submit">Confirmar</button><br>
                <a href="main.php">Cancelar</a>
            </div>
        </form>
    </div>
    <?php } else { ?>
    <li><?= $tarea['descripcion_tarea'] ?></li>
    <li><span><?= $tarea['nombre_estado'] ?></span><span><small> | <?= $tarea['fecha_actua'] ?></small></span></li>
    <li id="li_pro"><span><?= $tarea['nombre_proyecto'] ?></span><span><?= $tarea['assigned_to'] ?></span></li>
    <?php }; ?>
</ul>