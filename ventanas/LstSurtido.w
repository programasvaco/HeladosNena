&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpLstSur NO-UNDO LIKE LstSurtir
       FIELD NomArt AS CHARACTER.


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _DEFINITIONS C-Win 
/*------------------------------------------------------------------------

  File: 

  Description: 

  Input Parameters:
      <none>

  Output Parameters:
      <none>

  Author: 

  Created: 

------------------------------------------------------------------------*/
/*          This .W file was created with the Progress AppBuilder.      */
/*----------------------------------------------------------------------*/

/* Create an unnamed pool to store all the widgets created 
     by this procedure. This is a good default which assures
     that this procedure's triggers and internal procedures 
     will execute in this procedure's storage, and that proper
     cleanup will occur on deletion of the procedure. */

CREATE WIDGET-POOL.

/* ***************************  Definitions  ************************** */
DEFINE SHARED VARIABLE cParam AS CHARACTER  NO-UNDO.
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */
DEFINE VARIABLE lProdu AS LOGICAL INITIAL TRUE   NO-UNDO.
DEFINE VARIABLE cAgreg AS CHARACTER  NO-UNDO.
DEFINE VARIABLE iAcampo AS INTEGER    NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-1

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES TmpLstSur

/* Definitions for BROWSE BROWSE-1                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-1 TmpLstSur.NomArt TmpLstSur.Cantidad 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-1 
&Scoped-define QUERY-STRING-BROWSE-1 FOR EACH TmpLstSur NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-1 OPEN QUERY BROWSE-1 FOR EACH TmpLstSur NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-1 TmpLstSur
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-1 TmpLstSur


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-1}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS FFecha BROWSE-1 BtnModifica BtnGuardar ~
BtnSalir 
&Scoped-Define DISPLAYED-OBJECTS FFecha 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnGuardar 
     LABEL "Guardar" 
     SIZE 12 BY 2.62.

DEFINE BUTTON BtnModifica 
     LABEL "Modificar" 
     SIZE 12 BY 2.62.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 12 BY 2.62.

DEFINE VARIABLE FFecha AS DATE FORMAT "99/99/99":U 
     LABEL "Fecha" 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1 NO-UNDO.

DEFINE BUTTON BtnCEFA 
     LABEL "CE" 
     SIZE 13 BY 5.48
     FONT 9.

DEFINE BUTTON BtnGrdPro 
     LABEL "Enter" 
     SIZE 13 BY 5.48
     FONT 9.

DEFINE BUTTON BUTTON-44 
     LABEL "1" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-45 
     LABEL "2" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-46 
     LABEL "3" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-47 
     LABEL "4" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-48 
     LABEL "5" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-49 
     LABEL "6" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-50 
     LABEL "7" 
     SIZE 13 BY 2.62
     BGCOLOR 14 FONT 9.

DEFINE BUTTON BUTTON-51 
     LABEL "8" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-52 
     LABEL "9" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-53 
     LABEL "0" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-54 
     LABEL "." 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-71 
     LABEL "<<" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE VARIABLE Fcantidad AS DECIMAL FORMAT "->>,>>9.999":U INITIAL 0 
     LABEL "Cantidad" 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FNomArt AS CHARACTER FORMAT "X(256)":U 
     LABEL "Artículo" 
     VIEW-AS FILL-IN 
     SIZE 76 BY 1.43
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-1 FOR 
      TmpLstSur SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-1 C-Win _STRUCTURED
  QUERY BROWSE-1 NO-LOCK DISPLAY
      TmpLstSur.NomArt COLUMN-LABEL "Artículo" FORMAT "X(30)":U
            WIDTH 68.2
      TmpLstSur.Cantidad FORMAT "->,>>>>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 94 BY 26.67
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     FFecha AT ROW 1.71 COL 12 COLON-ALIGNED
     BROWSE-1 AT ROW 3.14 COL 7
     BtnModifica AT ROW 3.14 COL 103
     BtnGuardar AT ROW 13.14 COL 104
     BtnSalir AT ROW 27.19 COL 104
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 116.8 BY 30.05.

DEFINE FRAME FRAME-B
     FNomArt AT ROW 1.71 COL 10 COLON-ALIGNED
     Fcantidad AT ROW 3.62 COL 10 COLON-ALIGNED
     BUTTON-50 AT ROW 5.52 COL 12
     BUTTON-51 AT ROW 5.52 COL 26
     BUTTON-52 AT ROW 5.52 COL 40
     BtnCEFA AT ROW 5.52 COL 54
     BUTTON-47 AT ROW 8.38 COL 12
     BUTTON-48 AT ROW 8.38 COL 26
     BUTTON-49 AT ROW 8.38 COL 40
     BUTTON-44 AT ROW 11.24 COL 12
     BUTTON-45 AT ROW 11.24 COL 26
     BUTTON-46 AT ROW 11.24 COL 40
     BtnGrdPro AT ROW 11.24 COL 54
     BUTTON-53 AT ROW 14.1 COL 12
     BUTTON-54 AT ROW 14.1 COL 26
     BUTTON-71 AT ROW 14.1 COL 40
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 10 ROW 9.33
         SIZE 94 BY 19.05
         TITLE "Modifica Producto".


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpLstSur T "?" NO-UNDO base LstSurtir
      ADDITIONAL-FIELDS:
          FIELD NomArt AS CHARACTER
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Articulos por surtir"
         HEIGHT             = 30.05
         WIDTH              = 116.8
         MAX-HEIGHT         = 30.05
         MAX-WIDTH          = 225.4
         VIRTUAL-HEIGHT     = 30.05
         VIRTUAL-WIDTH      = 225.4
         MIN-BUTTON         = no
         MAX-BUTTON         = no
         RESIZE             = no
         SCROLL-BARS        = no
         STATUS-AREA        = no
         BGCOLOR            = ?
         FGCOLOR            = ?
         KEEP-FRAME-Z-ORDER = yes
         THREE-D            = yes
         MESSAGE-AREA       = no
         SENSITIVE          = yes.
ELSE {&WINDOW-NAME} = CURRENT-WINDOW.
/* END WINDOW DEFINITION                                                */
&ANALYZE-RESUME



