&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE Caja1 NO-UNDO LIKE Caja.
DEFINE TEMP-TABLE Caja2 NO-UNDO LIKE Caja.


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
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE iUsuario AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE cParam AS CHARACTER  NO-UNDO.

/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */
DEFINE VARIABLE dSalCj1 AS DECIMAL    NO-UNDO.
DEFINE VARIABLE dSalCj2 AS DECIMAL    NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-6

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Caja1 Caja2

/* Definitions for BROWSE BROWSE-6                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-6 Caja1.Fecha ~
IF ( SUBSTRING (Caja1.Hora,8,1) = 'M') THEN (Caja1.Hora) ELSE ( STRING ( INTEGER (Caja1.Hora) , "HH:MM AM")) ~
Caja1.Referencia Caja1.Cantidad ~
IF (Caja1.Tipo = 1) THEN ("Entrada") ELSE ("Salida") 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-6 
&Scoped-define QUERY-STRING-BROWSE-6 FOR EACH Caja1 NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-6 OPEN QUERY BROWSE-6 FOR EACH Caja1 NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-6 Caja1
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-6 Caja1


/* Definitions for BROWSE BROWSE-7                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-7 Caja2.Fecha ~
IF ( SUBSTRING (Caja2.Hora,8,1) = 'M') THEN (Caja2.Hora) ELSE ( STRING ( INTEGER (Caja2.Hora) , "HH:MM AM")) ~
Caja2.Referencia Caja2.Cantidad ~
IF (Caja2.Tipo = 1) THEN ("Entrada") ELSE ("Salida") 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-7 
&Scoped-define QUERY-STRING-BROWSE-7 FOR EACH Caja2 NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-7 OPEN QUERY BROWSE-7 FOR EACH Caja2 NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-7 Caja2
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-7 Caja2


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-6}~
    ~{&OPEN-QUERY-BROWSE-7}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BtnBusca FsalCj1 FsalCj2 BROWSE-6 BROWSE-7 ~
BtnCorte BtnAgrega BtnElimina BtnSalir 
&Scoped-Define DISPLAYED-OBJECTS FsalCj1 FsalCj2 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of handles for OCX Containers                            */
DEFINE VARIABLE CtrlFrame AS WIDGET-HANDLE NO-UNDO.
DEFINE VARIABLE chCtrlFrame AS COMPONENT-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnAgrega 
     LABEL ">>" 
     SIZE 8 BY 2.62.

DEFINE BUTTON BtnBusca 
     LABEL "Buscar" 
     SIZE 15 BY 1.14.

DEFINE BUTTON BtnCorte 
     LABEL "Corte" 
     SIZE 13 BY 2.62
     FONT 6.

DEFINE BUTTON BtnElimina 
     LABEL "<<" 
     SIZE 8 BY 2.62.

DEFINE BUTTON BtnSalir DEFAULT 
     LABEL "Salir" 
     SIZE 13 BY 2.62
     BGCOLOR 8 FONT 6.

DEFINE VARIABLE FsalCj1 AS DECIMAL FORMAT "-Z,ZZZ,ZZ9.99":U INITIAL 0 
     LABEL "Saldo" 
     VIEW-AS FILL-IN 
     SIZE 23 BY 1.24
     FONT 9 NO-UNDO.

DEFINE VARIABLE FsalCj2 AS DECIMAL FORMAT "-Z,ZZZ,ZZ9.99":U INITIAL 0 
     LABEL "Saldo" 
     VIEW-AS FILL-IN 
     SIZE 22 BY 1.24
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-6 FOR 
      Caja1 SCROLLING.

