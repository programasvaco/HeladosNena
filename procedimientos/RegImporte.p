DEFINE INPUT  PARAMETER ipCte AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipFec AS DATE       NO-UNDO.
DEFINE INPUT  PARAMETER ipCant AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipImpo AS DECIMAL    NO-UNDO.
DEFINE INPUT  PARAMETER ipTic AS INTEGER    NO-UNDO.
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.

/* Run RegImporte.p (INPUT cliente, fecha, cantidad, Importe, Ticket). */

hora = STRING(TIME,"HH:MM").

RUN ObtenSiguiente.p (INPUT "Importe", OUTPUT sigue).
CREATE Importes.
ASSIGN Importes.Cantidad = ipCant
    Importes.Fecha = ipFec
    Importes.IdCliente = ipCte
    Importes.IdImporte = sigue + 1
    Importes.Importe = ipImpo
    Importes.IdTicket = ipTic.

RUN IncrementaSiguiente.p (INPUT "Importe").

RUN InsCaja.p (INPUT Importes.Importe, "Importe de Caja " + string(Importes.IdImporte), Importes.Fecha, hora, giCajon, 1).