/* ***********  Runtime Attributes and AppBuilder Settings  *********** */

&ANALYZE-SUSPEND _RUN-TIME-ATTRIBUTES
/* SETTINGS FOR WINDOW C-Win
  VISIBLE,,RUN-PERSISTENT                                               */
/* REPARENT FRAME */
ASSIGN FRAME FRAME-B:FRAME = FRAME DEFAULT-FRAME:HANDLE.

/* SETTINGS FOR FRAME DEFAULT-FRAME
                                                                        */

DEFINE VARIABLE XXTABVALXX AS LOGICAL NO-UNDO.

ASSIGN XXTABVALXX = FRAME FRAME-B:MOVE-AFTER-TAB-ITEM (BtnModifica:HANDLE IN FRAME DEFAULT-FRAME)
       XXTABVALXX = FRAME FRAME-B:MOVE-BEFORE-TAB-ITEM (BtnGuardar:HANDLE IN FRAME DEFAULT-FRAME)
/* END-ASSIGN-TABS */.

/* BROWSE-TAB BROWSE-1 FFecha DEFAULT-FRAME */
ASSIGN 
       FFecha:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FRAME FRAME-B
                                                                        */
ASSIGN 
       FNomArt:READ-ONLY IN FRAME FRAME-B        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-1
/* Query rebuild information for BROWSE BROWSE-1
     _TblList          = "Temp-Tables.TmpLstSur"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > "_<CALC>"
"TmpLstSur.NomArt" "Artículo" "X(30)" ? ? ? ? ? ? ? no ? no no "68.2" yes no no "U" "" ""
     _FldNameList[2]   = Temp-Tables.TmpLstSur.Cantidad
     _Query            is OPENED
*/  /* BROWSE BROWSE-1 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Articulos por surtir */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Articulos por surtir */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-B
&Scoped-define SELF-NAME BtnCEFA
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCEFA C-Win
ON CHOOSE OF BtnCEFA IN FRAME FRAME-B /* CE */
DO:
    cAgreg = "".
    CASE iAcampo:
        WHEN 1 THEN
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME FRAME-B. 
    END CASE.

    RUN CalcPartida.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGrdPro
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGrdPro C-Win
ON CHOOSE OF BtnGrdPro IN FRAME FRAME-B /* Enter */
DO:
    FIND CURRENT TmpLstSur SHARE-LOCK NO-ERROR.
    IF AVAILABLE TmpLstSur THEN DO:
        UPDATE TmpLstSur.Cantidad = DECIMAL(Fcantidad:SCREEN-VALUE).
    END.

    FRAME FRAME-B:HIDDEN = TRUE.
    lProdu = TRUE.
    iAcampo = 0.
    DISPLAY TmpLstSur.Cantidad WITH BROWSE BROWSE-1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    DEFINE VARIABLE iNReg AS INTEGER INITIAL 0   NO-UNDO.
    DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

    /* valida que haya datos */
    FOR EACH TmpLstSur:
        IF TmpLstSur.Cantidad > 0 THEN
            iNReg = iNReg + 1.
    END.

    IF iNReg = 0 THEN DO:
        MESSAGE "No se han agregado productos"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        RETURN NO-APPLY.
    END.
    MESSAGE "¿Guardar la lista por surtir?"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp THEN DO:
        RUN ObtenSiguiente.p (INPUT "LstSurtir", OUTPUT sigue).
        FOR EACH TmpLstSur WHERE TmpLstSur.Cantidad > 0:
            CREATE LstSurtir.
            ASSIGN LstSurtir.IdLstSurtir = sigue + 1 
                LstSurtir.Fecha = DATE(FFecha:SCREEN-VALUE)
                LstSurtir.IdArticulo = TmpLstSur.IdArticulo 
                LstSurtir.Cantidad = TmpLstSur.Cantidad.
        END.
        RUN IncrementaSiguiente.p (INPUT "LstSurtir").

        /* imprimir */
        RUN Imprime (INPUT LstSurtir.IdLstSurtir).
        APPLY "CLOSE":U TO THIS-PROCEDURE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnModifica
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnModifica C-Win
ON CHOOSE OF BtnModifica IN FRAME DEFAULT-FRAME /* Modificar */
DO:
    FIND CURRENT TmpLstSur NO-ERROR.
    IF AVAILABLE TmpLstSur THEN DO:
        IF lProdu THEN DO:
            FRAME FRAME-B:HIDDEN = FALSE.
            lProdu = FALSE.
        END.
        DISPLAY TmpLstSur.NomArt @ FNomArt
            TmpLstSur.Cantidad @ Fcantidad WITH FRAME FRAME-B.

        APPLY "MOUSE-SELECT-CLICK" TO Fcantidad IN FRAME FRAME-B.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir C-Win