DEFINE QUERY BROWSE-7 FOR 
      Caja2 SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-6 C-Win _STRUCTURED
  QUERY BROWSE-6 NO-LOCK DISPLAY
      Caja1.Fecha FORMAT "99/99/99":U WIDTH 17.2
      IF ( SUBSTRING (Caja1.Hora,8,1) = 'M') THEN (Caja1.Hora) ELSE (
STRING ( INTEGER (Caja1.Hora) , "HH:MM AM")) COLUMN-LABEL "Hora" FORMAT "X(8)":U
            WIDTH 24.2
      Caja1.Referencia COLUMN-LABEL "Folio" FORMAT "X(80)":U WIDTH 10.2
      Caja1.Cantidad FORMAT "->,>>>,>>9.99":U WIDTH 19.2
      IF (Caja1.Tipo = 1) THEN ("Entrada") ELSE ("Salida") COLUMN-LABEL "Movimiento" FORMAT "X(10)":U
            WIDTH 9.4
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS MULTIPLE SIZE 88 BY 24.29
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-7
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-7 C-Win _STRUCTURED
  QUERY BROWSE-7 NO-LOCK DISPLAY
      Caja2.Fecha FORMAT "99/99/99":U WIDTH 16.2
      IF ( SUBSTRING (Caja2.Hora,8,1) = 'M') THEN (Caja2.Hora) ELSE (
STRING ( INTEGER (Caja2.Hora) , "HH:MM AM")) COLUMN-LABEL "Hora" FORMAT "X(8)":U
            WIDTH 19.2
      Caja2.Referencia COLUMN-LABEL "Folio" FORMAT "X(80)":U WIDTH 10.2
      Caja2.Cantidad FORMAT "->,>>>,>>9.99":U WIDTH 20.2
      IF (Caja2.Tipo = 1) THEN ("Entrada") ELSE ("Salida") COLUMN-LABEL "Movimiento" FORMAT "X(10)":U
            WIDTH 14.4
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS MULTIPLE SIZE 88 BY 24.29
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BtnBusca AT ROW 1.57 COL 27.6
     FsalCj1 AT ROW 1.71 COL 66 COLON-ALIGNED
     FsalCj2 AT ROW 1.71 COL 165 COLON-ALIGNED
     BROWSE-6 AT ROW 3.14 COL 4
     BROWSE-7 AT ROW 3.14 COL 102
     BtnCorte AT ROW 3.14 COL 192
     BtnAgrega AT ROW 7.67 COL 93
     BtnElimina AT ROW 10.76 COL 93
     BtnSalir AT ROW 24.57 COL 192
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 206.8 BY 28.1
         DEFAULT-BUTTON BtnSalir.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: Caja1 T "?" NO-UNDO base Caja
      TABLE: Caja2 T "?" NO-UNDO base Caja
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Cortes Especial"
         HEIGHT             = 28.1
         WIDTH              = 206.8
         MAX-HEIGHT         = 28.1
         MAX-WIDTH          = 206.8
         VIRTUAL-HEIGHT     = 28.1
         VIRTUAL-WIDTH      = 206.8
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
/* SETTINGS FOR FRAME DEFAULT-FRAME
                                                                        */
/* BROWSE-TAB BROWSE-6 FsalCj2 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-7 BROWSE-6 DEFAULT-FRAME */
ASSIGN 
       FsalCj1:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FsalCj2:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-6
