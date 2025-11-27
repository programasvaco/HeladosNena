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
DEFINE NEW SHARED VARIABLE iCli AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
DEFINE VARIABLE fecha AS DATE       NO-UNDO.
DEFINE VARIABLE CtrlF AS COM-HANDLE     NO-UNDO.
DEFINE VARIABLE calend1 AS COM-HANDLE     NO-UNDO.
DEFINE VARIABLE HBr AS HANDLE     NO-UNDO.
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
&Scoped-define BROWSE-NAME BROWSE-1

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Ticket Cliente DetTicket Articulo

/* Definitions for BROWSE BROWSE-1                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-1 ~
IF (Cliente.Nombre = '') THEN (Cliente.Apodo) ELSE (Cliente.Nombre) ~
Ticket.Fecha Ticket.folioTicket 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-1 
&Scoped-define QUERY-STRING-BROWSE-1 FOR EACH Ticket ~
      WHERE Ticket.Fecha = Today ~
 AND Ticket.IdCajon = giCajon NO-LOCK, ~
      EACH Cliente OF Ticket NO-LOCK ~
    BY Ticket.folioTicket DESCENDING INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-1 OPEN QUERY BROWSE-1 FOR EACH Ticket ~
      WHERE Ticket.Fecha = Today ~
 AND Ticket.IdCajon = giCajon NO-LOCK, ~
      EACH Cliente OF Ticket NO-LOCK ~
    BY Ticket.folioTicket DESCENDING INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-1 Ticket Cliente
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-1 Ticket
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-1 Cliente


/* Definitions for BROWSE BROWSE-2                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-2 DetTicket.BTCJ DetTicket.Cantidad ~
Articulo.Nombre + " " + Articulo.Variedad DetTicket.Precio 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-2 
&Scoped-define QUERY-STRING-BROWSE-2 FOR EACH DetTicket ~
      WHERE DetTicket.IdTicket = Ticket.IdTicket NO-LOCK, ~
      EACH Articulo OF DetTicket NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-2 OPEN QUERY BROWSE-2 FOR EACH DetTicket ~
      WHERE DetTicket.IdTicket = Ticket.IdTicket NO-LOCK, ~
      EACH Articulo OF DetTicket NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-2 DetTicket Articulo
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-2 DetTicket
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-2 Articulo


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-1}~
    ~{&OPEN-QUERY-BROWSE-2}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS Ticket.Efectivo 
&Scoped-define ENABLED-TABLES Ticket
&Scoped-define FIRST-ENABLED-TABLE Ticket
&Scoped-Define ENABLED-OBJECTS RADIO-SET-3 busqueda Btnbuscar BROWSE-1 ~
BROWSE-2 Salir BtnImprime FTot FHora 
&Scoped-Define DISPLAYED-FIELDS Ticket.Efectivo 
&Scoped-define DISPLAYED-TABLES Ticket
&Scoped-define FIRST-DISPLAYED-TABLE Ticket
&Scoped-Define DISPLAYED-OBJECTS RADIO-SET-3 busqueda FTot FHora 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of handles for OCX Containers                            */
DEFINE VARIABLE dt1 AS WIDGET-HANDLE NO-UNDO.
DEFINE VARIABLE chdt1 AS COMPONENT-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON Btnbuscar 
     LABEL "Buscar" 
     SIZE 15 BY 1.14.

DEFINE BUTTON BtnImprime 
     LABEL "Imprimir" 
     SIZE 15 BY 1.67
     FONT 6.

DEFINE BUTTON Salir DEFAULT 
     LABEL "&Salir" 
     SIZE 15 BY 1.67
     BGCOLOR 8 FONT 6.

DEFINE VARIABLE busqueda AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 83 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FHora AS CHARACTER FORMAT "X(256)":U 
     LABEL "Hora" 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1 NO-UNDO.

DEFINE VARIABLE FTot AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 29 BY 1.43
     FGCOLOR 4 FONT 9 NO-UNDO.

DEFINE VARIABLE RADIO-SET-3 AS INTEGER 
     VIEW-AS RADIO-SET HORIZONTAL
     RADIO-BUTTONS 
          "Fecha", 1,
"Cliente", 2
     SIZE 53 BY .95 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-1 FOR 
      Ticket, 
      Cliente SCROLLING.

