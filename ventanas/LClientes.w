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
DEFINE NEW SHARED VARIABLE cTexto AS CHARACTER  NO-UNDO.
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */
DEFINE VARIABLE HBr AS HANDLE     NO-UNDO.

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
&Scoped-define INTERNAL-TABLES Cliente

/* Definitions for BROWSE BROWSE-5                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-5 Cliente.Nombre Cliente.Apodo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-5 
&Scoped-define QUERY-STRING-BROWSE-5 FOR EACH Cliente ~
      WHERE Cliente.Stat > 0 NO-LOCK ~
    BY Cliente.Nombre INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-5 OPEN QUERY BROWSE-5 FOR EACH Cliente ~
      WHERE Cliente.Stat > 0 NO-LOCK ~
    BY Cliente.Nombre INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-5 Cliente
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-5 Cliente


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-5}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS busqueda BtnBuscar BtnBorra BROWSE-5 ~
BtnInsertar BtnModificar BtnEliminar BtnSalir 
&Scoped-Define DISPLAYED-OBJECTS busqueda 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnBorra 
     LABEL "Borrar" 
     SIZE 11 BY 1.43.

DEFINE BUTTON BtnBuscar 
     LABEL "Buscar" 
     SIZE 11 BY 1.43.

DEFINE BUTTON BtnEliminar 
     LABEL "Eliminar" 
     SIZE 13 BY 2.14.

DEFINE BUTTON BtnInsertar 
     LABEL "Insertar" 
     SIZE 13 BY 2.14.

DEFINE BUTTON BtnModificar 
     LABEL "Modificar" 
     SIZE 13 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 13 BY 2.14.

DEFINE VARIABLE busqueda AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 83 BY 1.43
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-5 FOR 
      Cliente SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-5 C-Win _STRUCTURED
  QUERY BROWSE-5 NO-LOCK DISPLAY
      Cliente.Nombre FORMAT "X(80)":U WIDTH 80.2
      Cliente.Apodo FORMAT "X(40)":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 145 BY 19.29
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     busqueda AT ROW 2.43 COL 3 COLON-ALIGNED NO-LABEL
     BtnBuscar AT ROW 2.43 COL 90
     BtnBorra AT ROW 2.43 COL 109
     BROWSE-5 AT ROW 4.1 COL 5
     BtnInsertar AT ROW 4.1 COL 153
     BtnModificar AT ROW 6.48 COL 153
     BtnEliminar AT ROW 8.86 COL 153
     BtnSalir AT ROW 21 COL 153
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 171.2 BY 23.95.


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
         TITLE              = "Listado de Clientes"
         HEIGHT             = 23.95
         WIDTH              = 171.2
         MAX-HEIGHT         = 23.95
         MAX-WIDTH          = 171.2
         VIRTUAL-HEIGHT     = 23.95
         VIRTUAL-WIDTH      = 171.2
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
/* BROWSE-TAB BROWSE-5 BtnBorra DEFAULT-FRAME */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-5
/* Query rebuild information for BROWSE BROWSE-5
     _TblList          = "base.Cliente"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.Cliente.Nombre|yes"
     _Where[1]         = "Cliente.Stat > 0"
     _FldNameList[1]   > base.Cliente.Nombre
"Cliente.Nombre" ? ? "character" ? ? ? ? ? ? no ? no no "80.2" yes no no "U" "" ""
     _FldNameList[2]   = base.Cliente.Apodo
     _Query            is OPENED
*/  /* BROWSE BROWSE-5 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Listado de Clientes */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Listado de Clientes */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnBorra
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnBorra C-Win
ON CHOOSE OF BtnBorra IN FRAME DEFAULT-FRAME /* Borrar */
DO:
    cTexto = "".
    DISPLAY cTexto @ busqueda WITH FRAME {&FRAME-NAME}.

    HBr = QUERY {&BROWSE-NAME}:HANDLE.
    HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Stat > 0 NO-LOCK BY Cliente.Nombre").
    HBr:QUERY-OPEN(). 
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnBuscar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnBuscar C-Win
ON CHOOSE OF BtnBuscar IN FRAME DEFAULT-FRAME /* Buscar */
DO:
    HBr = QUERY {&BROWSE-NAME}:HANDLE.
    HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Stat > 0 AND Cliente.Nombre BEGINS " + QUOTER(busqueda:SCREEN-VALUE) + " OR  Cliente.Apodo BEGINS " + QUOTER(busqueda:SCREEN-VALUE) + " NO-LOCK BY Cliente.Nombre").
    HBr:QUERY-OPEN().
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnEliminar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnEliminar C-Win
ON CHOOSE OF BtnEliminar IN FRAME DEFAULT-FRAME /* Eliminar */
DO:
    FIND CURRENT Cliente SHARE-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        IF Cliente.Saldo = 0 THEN DO:
            IF Cliente.IdCliente = 1 THEN 
                RETURN NO-APPLY.
            UPDATE Cliente.Stat = 0.
            APPLY "CHOOSE" TO BtnBorra IN FRAME {&FRAME-NAME}.
        END.
        ELSE DO:
            MESSAGE "Cliente Con Saldo Pendiente"
                VIEW-AS ALERT-BOX ERROR BUTTONS OK.
            RETURN NO-APPLY.
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnInsertar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnInsertar C-Win
ON CHOOSE OF BtnInsertar IN FRAME DEFAULT-FRAME /* Insertar */
DO:
    RUN CClientes.w.

    APPLY "CHOOSE" TO BtnBorra IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnModificar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnModificar C-Win
ON CHOOSE OF BtnModificar IN FRAME DEFAULT-FRAME /* Modificar */
DO:
    DEFINE VARIABLE HModCli AS HANDLE     NO-UNDO.
    
    FIND CURRENT Cliente NO-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        IF NOT VALID-HANDLE(HModCli) THEN
            RUN CClientes.w PERSISTEN SET HModCli.
        RUN CargaCli IN HModCli (Cliente.IdCliente).
    
        WAIT-FOR CLOSE OF HModCli.
    
    END.

    APPLY "CHOOSE" TO BtnBorra IN FRAME {&FRAME-NAME}.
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


&Scoped-define SELF-NAME busqueda
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL busqueda C-Win
ON MOUSE-SELECT-CLICK OF busqueda IN FRAME DEFAULT-FRAME
DO:
    cTexto = "".

    RUN DialTeclado.w.
    
    DISPLAY cTexto @ busqueda WITH FRAME {&FRAME-NAME}.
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

  /*CENTRANDO LA VENTANA*/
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
  DISPLAY busqueda 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE busqueda BtnBuscar BtnBorra BROWSE-5 BtnInsertar BtnModificar 
         BtnEliminar BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