/* Query rebuild information for BROWSE BROWSE-6
     _TblList          = "Temp-Tables.Caja1"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > Temp-Tables.Caja1.Fecha
"Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "17.2" yes no no "U" "" ""
     _FldNameList[2]   > "_<CALC>"
"IF ( SUBSTRING (Caja1.Hora,8,1) = 'M') THEN (Caja1.Hora) ELSE (
STRING ( INTEGER (Caja1.Hora) , ""HH:MM AM""))" "Hora" "X(8)" ? ? ? ? ? ? ? no ? no no "24.2" yes no no "U" "" ""
     _FldNameList[3]   > Temp-Tables.Caja1.Referencia
"Referencia" "Folio" ? "character" ? ? ? ? ? ? no ? no no "10.2" yes no no "U" "" ""
     _FldNameList[4]   > Temp-Tables.Caja1.Cantidad
"Cantidad" ? ? "decimal" ? ? ? ? ? ? no ? no no "19.2" yes no no "U" "" ""
     _FldNameList[5]   > "_<CALC>"
"IF (Caja1.Tipo = 1) THEN (""Entrada"") ELSE (""Salida"")" "Movimiento" "X(10)" ? ? ? ? ? ? ? no ? no no "9.4" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-6 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-7
/* Query rebuild information for BROWSE BROWSE-7
     _TblList          = "Temp-Tables.Caja2"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > Temp-Tables.Caja2.Fecha
"Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "16.2" yes no no "U" "" ""
     _FldNameList[2]   > "_<CALC>"
"IF ( SUBSTRING (Caja2.Hora,8,1) = 'M') THEN (Caja2.Hora) ELSE (
STRING ( INTEGER (Caja2.Hora) , ""HH:MM AM""))" "Hora" "X(8)" ? ? ? ? ? ? ? no ? no no "19.2" yes no no "U" "" ""
     _FldNameList[3]   > Temp-Tables.Caja2.Referencia
"Referencia" "Folio" ? "character" ? ? ? ? ? ? no ? no no "10.2" yes no no "U" "" ""
     _FldNameList[4]   > Temp-Tables.Caja2.Cantidad
"Cantidad" ? ? "decimal" ? ? ? ? ? ? no ? no no "20.2" yes no no "U" "" ""
     _FldNameList[5]   > "_<CALC>"
"IF (Caja2.Tipo = 1) THEN (""Entrada"") ELSE (""Salida"")" "Movimiento" "X(10)" ? ? ? ? ? ? ? no ? no no "14.4" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-7 */
&ANALYZE-RESUME

 


/* **********************  Create OCX Containers  ********************** */

&ANALYZE-SUSPEND _CREATE-DYNAMIC

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN

CREATE CONTROL-FRAME CtrlFrame ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 1.48
       COLUMN          = 4
       HEIGHT          = 1.43
       WIDTH           = 23
       HIDDEN          = no
       SENSITIVE       = yes.
      CtrlFrame:NAME = "CtrlFrame":U .
/* CtrlFrame OCXINFO:CREATE-CONTROL from: {20DD1B9E-87C4-11D1-8BE3-0000F8754DA1} type: DTPicker */
      CtrlFrame:MOVE-BEFORE(BtnBusca:HANDLE IN FRAME DEFAULT-FRAME).

&ENDIF

&ANALYZE-RESUME /* End of _CREATE-DYNAMIC */


/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Cortes Especial */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Cortes Especial */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-6
&Scoped-define SELF-NAME BROWSE-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-6 C-Win
ON MOUSE-SELECT-DBLCLICK OF BROWSE-6 IN FRAME DEFAULT-FRAME
DO:
    APPLY "CHOOSE" TO BtnAgrega IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-7
