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
&Scoped-define BROWSE-NAME BROWSE-5

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Articulo Inventario Kardex

/* Definitions for BROWSE BROWSE-5                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-5 Articulo.Nombre 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-5 
&Scoped-define QUERY-STRING-BROWSE-5 FOR EACH Articulo ~
      WHERE Articulo.Stat > 0 NO-LOCK ~
    BY Articulo.orden INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-5 OPEN QUERY BROWSE-5 FOR EACH Articulo ~
      WHERE Articulo.Stat > 0 NO-LOCK ~
    BY Articulo.orden INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-5 Articulo
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-5 Articulo


/* Definitions for BROWSE BROWSE-6                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-6 Inventario.Variedad ~
Inventario.Existencia 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-6 
&Scoped-define QUERY-STRING-BROWSE-6 FOR EACH Inventario ~
      WHERE Inventario.IdArticulo = Articulo.IdArticulo NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-6 OPEN QUERY BROWSE-6 FOR EACH Inventario ~
      WHERE Inventario.IdArticulo = Articulo.IdArticulo NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-6 Inventario
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-6 Inventario


/* Definitions for BROWSE BROWSE-7                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-7 Kardex.IdKardex Kardex.Fecha ~
Kardex.IdLote Kardex.CliPro Kardex.Referencia Kardex.IdMovimiento ~
Kardex.Cantidad Kardex.Costo Kardex.Precio ~
IF (Kardex.Precio = 0) THEN (Kardex.Cantidad * Kardex.Costo) ELSE (Kardex.Cantidad * Kardex.Precio) 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-7 
&Scoped-define QUERY-STRING-BROWSE-7 FOR EACH Kardex ~
      WHERE Kardex.IdLote = Inventario.IdLote NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-7 OPEN QUERY BROWSE-7 FOR EACH Kardex ~
      WHERE Kardex.IdLote = Inventario.IdLote NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-7 Kardex
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-7 Kardex


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-5}~
    ~{&OPEN-QUERY-BROWSE-6}~
    ~{&OPEN-QUERY-BROWSE-7}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BROWSE-5 BROWSE-6 BtnSalir BtnRegresa ~
BROWSE-7 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnRegresa 
     LABEL "Regresa" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 11 BY 2.14.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-5 FOR 
      Articulo SCROLLING.

DEFINE QUERY BROWSE-6 FOR 
      Inventario SCROLLING.

DEFINE QUERY BROWSE-7 FOR 
      Kardex SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-5 C-Win _STRUCTURED
  QUERY BROWSE-5 NO-LOCK DISPLAY
      Articulo.Nombre FORMAT "X(50)":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 68 BY 14.05
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-6 C-Win _STRUCTURED
  QUERY BROWSE-6 NO-LOCK DISPLAY
      Inventario.Variedad FORMAT "X(50)":U WIDTH 71.2
      Inventario.Existencia FORMAT "->,>>>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 103 BY 14.29
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-7
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-7 C-Win _STRUCTURED
  QUERY BROWSE-7 NO-LOCK DISPLAY
      Kardex.IdKardex FORMAT "->,>>>,>>9":U WIDTH 13.2
      Kardex.Fecha FORMAT "99/99/99":U WIDTH 11.2
      Kardex.IdLote FORMAT "->,>>>,>>9":U WIDTH 14.2
      Kardex.CliPro FORMAT "->,>>>,>>9":U WIDTH 12.2
      Kardex.Referencia FORMAT "X(50)":U
      Kardex.IdMovimiento FORMAT "->,>>>,>>9":U
      Kardex.Cantidad FORMAT "->,>>>,>>9.99":U WIDTH 16.4
      Kardex.Costo FORMAT "->>,>>9.99":U WIDTH 13.2
      Kardex.Precio FORMAT "->>,>>9.99":U WIDTH 12.2
      IF (Kardex.Precio = 0) THEN (Kardex.Cantidad * Kardex.Costo) ELSE (Kardex.Cantidad * Kardex.Precio) COLUMN-LABEL "Importe"
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 184 BY 11.91 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BROWSE-5 AT ROW 1.95 COL 4
     BROWSE-6 AT ROW 1.95 COL 73
     BtnSalir AT ROW 1.95 COL 177
     BtnRegresa AT ROW 7.19 COL 177.2
     BROWSE-7 AT ROW 16.71 COL 4
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 191.2 BY 28.57.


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
         TITLE              = "Kardex"
         HEIGHT             = 28.57
         WIDTH              = 191.2
         MAX-HEIGHT         = 28.57
         MAX-WIDTH          = 209.8
         VIRTUAL-HEIGHT     = 28.57
         VIRTUAL-WIDTH      = 209.8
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
/* BROWSE-TAB BROWSE-7 BtnRegresa DEFAULT-FRAME */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-5
/* Query rebuild information for BROWSE BROWSE-5
     _TblList          = "base.Articulo"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.Articulo.orden|yes"
     _Where[1]         = "Articulo.Stat > 0"
     _FldNameList[1]   = base.Articulo.Nombre
     _Query            is OPENED
*/  /* BROWSE BROWSE-5 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-6
/* Query rebuild information for BROWSE BROWSE-6
     _TblList          = "base.Inventario"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "Inventario.IdArticulo = Articulo.IdArticulo"
     _FldNameList[1]   > base.Inventario.Variedad
"Inventario.Variedad" ? ? "character" ? ? ? ? ? ? no ? no no "71.2" yes no no "U" "" ""
     _FldNameList[2]   = base.Inventario.Existencia
     _Query            is OPENED
*/  /* BROWSE BROWSE-6 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-7
/* Query rebuild information for BROWSE BROWSE-7
     _TblList          = "base.Kardex"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "Kardex.IdLote = Inventario.IdLote"
     _FldNameList[1]   > base.Kardex.IdKardex
"Kardex.IdKardex" ? ? "integer" ? ? ? ? ? ? no ? no no "13.2" yes no no "U" "" ""
     _FldNameList[2]   > base.Kardex.Fecha
"Kardex.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "11.2" yes no no "U" "" ""
     _FldNameList[3]   > base.Kardex.IdLote
"Kardex.IdLote" ? ? "integer" ? ? ? ? ? ? no ? no no "14.2" yes no no "U" "" ""
     _FldNameList[4]   > base.Kardex.CliPro
"Kardex.CliPro" ? ? "integer" ? ? ? ? ? ? no ? no no "12.2" yes no no "U" "" ""
     _FldNameList[5]   = base.Kardex.Referencia
     _FldNameList[6]   = base.Kardex.IdMovimiento
     _FldNameList[7]   > base.Kardex.Cantidad
"Kardex.Cantidad" ? ? "decimal" ? ? ? ? ? ? no ? no no "16.4" yes no no "U" "" ""
     _FldNameList[8]   > base.Kardex.Costo
"Kardex.Costo" ? ? "decimal" ? ? ? ? ? ? no ? no no "13.2" yes no no "U" "" ""
     _FldNameList[9]   > base.Kardex.Precio
"Kardex.Precio" ? ? "decimal" ? ? ? ? ? ? no ? no no "12.2" yes no no "U" "" ""
     _FldNameList[10]   > "_<CALC>"
"IF (Kardex.Precio = 0) THEN (Kardex.Cantidad * Kardex.Costo) ELSE (Kardex.Cantidad * Kardex.Precio)" "Importe" ? ? ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-7 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Kardex */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Kardex */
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
    FIND CURRENT Articulo NO-ERROR.
    IF AVAILABLE Articulo THEN DO:
        {&OPEN-QUERY-BROWSE-6}
        {&OPEN-QUERY-BROWSE-7}
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-6
&Scoped-define SELF-NAME BROWSE-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-6 C-Win
ON VALUE-CHANGED OF BROWSE-6 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT Inventario NO-ERROR.
    IF AVAILABLE Inventario THEN DO:
        {&OPEN-QUERY-BROWSE-7}
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnRegresa
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnRegresa C-Win
ON CHOOSE OF BtnRegresa IN FRAME DEFAULT-FRAME /* Regresa */
DO:
    FIND CURRENT Inventario SHARE-LOCK NO-ERROR.
    IF AVAILABLE Inventario THEN DO:
        UPDATE Inventario.Stat = 1.
        MESSAGE "Aplicado"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        APPLY "ENTRY" TO BROWSE-6 IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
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


&Scoped-define BROWSE-NAME BROWSE-5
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
  ENABLE BROWSE-5 BROWSE-6 BtnSalir BtnRegresa BROWSE-7 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

