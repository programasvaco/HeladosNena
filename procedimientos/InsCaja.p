DEFINE INPUT  PARAMETER ipCant AS DECIMAL    NO-UNDO.
DEFINE INPUT  PARAMETER ipRef AS CHARACTER  NO-UNDO.
DEFINE INPUT  PARAMETER ipFecha AS DATE       NO-UNDO.
DEFINE INPUT  PARAMETER ipHora AS CHARACTER  NO-UNDO.
DEFINE INPUT  PARAMETER ipCaj AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipTip AS INTEGER    NO-UNDO.

/*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */

DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
DEFINE VARIABLE iTic AS INTEGER    NO-UNDO.

FIND FIRST Ticket WHERE Ticket.IdTicket = INTEGER(ipRef) NO-LOCK NO-ERROR.
IF AVAILABLE Ticket THEN
    iTic = Ticket.IdTicket.
ELSE 
    iTic = 0.

RUN ObtenSiguiente.p (INPUT "Caja", OUTPUT sigue).

CREATE Caja.
ASSIGN Caja.IdCaja = sigue + 1
    Caja.Fecha = ipFecha
    Caja.Hora = ipHora
    Caja.Cantidad = ipCant
    Caja.IdCajon = ipCaj
    Caja.Referencia = ipRef
    Caja.IdTicket = iTic
    Caja.Tipo = ipTip
    Caja.Stat = 1.

RUN IncrementaSiguiente.p (INPUT "Caja").

FIND FIRST Cajon WHERE Cajon.IdCajon = ipCaj SHARE-LOCK NO-ERROR.
IF AVAILABLE Cajon THEN DO:
    IF ipTip = 1 THEN DO:
        UPDATE Cajon.Saldo = Cajon.Saldo + ipCant.
    END.
    ELSE DO:
        UPDATE Cajon.Saldo = Cajon.Saldo - ipCant.
    END.
END.