&Scoped-define SELF-NAME BROWSE-7
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-7 C-Win
ON MOUSE-SELECT-DBLCLICK OF BROWSE-7 IN FRAME DEFAULT-FRAME
DO:
    APPLY "CHOOSE" TO BtnElimina IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnAgrega
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAgrega C-Win
ON CHOOSE OF BtnAgrega IN FRAME DEFAULT-FRAME /* >> */
DO:
    DEFINE VARIABLE i AS INTEGER    NO-UNDO.

    REPEAT i = 1 TO BROWSE-6:NUM-SELECTED-ROWS:
        BROWSE-6:FETCH-SELECTED-ROW(i).

        FIND CURRENT Caja1 SHARE-LOCK NO-ERROR.
        IF AVAILABLE Caja1 THEN DO:
            FIND FIRST Caja2 WHERE Caja2.IdCaja = Caja1.IdCaja SHARE-LOCK NO-ERROR.
            IF NOT AVAILABLE Caja2 THEN DO:
                CREATE Caja2.
                ASSIGN Caja2.Cantidad = Caja1.Cantidad 
                    Caja2.Fecha = Caja1.Fecha 
                    Caja2.Hora = Caja1.Hora 
                    Caja2.IdCaja = Caja1.IdCaja 
                    Caja2.IdCajon = Caja1.IdCajon 
                    Caja2.IdCorte = Caja1.IdCorte 
                    Caja2.Referencia = Caja1.Referencia 
                    Caja2.Stat = Caja1.Stat 
                    Caja2.Tipo = Caja1.Tipo 
                    /*Caja2.TipoF = Caja1.TipoF.*/
                dSalCj2 = dSalCj2 + Caja2.Cantidad.
                dSalCj1 = dSalCj1 - Caja1.Cantidad.
            END.
            /*DELETE Caja1.*/
        END.
    END.

    /*{&OPEN-QUERY-BROWSE-6}*/
    {&OPEN-QUERY-BROWSE-7}
    APPLY "END" TO BROWSE-7 IN FRAME DEFAULT-FRAME.
    DISPLAY dSalCj2 @ FsalCj2
        dSalCj1 @ FsalCj1 WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnBusca
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnBusca C-Win
ON CHOOSE OF BtnBusca IN FRAME DEFAULT-FRAME /* Buscar */
DO:
    RUN CargaCj1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCorte
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCorte C-Win
ON CHOOSE OF BtnCorte IN FRAME DEFAULT-FRAME /* Corte */
DO:
    DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
    DEFINE VARIABLE dSalF AS DECIMAL    NO-UNDO.
    DEFINE VARIABLE fechacor AS DATE       NO-UNDO.
    DEFINE VARIABLE lCorteFis AS LOGICAL    NO-UNDO.
    DEFINE VARIABLE iFolio AS INTEGER    NO-UNDO.

    fechacor = chCtrlFrame:DTPicker:VALUE.

    MESSAGE "¿Realizar corte a caja de los tickets seleccionados?"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp THEN DO:
        DO TRANSACTION:
            RUN ObtenSiguiente.p (INPUT "Corte", OUTPUT sigue).
            CREATE Corte.
            ASSIGN Corte.FechaCorte = fechacor
                Corte.IdCajon = giCajon
                Corte.IdCorte = sigue + 1 
                Corte.BndFis = TRUE
                Corte.Saldo = DECIMAL(FsalCj2:SCREEN-VALUE)
                Corte.Stat = 1.
            
            iFolio = 0.
            RUN IncrementaSiguiente.p (INPUT "Corte").
            FOR EACH Caja2:
                FIND FIRST Caja WHERE Caja.IdCaja = Caja2.IdCaja SHARE-LOCK NO-ERROR.
                IF AVAILABLE Caja THEN DO:
                    iFolio = iFolio + 1.
                    FIND FIRST Ticket WHERE Ticket.IdTicket = Caja.IdTicket SHARE-LOCK NO-ERROR.
                    IF AVAILABLE Ticket THEN
                        UPDATE Ticket.FolioF = iFolio
                         Ticket.BndFis = TRUE.
                    UPDATE Caja.IdCorte = Corte.IdCorte.
                    dSalF = dSalF + Caja.Cantidad.
                END.
            END.
            /*FIND FIRST Cajon WHERE Cajon.IdCajon = giCajon SHARE-LOCK.
            UPDATE Cajon.Saldo = Cajon.Saldo - dSalF.*/
        END.

        /*IF lCorteFis THEN
            RUN CorteFiscal (Corte.IdCorte).
        */
        IF lCorteFis THEN
            RUN ImprimeRep.

        MESSAGE "Corte Realizado" SKIP "Se retiro " + STRING(Corte.Saldo)
            VIEW-AS ALERT-BOX INFO BUTTONS OK.

        APPLY "CHOOSE" TO BtnSalir IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnElimina
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnElimina C-Win
ON CHOOSE OF BtnElimina IN FRAME DEFAULT-FRAME /* << */
DO:
    DEFINE VARIABLE i AS INTEGER    NO-UNDO.

    REPEAT i = 1 TO BROWSE-7:NUM-SELECTED-ROWS:
        BROWSE-7:FETCH-SELECTED-ROW(i).
        FIND CURRENT Caja2 SHARE-LOCK NO-ERROR.
        IF AVAILABLE Caja2 THEN DO:
            /*CREATE Caja1.
            ASSIGN Caja1.Cantidad = Caja2.Cantidad 
                Caja1.Fecha = Caja2.Fecha 
                Caja1.Hora = Caja2.Hora 
                Caja1.IdCaja = Caja2.IdCaja 
                Caja1.IdCajon = Caja2.IdCajon 
                Caja1.IdCorte = Caja2.IdCorte 
                Caja1.Referencia = Caja2.Referencia 
                Caja1.Stat = Caja2.Stat 
                Caja1.Tipo = Caja2.Tipo 
                /*Caja1.TipoF = Caja2.TipoF.*/*/
            dSalCj2 = dSalCj2 - Caja2.Cantidad.
            dSalCj1 = dSalCj1 + Caja1.Cantidad.
            DELETE Caja2.
        END.
    END.

    /*{&OPEN-QUERY-BROWSE-6}*/
    {&OPEN-QUERY-BROWSE-7}
    DISPLAY dSalCj2 @ FsalCj2
        dSalCj1 @ FsalCj1 WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir C-Win
