DEFINE VARIABLE iSig AS INTEGER    NO-UNDO.

iSig = 1. 

FOR EACH valle.Articulo WHERE valle.Articulo.IdCategoria = 1:
    FOR EACH valle.Inventario WHERE valle.Inventario.IdArticulo = valle.Articulo.IdArticulo AND valle.Inventario.Stat = 1:
        CREATE base.Articulo.
        ASSIGN base.Articulo.IdArticulo = iSig
            base.Articulo.IdCategoria = valle.Articulo.IdCategoria 
            base.Articulo.CodBar = valle.Articulo.CodBar 
            base.Articulo.Nombre = valle.Articulo.Nombre + " " + valle.Inventario.Variedad
            base.Articulo.Unidad = valle.Articulo.Unidad
            base.Articulo.Precio = valle.Inventario.PrecioLista 
            base.Articulo.Mayoreo = valle.Inventario.PrecioMin
            base.Articulo.Stat = valle.Articulo.Stat 
            base.Articulo.Imagen = valle.Articulo.Imagen. 
        iSig = iSig + 1.
    END.
END.
