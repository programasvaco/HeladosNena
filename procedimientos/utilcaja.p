DEFINE VARIABLE SALDO AS DECIMAL    NO-UNDO.
/*DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.*/
DEFINE INPUT  PARAMETER iCajon AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER DIA AS DATE       NO-UNDO.
/*DEFINE VARIABLE DIA AS DATE       NO-UNDO.*/
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

SALDO = 0.

RUN ObtenSiguiente.p (INPUT "Corte", OUTPUT sigue).
CREATE Corte.
ASSIGN Corte.FechaCorte = DIA
    Corte.IdCajon = iCajon
    Corte.IdCorte = sigue + 1 
    Corte.Stat = 1.
RUN IncrementaSiguiente.p (INPUT "Corte").

FOR EACH Caja WHERE Caja.IdCorte = 0 AND Caja.Fecha = DIA AND Caja.IdCajon = iCajon SHARE-LOCK:
    IF Caja.Tipo = 1 THEN DO:
        SALDO = SALDO + Caja.Cantidad.
        UPDATE Caja.IdCorte = Corte.IdCorte.
        FIND FIRST Ticket WHERE Ticket.IdTicket = integer(Caja.Referencia) NO-LOCK NO-ERROR.
        IF NOT AVAILABLE Ticket THEN DO:
            CREATE DetCorte.
            ASSIGN DetCorte.IdCorte = Corte.IdCorte
                DetCorte.IdArticulo = 0
                DetCorte.IdCategoria = 0
                DetCorte.Referencia = Caja.Referencia
                DetCorte.TotalVta = Caja.Cantidad.
        END.
        ELSE DO:
            FOR EACH DetTicket WHERE DetTicket.IdTicket = integer(Caja.Referencia):
                FIND FIRST DetCorte WHERE DetCorte.IdCorte = Corte.IdCorte AND DetCorte.IdArticulo = DetTicket.IdArticulo SHARE-LOCK NO-ERROR.
                IF AVAILABLE DetCorte THEN DO:
                    UPDATE DetCorte.TotalVta = DetCorte.TotalVta + (DetTicket.Cantidad * DetTicket.Precio).
                END.
                ELSE DO:
                    CREATE DetCorte.
                    ASSIGN DetCorte.IdCorte = Corte.IdCorte
                        DetCorte.IdArticulo = DetTicket.IdArticulo
                        DetCorte.TotalVta = (DetTicket.Cantidad * DetTicket.Precio).
                    FIND FIRST Articulo WHERE Articulo.IdArticulo = DetTicket.IdArticulo NO-LOCK NO-ERROR.
                    IF AVAILABLE Articulo THEN
                        UPDATE DetCorte.IdCategoria = Articulo.IdCategoria.
                END.
            END.
        END.
    END.
    ELSE DO:
        SALDO = SALDO - Caja.Cantidad.
        UPDATE Caja.IdCorte = Corte.IdCorte.
        CREATE DetCorte.
        ASSIGN DetCorte.IdCorte = Corte.IdCorte
            DetCorte.IdArticulo = 0
            DetCorte.IdCategoria = 0
            DetCorte.Referencia = Caja.Referencia
            DetCorte.TotalVta = Caja.Cantidad.
    END.
END.

FIND FIRST Cajon WHERE Cajon.IdCajon = iCajon SHARE-LOCK.
UPDATE Cajon.Saldo = Cajon.Saldo - SALDO.

UPDATE Corte.Saldo = SALDO.

RELEASE caja.
RELEASE corte.
RELEASE cajon.
RELEASE detticket.