DEFINE QUERY BROWSE-2 FOR 
      DetTicket, 
      Articulo SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-1 C-Win _STRUCTURED
  QUERY BROWSE-1 NO-LOCK DISPLAY
      IF (Cliente.Nombre = '') THEN (Cliente.Apodo) ELSE (Cliente.Nombre) COLUMN-LABEL "Cliente"
            WIDTH 43.2
      Ticket.Fecha FORMAT "99/99/99":U WIDTH 15.2
      Ticket.folioTicket COLUMN-LABEL "Ticket" FORMAT "->,>>>,>>9":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 76 BY 23.57
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-2 C-Win _STRUCTURED
  QUERY BROWSE-2 NO-LOCK DISPLAY
      DetTicket.BTCJ FORMAT "->,>>>,>>9.99":U WIDTH 15.2
      DetTicket.Cantidad FORMAT "->,>>>,>>9.999":U WIDTH 16.2
      Articulo.Nombre + " " + Articulo.Variedad COLUMN-LABEL "Producto" FORMAT "X(50)":U
            WIDTH 55.2
      DetTicket.Precio FORMAT "->>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 110 BY 23.57
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     RADIO-SET-3 AT ROW 1.48 COL 5 NO-LABEL
     busqueda AT ROW 2.91 COL 25 COLON-ALIGNED NO-LABEL
     Btnbuscar AT ROW 2.91 COL 116
     BROWSE-1 AT ROW 4.81 COL 6
     BROWSE-2 AT ROW 4.81 COL 83
     Salir AT ROW 28.62 COL 177
     BtnImprime AT ROW 28.86 COL 34
     Ticket.Efectivo AT ROW 28.86 COL 90.8 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 29 BY 1.43
          FONT 9
     FTot AT ROW 28.86 COL 142.6 COLON-ALIGNED NO-LABEL
     FHora AT ROW 29.33 COL 54 COLON-ALIGNED
     "TOTAL" VIEW-AS TEXT
          SIZE 9 BY .62 AT ROW 29.1 COL 134.4
          FONT 6
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 194.4 BY 30
         DEFAULT-BUTTON Salir.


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
         TITLE              = "Lista de Tickets del dia"
         COLUMN             = 25.8
         ROW                = 4.48
         HEIGHT             = 30
         WIDTH              = 194.4
         MAX-HEIGHT         = 35.62
         MAX-WIDTH          = 202.8
         VIRTUAL-HEIGHT     = 35.62
         VIRTUAL-WIDTH      = 202.8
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
/* BROWSE-TAB BROWSE-1 Btnbuscar DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-2 BROWSE-1 DEFAULT-FRAME */
ASSIGN 
       FHora:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FTot:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-1
/* Query rebuild information for BROWSE BROWSE-1
     _TblList          = "base.Ticket,base.Cliente OF base.Ticket"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.Ticket.folioTicket|no"
     _Where[1]         = "Ticket.Fecha = Today
 AND Ticket.IdCajon = giCajon"
     _FldNameList[1]   > "_<CALC>"
"IF (Cliente.Nombre = '') THEN (Cliente.Apodo) ELSE (Cliente.Nombre)" "Cliente" ? ? ? ? ? ? ? ? no ? no no "43.2" yes no no "U" "" ""
     _FldNameList[2]   > base.Ticket.Fecha
"Ticket.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "15.2" yes no no "U" "" ""
     _FldNameList[3]   > base.Ticket.folioTicket
"Ticket.folioTicket" "Ticket" ? "integer" ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-1 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-2
/* Query rebuild information for BROWSE BROWSE-2
     _TblList          = "base.DetTicket,base.Articulo OF base.DetTicket"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "DetTicket.IdTicket = Ticket.IdTicket"
     _FldNameList[1]   > base.DetTicket.BTCJ
"DetTicket.BTCJ" ? ? "decimal" ? ? ? ? ? ? no ? no no "15.2" yes no no "U" "" ""
     _FldNameList[2]   > base.DetTicket.Cantidad
"DetTicket.Cantidad" ? ? "decimal" ? ? ? ? ? ? no ? no no "16.2" yes no no "U" "" ""
     _FldNameList[3]   > "_<CALC>"
"Articulo.Nombre + "" "" + Articulo.Variedad" "Producto" "X(50)" ? ? ? ? ? ? ? no ? no no "55.2" yes no no "U" "" ""
     _FldNameList[4]   = base.DetTicket.Precio
     _Query            is OPENED
*/  /* BROWSE BROWSE-2 */
&ANALYZE-RESUME

 


/* **********************  Create OCX Containers  ********************** */

&ANALYZE-SUSPEND _CREATE-DYNAMIC

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN

CREATE CONTROL-FRAME dt1 ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 2.91
       COLUMN          = 6
       HEIGHT          = 1.19
       WIDTH           = 20
       HIDDEN          = no
       SENSITIVE       = yes.
      dt1:NAME = "dt1":U .
/* dt1 OCXINFO:CREATE-CONTROL from: {20DD1B9E-87C4-11D1-8BE3-0000F8754DA1} type: dt1 */
      dt1:MOVE-AFTER(RADIO-SET-3:HANDLE IN FRAME DEFAULT-FRAME).

&ENDIF

&ANALYZE-RESUME /* End of _CREATE-DYNAMIC */


/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Lista de Tickets del dia */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Lista de Tickets del dia */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-1
&Scoped-define SELF-NAME BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-1 C-Win
ON MOUSE-SELECT-CLICK OF BROWSE-1 IN FRAME DEFAULT-FRAME
DO:
    {&OPEN-QUERY-BROWSE-2}
    FIND CURRENT Ticket NO-LOCK NO-ERROR.
    IF AVAILABLE Ticket THEN DO:
        DISPLAY string(Ticket.Hora, "HH:MM AM") @ FHora WITH FRAME {&FRAME-NAME}.
        RUN calc.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-1 C-Win
ON VALUE-CHANGED OF BROWSE-1 IN FRAME DEFAULT-FRAME
DO:
    {&OPEN-QUERY-BROWSE-2}
    FIND CURRENT Ticket NO-LOCK NO-ERROR.
    IF AVAILABLE Ticket THEN DO:                      
        DISPLAY string(Ticket.Hora, "HH:MM AM") @ FHora WITH FRAME {&FRAME-NAME}.
        RUN calc.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btnbuscar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btnbuscar C-Win
ON CHOOSE OF Btnbuscar IN FRAME DEFAULT-FRAME /* Buscar */
DO:
    DEFINE VARIABLE fecha2 AS DATE       NO-UNDO.
    ASSIGN RADIO-SET-3.
    fecha = calend1:VALUE.
    fecha2 = TODAY - 8.
    /*IF fecha < fecha2 THEN DO:
        MESSAGE "No se tienen registro de esa fecha"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        RETURN NO-APPLY.
    END.*/
    CASE RADIO-SET-3:
        WHEN 1 THEN
            RUN busca(fecha).
        WHEN 2 THEN
            RUN buscacte(icli).
    END CASE.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnImprime
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImprime C-Win
ON CHOOSE OF BtnImprime IN FRAME DEFAULT-FRAME /* Imprimir */
DO:
    DEFINE VARIABLE CId AS CHARACTER  NO-UNDO.

  FIND CURRENT Ticket NO-LOCK.
  CId = STRING(Ticket.IdTicket).
  
    
  RUN  aderb\_printrb(
    "C:\POS\reportes\reporte.prl",    /* RB-REPORT-LIBRARY */
    "Ticket",                         /* RB-REPORT-NAME */
    "",                           /* RB-DB-CONNECTION */
    "O",                          /* RB-INCLUDE-RECORDS */
    "Ticket.IdTicket = " + CId,               /* RB-FILTER */
    "",                           /* RB-MEMO-FILE */
    "",                           /* RB-PRINT-DESTINATION */
    "",                           /* RB-PRINTER-NAME */
    "",                           /* RB-PRINTER-PORT */
    "",                            /* RB-OUTPUT-FILE */
    0,                            /* RB-NUMBER-COPIES  - zero */ 
    0,                            /* RB-BEGIN-PAGE - zero */
    0,                            /* RB-END-PAGE - zero */
    no,                           /* RB-TEST-PATTERN */
    "Ticket",                           /* RB-WINDOW-TITLE */
    yes,                          /* RB-DISPLAY-ERRORS */
    yes,                          /* RB-DISPLAY-STATUS */
    no,                           /* RB-NO-WAIT */
    "").                          /* RB-OTHER-PARAMETERS */

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME busqueda
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL busqueda C-Win
ON MOUSE-SELECT-CLICK OF busqueda IN FRAME DEFAULT-FRAME
DO:
    iCli = 0.

    RUN DialCli.w.
    FIND FIRST Cliente WHERE Cliente.IdCliente = iCli NO-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        DISPLAY Cliente.Nombre @ busqueda WITH FRAME {&FRAME-NAME}.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME RADIO-SET-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL RADIO-SET-3 C-Win
