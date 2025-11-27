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
&Scoped-define INTERNAL-TABLES Categoria

/* Definitions for BROWSE BROWSE-5                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-5 Categoria.Descripcion ~
Categoria.Orden 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-5 
&Scoped-define QUERY-STRING-BROWSE-5 FOR EACH Categoria ~
      WHERE Categoria.Stat <> 0 NO-LOCK ~
    BY Categoria.Orden INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-5 OPEN QUERY BROWSE-5 FOR EACH Categoria ~
      WHERE Categoria.Stat <> 0 NO-LOCK ~
    BY Categoria.Orden INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-5 Categoria
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-5 Categoria


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-5}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BtnNueva BROWSE-5 BtnModificar-2 BtnElimina ~
BtnSube BtnSalir BtnBaja 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnBaja 
     LABEL "-" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON BtnElimina 
     LABEL "Elimina" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnModificar-2 
     LABEL "Modificar" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnNueva 
     LABEL "Nueva" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnSube 
     LABEL "+" 
     SIZE 11 BY 2.14
     FONT 9.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-5 FOR 
      Categoria SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-5 C-Win _STRUCTURED
  QUERY BROWSE-5 NO-LOCK DISPLAY
      Categoria.Descripcion FORMAT "X(50)":U WIDTH 44.2
      Categoria.Orden FORMAT "->,>>>,>>9":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 66 BY 14.29
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BtnNueva AT ROW 1.71 COL 3
     BROWSE-5 AT ROW 1.71 COL 16
     BtnModificar-2 AT ROW 4.33 COL 3
     BtnElimina AT ROW 6.71 COL 3
     BtnSube AT ROW 9.81 COL 3
     BtnSalir AT ROW 9.81 COL 86
     BtnBaja AT ROW 12.19 COL 3
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 97.8 BY 16.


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
         TITLE              = "Listado Categorías"
         HEIGHT             = 16
         WIDTH              = 97.8
         MAX-HEIGHT         = 16
         MAX-WIDTH          = 106
         VIRTUAL-HEIGHT     = 16
         VIRTUAL-WIDTH      = 106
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
/* BROWSE-TAB BROWSE-5 BtnNueva DEFAULT-FRAME */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-5
/* Query rebuild information for BROWSE BROWSE-5
     _TblList          = "base.Categoria"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.Categoria.Orden|yes"
     _Where[1]         = "Categoria.Stat <> 0"
     _FldNameList[1]   > base.Categoria.Descripcion
"Categoria.Descripcion" ? ? "character" ? ? ? ? ? ? no ? no no "44.2" yes no no "U" "" ""
     _FldNameList[2]   = base.Categoria.Orden
     _Query            is OPENED
*/  /* BROWSE BROWSE-5 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Listado Categorías */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Listado Categorías */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnBaja
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnBaja C-Win
ON CHOOSE OF BtnBaja IN FRAME DEFAULT-FRAME /* - */
DO:
    DEFINE VARIABLE iNvo AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iTmp AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iAct AS INTEGER    NO-UNDO.
    /* define valor de temporal */
    iTmp = 9999.
    /* busca el valor de actual */
    FIND CURRENT Categoria SHARE-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        iAct = Categoria.Orden.
        /* asigna valor del anterior */
        iNvo = Categoria.Orden + 1.
    END.
    RELEASE Categoria.
    /* valida que exista el nuevo */
    FIND FIRST Categoria WHERE Categoria.Orden = iNvo SHARE-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        /* existe se va a temporal */
        UPDATE Categoria.Orden = iTmp.
    END.
    /* no existe anterior */
    ELSE DO:
        /* cambia directamanete al nuevo*/
        FIND FIRST Categoria WHERE Categoria.Orden = iAct SHARE-LOCK NO-ERROR.
        IF AVAILABLE Categoria THEN DO:
            UPDATE Categoria.Orden = iNvo.
            {&OPEN-QUERY-{&BROWSE-NAME}}
            RETURN NO-APPLY.
        END.
    END.
    RELEASE Categoria.
    /* applica el cambio */
    FIND FIRST Categoria WHERE Categoria.Orden = iAct SHARE-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        UPDATE Categoria.Orden = iNvo.
    END.
    RELEASE Categoria.
    /* regresa el temporal  */
    FIND FIRST Categoria WHERE Categoria.Orden = iTmp SHARE-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        UPDATE Categoria.Orden = iAct.
    END.
    RELEASE Categoria.

    {&OPEN-QUERY-{&BROWSE-NAME}}

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnElimina
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnElimina C-Win
ON CHOOSE OF BtnElimina IN FRAME DEFAULT-FRAME /* Elimina */
DO:
    FIND CURRENT Categoria SHARE-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        MESSAGE "¿Eliminar la categoria selecionada?"
            VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
        IF resp THEN 
            DELETE Categoria.
        
        {&OPEN-QUERY-BROWSE-5}
    END.
    ELSE DO:
        MESSAGE "No se selecciono categoría"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        RETURN NO-APPLY.
    END.
    
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnModificar-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnModificar-2 C-Win
ON CHOOSE OF BtnModificar-2 IN FRAME DEFAULT-FRAME /* Modificar */
DO:
    DEFINE VARIABLE HModCate AS HANDLE     NO-UNDO.
    
    FIND CURRENT Categoria NO-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        IF NOT VALID-HANDLE(HModCate) THEN
            RUN CCatego.w PERSISTEN SET HModCate.
        RUN CargaCat IN HModCate (base.Categoria.IdCategoria).
    
        WAIT-FOR CLOSE OF HModCate.
        {&OPEN-QUERY-BROWSE-5}
    END.
    ELSE DO:
        MESSAGE "No se selecciono categoría"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        RETURN NO-APPLY.
    END.
    
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNueva
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNueva C-Win
ON CHOOSE OF BtnNueva IN FRAME DEFAULT-FRAME /* Nueva */
DO:
    RUN CCatego.w.

    {&OPEN-QUERY-{&BROWSE-NAME}}
    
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


