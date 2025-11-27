DEFINE INPUT  PARAMETER ipCajon AS INTEGER    NO-UNDO.
DEFINE OUTPUT PARAMETER opcons AS INTEGER NO-UNDO.

DEFINE VARIABLE mayor AS INTEGER    NO-UNDO.

mayor = 0.
FOR EACH ticket WHERE ticket.fecha = TODAY AND Ticket.IdCajon = ipCajon BY Ticket.folioTicket:
    IF Ticket.folioTicket > mayor THEN DO:
        mayor = Ticket.folioTicket.
    END.
END.

opcons = mayor.