ON VALUE-CHANGED OF RADIO-SET-3 IN FRAME DEFAULT-FRAME
DO:
    ASSIGN RADIO-SET-3.
    CASE RADIO-SET-3:
        WHEN 1 THEN DO:
            dt1:HIDDEN = FALSE.
            busqueda:HIDDEN = TRUE.
        END.
        WHEN 2 THEN DO:
            dt1:HIDDEN = TRUE.
            busqueda:HIDDEN = FALSE.
        END.

    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Salir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Salir C-Win
ON CHOOSE OF Salir IN FRAME DEFAULT-FRAME /* Salir */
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

  ASSIGN {&WINDOW-NAME}:X = (SESSION:WIDTH-PIXELS - {&WINDOW-NAME}:WIDTH-PIXELS) / 2    
          {&WINDOW-NAME}:Y = ((SESSION:HEIGHT-PIXELS - {&WINDOW-NAME}:HEIGHT-PIXELS) - 50)  / 2.

  CtrlF = dt1:COM-HANDLE.
  calend1 = CtrlF:controls:ITEM(1).
  calend1:VALUE = TODAY.
  fecha = calend1:VALUE.

  dt1:HIDDEN = FALSE.
  busqueda:HIDDEN = TRUE.

  RUN busca(fecha).
  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE busca C-Win 
PROCEDURE busca :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE INPUT  PARAMETER fecha1 AS DATE       NO-UNDO.

    HBr = QUERY {&BROWSE-NAME}:HANDLE.
    HBr:QUERY-PREPARE("FOR EACH Ticket WHERE Ticket.Fecha = " + STRING(fecha1) + " AND Ticket.IdCajon = " + STRING(giCajon) + " NO-LOCK, EACH Cliente OF Ticket NO-LOCK BY Ticket.folioTicket DESCENDING").
    HBr:QUERY-OPEN().

    APPLY "VALUE-CHANGED" TO BROWSE-1 IN FRAME {&FRAME-NAME}.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE buscacte C-Win 
PROCEDURE buscacte :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE INPUT  PARAMETER iCte AS INTEGER    NO-UNDO.


  HBr = QUERY {&BROWSE-NAME}:HANDLE.
  HBr:QUERY-PREPARE("FOR EACH Ticket WHERE Ticket.IdCliente = " + STRING(iCte) + " AND Ticket.IdCajon = " + STRING(giCajon) + " NO-LOCK, EACH Cliente OF Ticket NO-LOCK BY Ticket.Fecha DESCENDING").
  HBr:QUERY-OPEN().

  APPLY "VALUE-CHANGED" TO BROWSE-1 IN FRAME {&FRAME-NAME}.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE calc C-Win 
PROCEDURE calc :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE VARIABLE dTot AS DECIMAL    NO-UNDO.

FIND CURRENT Ticket SHARE-LOCK NO-ERROR.
IF AVAILABLE Ticket THEN DO:
    dTot = 0.
    
    FOR EACH DetTIcket WHERE DetTicket.IdTicket = Ticket.IdTicket NO-LOCK:
        dTot = dTot + (DetTicket.cant * DetTicket.precio).
    END.
    
    DISPLAY dTot @ FTot 
        Ticket.Efectivo WITH FRAME {&FRAME-NAME}.
END.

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

OCXFile = SEARCH( "LTicket2.wrx":U ).
IF OCXFile = ? THEN
  OCXFile = SEARCH(SUBSTRING(THIS-PROCEDURE:FILE-NAME, 1,
                     R-INDEX(THIS-PROCEDURE:FILE-NAME, ".":U), "CHARACTER":U) + "wrx":U).

IF OCXFile <> ? THEN
DO:
  ASSIGN
    chdt1 = dt1:COM-HANDLE
    UIB_S = chdt1:LoadControls( OCXFile, "dt1":U)
  .
  RUN initialize-controls IN THIS-PROCEDURE NO-ERROR.
END.
ELSE MESSAGE "LTicket2.wrx":U SKIP(1)
             "The binary control file could not be found. The controls cannot be loaded."
             VIEW-AS ALERT-BOX TITLE "Controls Not Loaded".

&ENDIF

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
  DISPLAY RADIO-SET-3 busqueda FTot FHora 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  IF AVAILABLE Ticket THEN 
    DISPLAY Ticket.Efectivo 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE RADIO-SET-3 busqueda Btnbuscar BROWSE-1 BROWSE-2 Salir BtnImprime 
         Ticket.Efectivo FTot FHora 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

