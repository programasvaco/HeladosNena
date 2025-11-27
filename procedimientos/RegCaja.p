DEFINE INPUT  PARAMETER ipCant AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipTipo AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipCte  AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipFecha AS DATE       NO-UNDO.
DEFINE INPUT  PARAMETER ipImpor AS LOGICAL    NO-UNDO.
DEFINE INPUT  PARAMETER ipTic AS INTEGER    NO-UNDO.
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

/*RUN RegCaja.p (INPUT Cantidad, Tipo(1-Aumenta, 2-Disminuye), Cliente, Fecha, Importe, Ticket).*/

RUN ObtenSiguiente.p (INPUT "Plasticos", OUTPUT sigue).
CREATE Plasticos.
ASSIGN Plasticos.Cantidad = ipCant
    Plasticos.Fecha = ipFecha
    Plasticos.IdCliente = ipCte
    Plasticos.IdPla = sigue + 1
    Plasticos.TipoMov = ipTipo
    Plasticos.Importe = ipImpor
    Plasticos.IdTicket = ipTic.

RUN IncrementaSiguiente.p (INPUT "Plasticos").

FIND FIRST Cliente WHERE Cliente.IdCliente = ipCte SHARE-LOCK NO-ERROR.
IF AVAILABLE Cliente THEN DO :
    IF ipTipo = 1 THEN DO:
        UPDATE Cliente.SaldoCajas = Cliente.SaldoCajas + Plasticos.Cantidad.
        RUN AfeKardexCj.p (INPUT "Venta " + STRING(Plasticos.IdTicket), Plasticos.Fecha, Plasticos.Cantidad, Plasticos.IdCliente, Plasticos.Importe, Plasticos.IdTicket, 2).
    END.
    IF ipTipo = 2 THEN DO:
        UPDATE Cliente.SaldoCajas = Cliente.SaldoCajas - Plasticos.Cantidad.
        RUN AfeKardexCj.p (INPUT "Venta " + STRING(Plasticos.IdTicket), Plasticos.Fecha, Plasticos.Cantidad, Plasticos.IdCliente, Plasticos.Importe, Plasticos.IdTicket, 1).
    END.
END.
RELEASE Cliente.
