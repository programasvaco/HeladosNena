DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

sigue = 130.
    
FOR EACH valle.Articulo WHERE valle.Articulo.IdCategoria = 4:
    FOR EACH valle.Inventario WHERE valle.Inventario.IdArticulo = valle.Articulo.IdArticulo AND valle.Inventario.Stat = 1:
        CREATE base.Articulo.
        ASSIGN base.Articulo.IdArticulo = sigue 
            base.Articulo.IdCategoria = valle.Articulo.IdCategoria 
            base.Articulo.CodBar = valle.Articulo.CodBar 
            base.Articulo.Unidad = valle.Articulo.Unidad
            base.Articulo.Nombre = valle.Articulo.Nombre + " " + valle.Inventario.Variedad
            base.Articulo.Imagen = valle.Articulo.Imagen
            base.Articulo.Mayoreo = valle.Inventario.PrecioMin
            base.Articulo.Precio = valle.Inventario.PrecioLista
            base.Articulo.Stat = 1.
                          
        sigue = sigue + 1.
    END.
END.
