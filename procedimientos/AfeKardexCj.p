DEFINE INPUT  PARAMETER ipDesc AS CHARACTER  NO-UNDO.
DEFINE INPUT  PARAMETER ipFecha AS DATE       NO-UNDO.
DEFINE INPUT  PARAMETER ipCantidad AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipCte AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipImporte AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipTicket AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipTipo AS INTEGER    NO-UNDO.
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

/*RUN AfeKardexCj.p (INPUT descripcion, Fecha, canidad, cliente, importe, ticket, tipo(1-entrad 2-salida)). */

RUN ObtenSiguiente.p (INPUT "KardexCj", OUTPUT sigue).
      
CREATE KardexCJ.
ASSIGN KardexCJ.IdKardex = sigue + 1
    KardexCJ.Descripcion = ipDesc
    KardexCJ.Fecha = ipFecha
    KardexCJ.Cantidad = ipCantidad
    KardexCJ.IdCliente = ipCte
    KardexCJ.IdImporte = ipImporte
    KardexCJ.IdTicket = ipTicket
    KardexCJ.TipoMov = ipTipo.

RUN IncrementaSiguiente.p (INPUT "KardexCj").

FIND FIRST ExaCj SHARE-LOCK NO-ERROR.
IF AVAILABLE ExaCj THEN DO:
    CASE KardexCJ.TipoMov:
        WHEN 1 THEN
            ExaCj.ExistenciaCj = ExaCj.ExistenciaCj + KardexCJ.Cantidad.
        WHEN 2 THEN
            ExaCj.ExistenciaCj = ExaCj.ExistenciaCj - KardexCJ.Cantidad.
    END CASE.
END.