&Scoped-define SELF-NAME BtnSube
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSube C-Win
ON CHOOSE OF BtnSube IN FRAME DEFAULT-FRAME /* + */
DO:
    DEFINE VARIABLE iNvo AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iTmp AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iAct AS INTEGER    NO-UNDO.
    /* define valor de temporal */
    iTmp = 9999.
    /* busca el valor de actual */
    FIND CURRENT Categoria SHARE-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        iAct = Categoria.Orden.
        /* asigna valor del anterior */
        iNvo = Categoria.Orden - 1.
    END.
    RELEASE Categoria.
    /* valida que exista el nuevo */
    FIND FIRST Categoria WHERE Categoria.Orden = iNvo SHARE-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        /* existe se va a temporal */
        UPDATE Categoria.Orden = iTmp.
    END.
    /* no existe anterior */
    ELSE DO:
        /* cambia directamanete al nuevo*/
        FIND FIRST Categoria WHERE Categoria.Orden = iAct SHARE-LOCK NO-ERROR.
        IF AVAILABLE Categoria THEN DO:
            UPDATE Categoria.Orden = iNvo.
            {&OPEN-QUERY-{&BROWSE-NAME}}
            RETURN NO-APPLY.
        END.
    END.
    RELEASE Categoria.
    /* applica el cambio */
    FIND FIRST Categoria WHERE Categoria.Orden = iAct SHARE-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        UPDATE Categoria.Orden = iNvo.
    END.
    RELEASE Categoria.
    /* regresa el temporal  */
    FIND FIRST Categoria WHERE Categoria.Orden = iTmp SHARE-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        UPDATE Categoria.Orden = iAct.
    END.
    RELEASE Categoria.

    {&OPEN-QUERY-{&BROWSE-NAME}}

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
  ENABLE BtnNueva BROWSE-5 BtnModificar-2 BtnElimina BtnSube BtnSalir BtnBaja 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