ON CHOOSE OF BtnSalir IN FRAME DEFAULT-FRAME /* Salir */
DO:
    MESSAGE "¿Descartar la lista por surtir?"
        VIEW-AS ALERT-BOX WARNING BUTTONS YES-NO UPDATE rsp AS LOG.
    IF rsp THEN
        APPLY "CLOSE":U TO THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-B
&Scoped-define SELF-NAME BUTTON-44
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-44 C-Win
ON CHOOSE OF BUTTON-44 IN FRAME FRAME-B /* 1 */
DO:
    RUN EscribeNum ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-45
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-45 C-Win
ON CHOOSE OF BUTTON-45 IN FRAME FRAME-B /* 2 */
DO:
    RUN EscribeNum ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-46
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-46 C-Win
ON CHOOSE OF BUTTON-46 IN FRAME FRAME-B /* 3 */
DO:
    RUN EscribeNum ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-47
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-47 C-Win
ON CHOOSE OF BUTTON-47 IN FRAME FRAME-B /* 4 */
DO:
    RUN EscribeNum ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-48
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-48 C-Win
ON CHOOSE OF BUTTON-48 IN FRAME FRAME-B /* 5 */
DO:
    RUN EscribeNum ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-49
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-49 C-Win
ON CHOOSE OF BUTTON-49 IN FRAME FRAME-B /* 6 */
DO:
    RUN EscribeNum ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-50
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-50 C-Win
ON CHOOSE OF BUTTON-50 IN FRAME FRAME-B /* 7 */
DO:
    RUN EscribeNum ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-51
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-51 C-Win
ON CHOOSE OF BUTTON-51 IN FRAME FRAME-B /* 8 */
DO:
    RUN EscribeNum ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-52
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-52 C-Win
ON CHOOSE OF BUTTON-52 IN FRAME FRAME-B /* 9 */
DO:
    RUN EscribeNum ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-53
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-53 C-Win
ON CHOOSE OF BUTTON-53 IN FRAME FRAME-B /* 0 */
DO:
    RUN EscribeNum ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-54
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-54 C-Win
ON CHOOSE OF BUTTON-54 IN FRAME FRAME-B /* . */
DO:
    RUN EscribeNum (".").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-71
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-71 C-Win
ON CHOOSE OF BUTTON-71 IN FRAME FRAME-B /* << */
DO:
    cAgreg = SUBSTRING(cAgreg, 1 ,LENGTH(cAgreg) - 1,"CHARACTER").
    CASE iAcampo:
        WHEN 1 THEN
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME FRAME-B.
    END CASE.
    
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Fcantidad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Fcantidad C-Win
ON MOUSE-SELECT-CLICK OF Fcantidad IN FRAME FRAME-B /* Cantidad */
DO:
    cAgreg = "".
    iAcampo = 1.
    Fcantidad:FGCOLOR = 9.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-1