ON CHOOSE OF BtnSalir IN FRAME DEFAULT-FRAME /* Salir */
DO:
  &IF "{&PROCEDURE-TYPE}" EQ "SmartPanel" &THEN
    &IF "{&ADM-VERSION}" EQ "ADM1.1" &THEN
      RUN dispatch IN THIS-PROCEDURE ('exit').
    &ELSE
      RUN exitObject.
    &ENDIF
  &ELSE
      APPLY "CLOSE":U TO THIS-PROCEDURE.
  &ENDIF
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-6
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

  chCtrlFrame:DTPicker:VALUE = TODAY.

  RUN CargaCj1.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCj1 C-Win 
PROCEDURE CargaCj1 :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE fecha AS DATE       NO-UNDO.
    DEFINE VARIABLE iFolioTic AS INTEGER    NO-UNDO.

    fecha = chCtrlFrame:DTPicker:VALUE.

    dSalCj1 = 0.
    FOR EACH Caja WHERE Caja.Fecha = fecha AND Caja.IdCajon = giCajon NO-LOCK:
        FIND FIRST Ticket WHERE Ticket.IdTicket = Caja.IdTicket NO-LOCK NO-ERROR.
        IF AVAILABLE Ticket THEN 
            iFolioTic = Ticket.folioTicket.
        ELSE
            iFolioTic = 0.
        CREATE Caja1.
        ASSIGN Caja1.Cantidad = Caja.Cantidad 
            Caja1.Fecha = Caja.Fecha 
            Caja1.Hora = Caja.Hora 
            Caja1.IdCaja = Caja.IdCaja 
            Caja1.IdCajon = Caja.IdCajon 
            Caja1.IdCorte = Caja.IdCorte 
            Caja1.IdTicket = Caja.IdTicket
            Caja1.Referencia = string(iFolioTic)         /*Caja.Referencia*/
            Caja1.Stat = Caja.Stat 
            Caja1.Tipo = Caja.Tipo 
            /*Caja1.TipoF = Caja.TipoF.*/
        dSalCj1 = dSalCj1 + Caja.Cantidad.
    END.
    {&OPEN-QUERY-BROWSE-6}
    DISPLAY dSalCj1 @ FsalCj1 WITH FRAME {&FRAME-NAME}.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE control_load C-Win  _CONTROL-LOAD
PROCEDURE control_load :
/*------------------------------------------------------------------------------
  Purpose:     Load the OCXs    
  Parameters:  <none>
  Notes:       Here we load, initialize and make visible the 
               OCXs in the interface.                        
------------------------------------------------------------------------------*/

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN
DEFINE VARIABLE UIB_S    AS LOGICAL    NO-UNDO.
DEFINE VARIABLE OCXFile  AS CHARACTER  NO-UNDO.

OCXFile = SEARCH( "CorteEsp.wrx":U ).
IF OCXFile = ? THEN
  OCXFile = SEARCH(SUBSTRING(THIS-PROCEDURE:FILE-NAME, 1,
                     R-INDEX(THIS-PROCEDURE:FILE-NAME, ".":U), "CHARACTER":U) + "wrx":U).

