DEFINE INPUT  PARAMETER IpArt AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER IpCan AS DECIMAL    NO-UNDO.
DEFINE INPUT  PARAMETER IpFec AS DATE       NO-UNDO.
DEFINE INPUT  PARAMETER IpMov AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER IpCP AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER IpRef AS CHARACTER    NO-UNDO.
DEFINE INPUT  PARAMETER IpPre AS DECIMAL    NO-UNDO.
DEFINE INPUT  PARAMETER IpCos AS DECIMAL    NO-UNDO.
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

/*RUN AfectaKardex.p (lote, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/

RUN ObtenSiguiente.p (INPUT "Kardex", OUTPUT sigue).

FIND FIRST Movimiento WHERE Movimiento.IdMovimiento = IpMov NO-LOCK.

CREATE Kardex.
ASSIGN Kardex.costo = IpCos
    Kardex.Fecha = IpFec
    Kardex.IdLote = IpArt
    Kardex.CliPro = IpCP
    Kardex.IdKar = (sigue + 1)
    Kardex.Cant = IpCan
    Kardex.IdMovimiento = Movimiento.IdMovimiento
    Kardex.precio = IpPre
    Kardex.referencia = IpRef.

RUN IncrementaSiguiente.p (INPUT "Kardex").
FIND FIRST Inventario WHERE Inventario.IdLote = IpArt SHARE-LOCK NO-ERROR.
IF AVAILABLE Inventario THEN DO:
    IF IpMov >= 50  THEN
        UPDATE Inventario.Existencia = Inventario.Existencia - IpCan.
    IF IpMov < 50 THEN
        UPDATE Inventario.Existencia = Inventario.Existencia + IpCan.
    RELEASE Inventario.
END.
RELEASE Kardex.