&UNDEFINE SELF-NAME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _MAIN-BLOCK C-Win 


/* ***************************  Main Block  *************************** */

/* Set CURRENT-WINDOW: this will parent dialog-boxes and frames.        */
ASSIGN CURRENT-WINDOW                = {&WINDOW-NAME} 
       THIS-PROCEDURE:CURRENT-WINDOW = {&WINDOW-NAME}.

/* The CLOSE event can be used from inside or outside the procedure to  */
/* terminate it.                                                        */
ON CLOSE OF THIS-PROCEDURE 
   RUN disable_UI.

/* Best default for GUI applications is...                              */
PAUSE 0 BEFORE-HIDE.

/* Now enable the interface and wait for the exit condition.            */
/* (NOTE: handle ERROR and END-KEY so cleanup code will always fire.    */
MAIN-BLOCK:
DO ON ERROR   UNDO MAIN-BLOCK, LEAVE MAIN-BLOCK
   ON END-KEY UNDO MAIN-BLOCK, LEAVE MAIN-BLOCK:
  RUN enable_UI.

  DISPLAY TODAY @ FFecha WITH FRAME DEFAULT-FRAME.
  RUN CargaArticulos.

  FRAME FRAME-B:HIDDEN = TRUE.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaArticulos C-Win 
PROCEDURE CargaArticulos :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE iSig AS INTEGER    NO-UNDO.

    iSig = 1.

    FOR EACH Articulo WHERE Articulo.Stat > 0 NO-LOCK BY Articulo.orden:

        CREATE TmpLstSur.
        ASSIGN TmpLstSur.IdLstSurtir = iSig
            TmpLstSur.IdArticulo = Articulo.IdArticulo 
            TmpLstSur.NomArt = Articulo.Nombre + " " + Articulo.Variedad
            TmpLstSur.Cantidad = 0
            TmpLstSur.Fecha = DATE(FFecha:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
        iSig = iSig + 1.
    END.

    {&OPEN-QUERY-{&BROWSE-NAME}}

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE disable_UI C-Win  _DEFAULT-DISABLE
PROCEDURE disable_UI :
/*------------------------------------------------------------------------------
  Purpose:     DISABLE the User Interface
  Parameters:  <none>
  Notes:       Here we clean-up the user-interface by deleting
               dynamic widgets we have created and/or hide 
               frames.  This procedure is usually called when
               we are ready to "clean-up" after running.
------------------------------------------------------------------------------*/
  /* Delete the WINDOW we created */
  IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
  THEN DELETE WIDGET C-Win.
  IF THIS-PROCEDURE:PERSISTENT THEN DELETE PROCEDURE THIS-PROCEDURE.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE enable_UI C-Win  _DEFAULT-ENABLE
PROCEDURE enable_UI :
/*------------------------------------------------------------------------------
  Purpose:     ENABLE the User Interface
  Parameters:  <none>
  Notes:       Here we display/view/enable the widgets in the
               user-interface.  In addition, OPEN all queries
               associated with each FRAME and BROWSE.
               These statements here are based on the "Other 
               Settings" section of the widget Property Sheets.
------------------------------------------------------------------------------*/
  DISPLAY FFecha 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE FFecha BROWSE-1 BtnModifica BtnGuardar BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  DISPLAY FNomArt Fcantidad 
      WITH FRAME FRAME-B IN WINDOW C-Win.
  ENABLE FNomArt Fcantidad BUTTON-50 BUTTON-51 BUTTON-52 BtnCEFA BUTTON-47 
         BUTTON-48 BUTTON-49 BUTTON-44 BUTTON-45 BUTTON-46 BtnGrdPro BUTTON-53 
         BUTTON-54 BUTTON-71 
      WITH FRAME FRAME-B IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-B}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE EscribeNum C-Win 
