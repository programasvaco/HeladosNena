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
&Scoped-define INTERNAL-TABLES Cliente Cxc Ticket DetCxc

/* Definitions for BROWSE BROWSE-1                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-1 Cliente.Nombre Cliente.Saldo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-1 
&Scoped-define QUERY-STRING-BROWSE-1 FOR EACH Cliente ~
      WHERE Cliente.Stat > 0 ~
 AND Cliente.Saldo <> 0 NO-LOCK ~
    BY Cliente.Saldo DESCENDING INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-1 OPEN QUERY BROWSE-1 FOR EACH Cliente ~
      WHERE Cliente.Stat > 0 ~
 AND Cliente.Saldo <> 0 NO-LOCK ~
    BY Cliente.Saldo DESCENDING INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-1 Cliente
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-1 Cliente


/* Definitions for BROWSE BROWSE-15                                     */
&Scoped-define FIELDS-IN-QUERY-BROWSE-15 Cxc.Fecha Ticket.folioTicket ~
Cxc.Saldo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-15 
&Scoped-define QUERY-STRING-BROWSE-15 FOR EACH Cxc ~
      WHERE Cxc.IdCliente = Cliente.IdCliente NO-LOCK, ~
      EACH Ticket WHERE TRUE /* Join to Cxc incomplete */ ~
      AND Ticket.IdTicket = INTEGER(Cxc.Referencia) NO-LOCK ~
    BY Cxc.Fecha DESCENDING INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-15 OPEN QUERY BROWSE-15 FOR EACH Cxc ~
      WHERE Cxc.IdCliente = Cliente.IdCliente NO-LOCK, ~
      EACH Ticket WHERE TRUE /* Join to Cxc incomplete */ ~
      AND Ticket.IdTicket = INTEGER(Cxc.Referencia) NO-LOCK ~
    BY Cxc.Fecha DESCENDING INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-15 Cxc Ticket
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-15 Cxc
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-15 Ticket


/* Definitions for BROWSE BROWSE-16                                     */
&Scoped-define FIELDS-IN-QUERY-BROWSE-16 DetCxc.Fecha DetCxc.Concepto ~
DetCxc.Referencia DetCxc.Importe ~
IF (DetCxc.Tipo = 1) THEN ("Cargo") ELSE ("Abono") 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-16 
&Scoped-define QUERY-STRING-BROWSE-16 FOR EACH DetCxc ~
      WHERE DetCxc.IdCxc = Cxc.IdCxc NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-16 OPEN QUERY BROWSE-16 FOR EACH DetCxc ~
      WHERE DetCxc.IdCxc = Cxc.IdCxc NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-16 DetCxc
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-16 DetCxc


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-1}~
    ~{&OPEN-QUERY-BROWSE-15}~
    ~{&OPEN-QUERY-BROWSE-16}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BROWSE-1 BROWSE-15 BROWSE-16 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-1 FOR 
      Cliente SCROLLING.

DEFINE QUERY BROWSE-15 FOR 
      Cxc, 
      Ticket SCROLLING.

DEFINE QUERY BROWSE-16 FOR 
      DetCxc SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-1 C-Win _STRUCTURED
  QUERY BROWSE-1 NO-LOCK DISPLAY
      Cliente.Nombre FORMAT "X(80)":U WIDTH 57.2
      Cliente.Saldo FORMAT "->,>>>,>>9.99":U WIDTH 18.4
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 81 BY 21.9 EXPANDABLE.

DEFINE BROWSE BROWSE-15
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-15 C-Win _STRUCTURED
  QUERY BROWSE-15 NO-LOCK DISPLAY
      Cxc.Fecha FORMAT "99/99/99":U WIDTH 15.2
      Ticket.folioTicket FORMAT "->,>>>,>>9":U WIDTH 19.2
      Cxc.Saldo FORMAT "->,>>>,>>9.99":U WIDTH 45.4
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 86 BY 11.43 EXPANDABLE.