IF OCXFile <> ? THEN
DO:
  ASSIGN
    chCtrlFrame = CtrlFrame:COM-HANDLE
    UIB_S = chCtrlFrame:LoadControls( OCXFile, "CtrlFrame":U)
  .
  RUN initialize-controls IN THIS-PROCEDURE NO-ERROR.
END.
ELSE MESSAGE "CorteEsp.wrx":U SKIP(1)
             "The binary control file could not be found. The controls cannot be loaded."
             VIEW-AS ALERT-BOX TITLE "Controls Not Loaded".

&ENDIF

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CorteFiscal C-Win 
PROCEDURE CorteFiscal :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER iCorte AS INTEGER    NO-UNDO.
DEFINE VARIABLE dSalFis AS DECIMAL    NO-UNDO.
DEFINE VARIABLE iFolFis AS INTEGER    NO-UNDO.
DEFINE VARIABLE iSig AS INTEGER    NO-UNDO.

    dSalFis = 0.
    iFolFis = 1.
    iSig = 0.
    
    FOR EACH Caja WHERE Caja.IdCorte = iCorte AND Caja.IdCajon = giCajon NO-LOCK:
        FIND FIRST Ticket WHERE Ticket.IdTicket = Caja.IdTicket SHARE-LOCK NO-ERROR.
        IF AVAILABLE Ticket THEN DO:
            /* solo tickets de contado */
            IF Ticket.Credito = 0 THEN DO:
                /* solo clientes mostrador */
                IF Ticket.IdCliente = 1 THEN DO:
                    /* cada 2 ticket lo agrega */
                    IF iSig = 2 THEN DO:
                        /*dSalFis =  dSalFis + Ticket.Total.
                        DISPLAY dFolFis Ticket.Hora Ticket.TOTAL dSalFis.
                        UPDATE Ticket.FolioFis = iFolFis.*/
                        iFolFis = iFolFis + 1.
                        iSig = 0.
                    END.
                    /* aumenta el contador */
                    iSig = iSig + 1.
                END.
            END.
        END.
    END.
    RELEASE ticket.
    RELEASE caja.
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
  RUN control_load.
  DISPLAY FsalCj1 FsalCj2 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE BtnBusca FsalCj1 FsalCj2 BROWSE-6 BROWSE-7 BtnCorte BtnAgrega 
         BtnElimina BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE ImprimeRep C-Win 
PROCEDURE ImprimeRep :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE fecha AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE Parametros AS CHARACTER  NO-UNDO.

    fecha = STRING(MONTH(TODAY)) + "/" + STRING(DAY(TODAY)) + "/" + SUBSTRING(STRING(YEAR(TODAY)), 3, 2, "CHARACTER").
    Parametros = "Ticket.Fecha = " + fecha + " AND Ticket.FolioFis <> 0".

    RUN  aderb\_prntrb2(
    "C:\Noe\reportes\reporte.prl",    /* RB-REPORT-LIBRARY */
    "VtaFis",                         /* RB-REPORT-NAME */
    cParam,                           /* RB-DB-CONNECTION */
    "O",                          /* RB-INCLUDE-RECORDS */
    Parametros,               /* RB-FILTER */
    "",                           /* RB-MEMO-FILE */
    "",                           /* RB-PRINT-DESTINATION */
    "",                           /* RB-PRINTER-NAME */
    "",                           /* RB-PRINTER-PORT */
    "",                            /* RB-OUTPUT-FILE */
    0,                            /* RB-NUMBER-COPIES  - zero */ 
    0,                            /* RB-BEGIN-PAGE - zero */
    0,                            /* RB-END-PAGE - zero */
    no,                           /* RB-TEST-PATTERN */
    "Reporte de Venta",                           /* RB-WINDOW-TITLE */
    yes,                          /* RB-DISPLAY-ERRORS */
    no,                          /* RB-DISPLAY-STATUS */
    yes,                           /* RB-NO-WAIT */
    "",                                 /* RB-OTHER-PARAMETERS */
    "status.out").                      /* RB-STATUS-FILE */

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

