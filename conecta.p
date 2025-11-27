DEFINE NEW GLOBAL SHARED VARIABLE cParam AS CHARACTER  NO-UNDO.
DEFINE VARIABLE hMenu AS HANDLE     NO-UNDO.

cParam = "-db base -H localhost -N tcp -S 8070".

CONNECT VALUE(cParam) NO-ERROR.
IF ERROR-STATUS:ERROR THEN DO:
    MESSAGE "No se puede conectar con la base de datos," SKIP "contacte al administrador"
        VIEW-AS ALERT-BOX ERROR BUTTONS OK.
    QUIT.
END.

RUN c:\pos\ventanas\MENUCJ.w PERSISTENT SET hMenu.

WAIT-FOR CLOSE OF hMenu.
DISCONNECT base.
QUIT.