DEFINE BROWSE BROWSE-16
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-16 C-Win _STRUCTURED
  QUERY BROWSE-16 NO-LOCK DISPLAY
      DetCxc.Fecha FORMAT "99/99/99":U
      DetCxc.Concepto FORMAT "X(50)":U WIDTH 24.2
      DetCxc.Referencia FORMAT "X(50)":U WIDTH 22.2
      DetCxc.Importe FORMAT "->,>>>,>>9.99":U WIDTH 15.2
      IF (DetCxc.Tipo = 1) THEN ("Cargo") ELSE ("Abono") COLUMN-LABEL "Tipo"
            WIDTH 7.4
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 86 BY 10.24 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BROWSE-1 AT ROW 1.95 COL 5
     BROWSE-15 AT ROW 1.95 COL 88
     BROWSE-16 AT ROW 13.62 COL 88
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 178.2 BY 24.19.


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
         TITLE              = "<insert window title>"
         HEIGHT             = 24.19
         WIDTH              = 178.2
         MAX-HEIGHT         = 24.19
         MAX-WIDTH          = 178.2
         VIRTUAL-HEIGHT     = 24.19
         VIRTUAL-WIDTH      = 178.2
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
/* BROWSE-TAB BROWSE-1 1 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-15 BROWSE-1 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-16 BROWSE-15 DEFAULT-FRAME */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-1
/* Query rebuild information for BROWSE BROWSE-1
     _TblList          = "base.Cliente"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.Cliente.Saldo|no"
     _Where[1]         = "Cliente.Stat > 0
 AND Cliente.Saldo <> 0"
     _FldNameList[1]   > base.Cliente.Nombre
"Nombre" ? ? "character" ? ? ? ? ? ? no ? no no "57.2" yes no no "U" "" ""
     _FldNameList[2]   > base.Cliente.Saldo
"Saldo" ? ? "decimal" ? ? ? ? ? ? no ? no no "18.4" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-1 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-15
/* Query rebuild information for BROWSE BROWSE-15
     _TblList          = "base.Cxc,base.Ticket WHERE base.Cxc ..."
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.Cxc.Fecha|no"
     _Where[1]         = "Cxc.IdCliente = Cliente.IdCliente"
     _Where[2]         = "Ticket.IdTicket = INTEGER(Cxc.Referencia)"
     _FldNameList[1]   > base.Cxc.Fecha
"Cxc.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "15.2" yes no no "U" "" ""
     _FldNameList[2]   > base.Ticket.folioTicket
"Ticket.folioTicket" ? ? "integer" ? ? ? ? ? ? no ? no no "19.2" yes no no "U" "" ""
     _FldNameList[3]   > base.Cxc.Saldo
"Cxc.Saldo" ? ? "decimal" ? ? ? ? ? ? no ? no no "45.4" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-15 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-16
/* Query rebuild information for BROWSE BROWSE-16
     _TblList          = "base.DetCxc"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "DetCxc.IdCxc = Cxc.IdCxc"
     _FldNameList[1]   = base.DetCxc.Fecha
     _FldNameList[2]   > base.DetCxc.Concepto
"Concepto" ? ? "character" ? ? ? ? ? ? no ? no no "24.2" yes no no "U" "" ""
     _FldNameList[3]   > base.DetCxc.Referencia
"Referencia" ? ? "character" ? ? ? ? ? ? no ? no no "22.2" yes no no "U" "" ""
     _FldNameList[4]   > base.DetCxc.Importe
"Importe" ? ? "decimal" ? ? ? ? ? ? no ? no no "15.2" yes no no "U" "" ""
     _FldNameList[5]   > "_<CALC>"
"IF (DetCxc.Tipo = 1) THEN (""Cargo"") ELSE (""Abono"")" "Tipo" ? ? ? ? ? ? ? ? no ? no no "7.4" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-16 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* <insert window title> */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* <insert window title> */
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
ON VALUE-CHANGED OF BROWSE-1 IN FRAME DEFAULT-FRAME /* Browse 1 */
DO:
    {&OPEN-QUERY-BROWSE-15}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-15
&Scoped-define SELF-NAME BROWSE-15
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-15 C-Win
ON VALUE-CHANGED OF BROWSE-15 IN FRAME DEFAULT-FRAME /* Browse 15 */
DO:
    {&OPEN-QUERY-BROWSE-16}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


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
  ENABLE BROWSE-1 BROWSE-15 BROWSE-16 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