PROCEDURE EscribeNum :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE INPUT  PARAMETER IpNum AS CHARACTER  NO-UNDO.

    CASE iAcampo:
        WHEN 1 THEN DO:
            cAgreg = cAgreg + ipNum.
            
            DISPLAY DECIMAL(cAgreg) @ Fcantidad WITH FRAME FRAME-B.
        END.
    END CASE.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Imprime C-Win 
PROCEDURE Imprime :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE INPUT  PARAMETER ipNoLst AS INTEGER    NO-UNDO.
    DEFINE VARIABLE cFiltro AS CHARACTER  NO-UNDO.

    cFiltro = "LstSurtir.IdLstSurtir = " + STRING(ipNoLst).

    RUN  aderb\_prntrb2.p(
        "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
        "LstSurtir",                    /* RB-REPORT-NAME */
        cParam,                           /* RB-DB-CONNECTION */
        "O",                          /* RB-INCLUDE-RECORDS */
        cFiltro,                      /* RB-FILTER */
        "",                           /* RB-MEMO-FILE */
        "",                           /* RB-PRINT-DESTINATION */
        "",                          /* RB-PRINTER-NAME */
        "",                           /* RB-PRINTER-PORT */
        "",                           /* RB-OUTPUT-FILE */
        0,                            /* RB-NUMBER-COPIES  - zero */ 
        0,                            /* RB-BEGIN-PAGE - zero */
        0,                            /* RB-END-PAGE - zero */
        no,                           /* RB-TEST-PATTERN */
        "Ticket",                    /* RB-WINDOW-TITLE */
        yes,                          /* RB-DISPLAY-ERRORS */
        no,                          /* RB-DISPLAY-STATUS */
        yes,                           /* RB-NO-WAIT */
        "",                        /* RB-OTHER-PARAMETERS */
        "status.out").

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

