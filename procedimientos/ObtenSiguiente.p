DEFINE INPUT PARAMETER IpDoc AS CHARACTER NO-UNDO.
DEFINE OUTPUT PARAMETER opcons AS INTEGER NO-UNDO.

FIND FIRST Siguientes WHERE siguientes.Documento = IpDoc SHARE-LOCK NO-ERROR.

IF AVAILABLE Siguientes THEN
        ASSIGN opcons = siguientes.Siguiente.
ELSE DO:
        CREATE Siguientes.
        UPDATE siguientes.Documento = IpDoc
            siguientes.Siguiente = 0.
        ASSIGN opcons = siguientes.Siguiente.
END.
RELEASE Siguientes.


