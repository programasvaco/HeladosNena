&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win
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
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-5

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Corte Caja Ticket Cliente

/* Definitions for BROWSE BROWSE-5                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-5 Corte.FechaCorte Corte.Saldo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-5 
&Scoped-define QUERY-STRING-BROWSE-5 FOR EACH Corte ~
      WHERE Corte.IdCajon = giCajon ~
 AND Corte.BndFis = TRUE NO-LOCK ~
    BY Corte.FechaCorte DESCENDING INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-5 OPEN QUERY BROWSE-5 FOR EACH Corte ~
      WHERE Corte.IdCajon = giCajon ~
 AND Corte.BndFis = TRUE NO-LOCK ~
    BY Corte.FechaCorte DESCENDING INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-5 Corte
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-5 Corte


/* Definitions for BROWSE BROWSE-6                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-6 Caja.Fecha ~
IF ( SUBSTRING (Caja.Hora,8,1) = 'M') THEN (Caja.Hora) ELSE ( STRING ( INTEGER (Caja.Hora) , "HH:MM AM")) ~
Caja.Cantidad IF (Caja.Tipo = 1) THEN ("Entrada") ELSE ("Salida") ~
Ticket.FolioF ~
IF (Cliente.Nombre = ?) THEN (Caja.Referencia) ELSE (Cliente.Nombre) 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-6 
&Scoped-define QUERY-STRING-BROWSE-6 FOR EACH Caja ~
      WHERE Caja.IdCorte = Corte.IdCorte NO-LOCK, ~
      EACH Ticket OF Caja OUTER-JOIN NO-LOCK, ~
      EACH Cliente OF Ticket OUTER-JOIN NO-LOCK ~
    BY Ticket.FolioF INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-6 OPEN QUERY BROWSE-6 FOR EACH Caja ~
      WHERE Caja.IdCorte = Corte.IdCorte NO-LOCK, ~
      EACH Ticket OF Caja OUTER-JOIN NO-LOCK, ~
      EACH Cliente OF Ticket OUTER-JOIN NO-LOCK ~
    BY Ticket.FolioF INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-6 Caja Ticket Cliente
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-6 Caja
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-6 Ticket
&Scoped-define THIRD-TABLE-IN-QUERY-BROWSE-6 Cliente


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-5}~
    ~{&OPEN-QUERY-BROWSE-6}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BROWSE-5 BROWSE-6 BtnImprime BtnSalir 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnImprime 
     LABEL "Imprime" 
     SIZE 10 BY 2.38.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 10 BY 2.38.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-5 FOR 
      Corte SCROLLING.

DEFINE QUERY BROWSE-6 FOR 
      Caja, 
      Ticket, 
      Cliente SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-5 C-Win _STRUCTURED
  QUERY BROWSE-5 NO-LOCK DISPLAY
      Corte.FechaCorte FORMAT "99/99/99":U WIDTH 22.2
      Corte.Saldo FORMAT "->,>>>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 74 BY 21.91
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-6 C-Win _STRUCTURED
  QUERY BROWSE-6 NO-LOCK DISPLAY
      Caja.Fecha FORMAT "99/99/99":U WIDTH 15.2
      IF ( SUBSTRING (Caja.Hora,8,1) = 'M') THEN (Caja.Hora) ELSE (
STRING ( INTEGER (Caja.Hora) , "HH:MM AM")) COLUMN-LABEL "Hora" FORMAT "X(8)":U
            WIDTH 20.2
      Caja.Cantidad FORMAT "->,>>>,>>9.99":U
      IF (Caja.Tipo = 1) THEN ("Entrada") ELSE ("Salida") COLUMN-LABEL "Movimiento"
            WIDTH 19.2
      Ticket.FolioF FORMAT "->,>>>,>>9":U
      IF (Cliente.Nombre = ?) THEN (Caja.Referencia) ELSE (Cliente.Nombre) COLUMN-LABEL "Cliente" FORMAT "X(20)":U
            WIDTH 44.2
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 152 BY 22.14
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BROWSE-5 AT ROW 1.95 COL 7
     BROWSE-6 AT ROW 1.95 COL 83
     BtnImprime AT ROW 1.95 COL 236
     BtnSalir AT ROW 21.71 COL 236
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 258.2 BY 25.33.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Reporte de Corte"
         HEIGHT             = 25.33
         WIDTH              = 256
         MAX-HEIGHT         = 25.33
         MAX-WIDTH          = 283.4
         VIRTUAL-HEIGHT     = 25.33
         VIRTUAL-WIDTH      = 283.4
         CONTROL-BOX        = no
         MIN-BUTTON         = no
         MAX-BUTTON         = no
         RESIZE             = yes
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
/* BROWSE-TAB BROWSE-5 1 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-6 BROWSE-5 DEFAULT-FRAME */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-5
/* Query rebuild information for BROWSE BROWSE-5
     _TblList          = "base.Corte"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.Corte.FechaCorte|no"
     _Where[1]         = "Corte.IdCajon = giCajon
 AND Corte.BndFis = TRUE"
     _FldNameList[1]   > base.Corte.FechaCorte
"Corte.FechaCorte" ? ? "date" ? ? ? ? ? ? no ? no no "22.2" yes no no "U" "" ""
     _FldNameList[2]   = base.Corte.Saldo
     _Query            is OPENED
*/  /* BROWSE BROWSE-5 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-6
/* Query rebuild information for BROWSE BROWSE-6
     _TblList          = "base.Caja,base.Ticket OF base.Caja,base.Cliente OF base.Ticket"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _TblOptList       = ", OUTER, OUTER"
     _OrdList          = "base.Ticket.FolioF|yes"
     _Where[1]         = "Caja.IdCorte = Corte.IdCorte"
     _FldNameList[1]   > base.Caja.Fecha
"Caja.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "15.2" yes no no "U" "" ""
     _FldNameList[2]   > "_<CALC>"
"IF ( SUBSTRING (Caja.Hora,8,1) = 'M') THEN (Caja.Hora) ELSE (
STRING ( INTEGER (Caja.Hora) , ""HH:MM AM""))" "Hora" "X(8)" ? ? ? ? ? ? ? no ? no no "20.2" yes no no "U" "" ""
     _FldNameList[3]   = base.Caja.Cantidad
     _FldNameList[4]   > "_<CALC>"
"IF (Caja.Tipo = 1) THEN (""Entrada"") ELSE (""Salida"")" "Movimiento" ? ? ? ? ? ? ? ? no ? no no "19.2" yes no no "U" "" ""
     _FldNameList[5]   = base.Ticket.FolioF
     _FldNameList[6]   > "_<CALC>"
"IF (Cliente.Nombre = ?) THEN (Caja.Referencia) ELSE (Cliente.Nombre)" "Cliente" "X(20)" ? ? ? ? ? ? ? no ? no no "44.2" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-6 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Reporte de Corte */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Reporte de Corte */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-5
&Scoped-define SELF-NAME BROWSE-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-5 C-Win
ON VALUE-CHANGED OF BROWSE-5 IN FRAME DEFAULT-FRAME
DO:
    {&OPEN-QUERY-BROWSE-6}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnImprime
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImprime C-Win
ON CHOOSE OF BtnImprime IN FRAME DEFAULT-FRAME /* Imprime */
DO:
    FIND CURRENT Corte NO-LOCK NO-ERROR.
    IF AVAILABLE Corte THEN DO:

        FIND FIRST DetCorte WHERE DetCorte.IdCorte = Corte.IdCorte NO-LOCK NO-ERROR.
        IF NOT AVAILABLE DetCorte THEN 
            RUN GenRptCorte (Corte.IdCorte).

        RUN  aderb\_printrb(
        "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
        "corte",                    /* RB-REPORT-NAME */
        "",                           /* RB-DB-CONNECTION */
        "O",                          /* RB-INCLUDE-RECORDS */
        "Corte.IdCorte = " + string(Corte.IdCorte),    /* RB-FILTER */
        "",                           /* RB-MEMO-FILE */
        "",                           /* RB-PRINT-DESTINATION */
        "",                          /* RB-PRINTER-NAME */
        "",                           /* RB-PRINTER-PORT */
        "",                           /* RB-OUTPUT-FILE */
        0,                            /* RB-NUMBER-COPIES  - zero */ 
        0,                            /* RB-BEGIN-PAGE - zero */
        0,                            /* RB-END-PAGE - zero */
        no,                           /* RB-TEST-PATTERN */
        "Corte",                    /* RB-WINDOW-TITLE */
        yes,                          /* RB-DISPLAY-ERRORS */
        no,                          /* RB-DISPLAY-STATUS */
        yes,                           /* RB-NO-WAIT */
        "").                        /* RB-OTHER-PARAMETERS */
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir C-Win
ON CHOOSE OF BtnSalir IN FRAME DEFAULT-FRAME /* Salir */
DO:
    APPLY "CLOSE":U TO THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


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
  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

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
  ENABLE BROWSE-5 BROWSE-6 BtnImprime BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE GenRptCorte C-Win 
PROCEDURE GenRptCorte :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE INPUT  PARAMETER iCorte AS INTEGER    NO-UNDO.

    FOR EACH Caja WHERE Caja.IdCorte = iCorte NO-LOCK:
        IF Caja.Tipo = 1 THEN DO:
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
                        FIND FIRST Articulo WHERE Articulo.IdArticulo = DetTicket.IdArticulo NO-LOCK.
                        CREATE DetCorte.
                        ASSIGN DetCorte.IdCorte = Corte.IdCorte
                            DetCorte.IdArticulo = DetTicket.IdArticulo
                            DetCorte.IdCategoria = Articulo.IdCategoria
                            DetCorte.TotalVta = (DetTicket.Cantidad * DetTicket.Precio).
                    END.
                END.
            END.
        END.
        ELSE DO:
            UPDATE Caja.IdCorte = Corte.IdCorte.
            CREATE DetCorte.
            ASSIGN DetCorte.IdCorte = Corte.IdCorte
                DetCorte.IdArticulo = 0
                DetCorte.IdCategoria = 0
                DetCorte.Referencia = Caja.Referencia
                DetCorte.TotalVta = Caja.Cantidad.
        END.
    END.


END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

