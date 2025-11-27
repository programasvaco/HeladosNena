DEFINE INPUT PARAMETER ipDoc AS CHARACTER NO-UNDO.
DEFINE VARIABLE TempCons AS INTEGER    NO-UNDO.

FIND FIRST Siguientes WHERE siguientes.Documento = IpDoc SHARE-LOCK NO-ERROR.

IF AVAILABLE Siguientes THEN DO:
    TempCons = siguientes.Siguiente.
    tempcons = tempcons + 1.
    UPDATE 
        siguientes.Siguiente = tempcons.
    RELEASE Siguientes.
END.
ELSE DO:
    CREATE Siguientes.
    UPDATE
       siguientes.Documento = IpDoc
       siguientes.Siguiente = 1.
    RELEASE Siguientes.
END.

