DEFINE VARIABLE cDest AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cArcExt AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cExt AS CHARACTER  NO-UNDO.

FUNCTION BsqExt RETURNS CHARACTER
  ( INPUT pcString AS CHARACTER )  FORWARD.

FOR EACH Articulo WHERE Articulo.Imagen <> "".

    cArcExt = BsqExt(Articulo.Imagen).
    cDest = "c:\pos\imagenes\" + Articulo.Nombre + Articulo.variedad + cArcExt.
    OS-COPY VALUE(Articulo.Imagen) VALUE(cDest). 
END.

/* ************************  Function Implementations ***************** */

FUNCTION BsqExt RETURNS CHARACTER
  ( INPUT pcString AS CHARACTER ) :
/*------------------------------------------------------------------------------
  Purpose:  
    Notes:  
------------------------------------------------------------------------------*/
    DEFINE VARIABLE iChar AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iPos AS INTEGER    NO-UNDO.
    DEFINE VARIABLE cChar AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE lPunto AS LOGICAL INITIAL FALSE    NO-UNDO.
    DEFINE VARIABLE cExte AS CHARACTER INITIAL ""  NO-UNDO.
    
    /* busca el último punto recorre la cadena desde atras */
    DO iChar = 0 TO LENGTH(pcString):

        IF NOT lPunto THEN DO:
            iPos = LENGTH(pcString) - iChar.
            cChar = SUBSTRING(pcString, iPos, 1). 
            IF ASC(cChar) <> 46 THEN 
                cExte = cChar + cExte.
            ELSE DO:
                cExte = cChar + cExte.
                lPunto = TRUE.
            END.
        END.
    END.

    RETURN cExte.   /* Function return value. */

END FUNCTION.
