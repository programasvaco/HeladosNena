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
DEFINE SHARED VARIABLE iUsuario AS INTEGER    NO-UNDO.
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
DEFINE VARIABLE iModulo AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE DirReg AS RECID      NO-UNDO.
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
&Scoped-define BROWSE-NAME BROWSE-4

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES CatVentanas CatModulos

/* Definitions for BROWSE BROWSE-4                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-4 CatVentanas.IdVentana ~
CatVentanas.Nombre CatModulos.Nombre CatVentanas.Archivo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-4 
&Scoped-define QUERY-STRING-BROWSE-4 FOR EACH CatVentanas NO-LOCK, ~
      EACH CatModulos OF CatVentanas NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-4 OPEN QUERY BROWSE-4 FOR EACH CatVentanas NO-LOCK, ~
      EACH CatModulos OF CatVentanas NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-4 CatVentanas CatModulos
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-4 CatVentanas
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-4 CatModulos


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-4}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS CatVentanas.IdVentana CatVentanas.Nombre ~
CatModulos.Nombre CatVentanas.Archivo 
&Scoped-define ENABLED-TABLES CatVentanas CatModulos
&Scoped-define FIRST-ENABLED-TABLE CatVentanas
&Scoped-define SECOND-ENABLED-TABLE CatModulos
&Scoped-Define ENABLED-OBJECTS BtnNueva BROWSE-4 BtnSalir 
&Scoped-Define DISPLAYED-FIELDS CatVentanas.IdVentana CatVentanas.Nombre ~
CatModulos.Nombre CatVentanas.Archivo 
&Scoped-define DISPLAYED-TABLES CatVentanas CatModulos
&Scoped-define FIRST-DISPLAYED-TABLE CatVentanas
&Scoped-define SECOND-DISPLAYED-TABLE CatModulos


/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnNueva 
     LABEL "Nueva" 
     SIZE 15 BY 1.14.

DEFINE BUTTON BtnSalir 
     LABEL "&Salir" 
     SIZE 15 BY 1.14.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-4 FOR 
      CatVentanas, 
      CatModulos SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-4 C-Win _STRUCTURED
  QUERY BROWSE-4 NO-LOCK DISPLAY
      CatVentanas.IdVentana COLUMN-LABEL "Clave" FORMAT "->,>>>,>>9":U
            WIDTH 9.2
      CatVentanas.Nombre COLUMN-LABEL "Ventana" FORMAT "X(20)":U
            WIDTH 38.2
      CatModulos.Nombre COLUMN-LABEL "Modulo" FORMAT "X(20)":U
            WIDTH 35.2
      CatVentanas.Archivo FORMAT "X(50)":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 128 BY 15.48 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     CatVentanas.IdVentana AT ROW 1.95 COL 17 COLON-ALIGNED
          LABEL "Clave"
          VIEW-AS FILL-IN 
          SIZE 16 BY 1
     BtnNueva AT ROW 1.95 COL 89
     CatVentanas.Nombre AT ROW 3 COL 17 COLON-ALIGNED
          LABEL "Ventana"
          VIEW-AS FILL-IN 
          SIZE 52 BY 1
     CatModulos.Nombre AT ROW 4.1 COL 17 COLON-ALIGNED
          LABEL "Modulo"
          VIEW-AS FILL-IN 
          SIZE 52 BY 1
     CatVentanas.Archivo AT ROW 4.1 COL 81 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 52 BY 1
     BROWSE-4 AT ROW 5.29 COL 8
     BtnSalir AT ROW 22.43 COL 113
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 140.4 BY 24.05.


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
         TITLE              = "Catalago Ventanas"
         HEIGHT             = 24.05
         WIDTH              = 140.4
         MAX-HEIGHT         = 24.05
         MAX-WIDTH          = 140.4
         VIRTUAL-HEIGHT     = 24.05
         VIRTUAL-WIDTH      = 140.4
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
/* BROWSE-TAB BROWSE-4 Archivo DEFAULT-FRAME */
ASSIGN 
       CatVentanas.Archivo:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN CatVentanas.IdVentana IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
ASSIGN 
       CatVentanas.IdVentana:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN CatVentanas.Nombre IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
ASSIGN 
       CatVentanas.Nombre:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN CatModulos.Nombre IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
ASSIGN 
       CatModulos.Nombre:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-4
/* Query rebuild information for BROWSE BROWSE-4
     _TblList          = "base.CatVentanas,base.CatModulos OF base.CatVentanas"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > base.CatVentanas.IdVentana
"CatVentanas.IdVentana" "Clave" ? "integer" ? ? ? ? ? ? no ? no no "9.2" yes no no "U" "" ""
     _FldNameList[2]   > base.CatVentanas.Nombre
"CatVentanas.Nombre" "Ventana" ? "character" ? ? ? ? ? ? no ? no no "38.2" yes no no "U" "" ""
     _FldNameList[3]   > base.CatModulos.Nombre
"CatModulos.Nombre" "Modulo" ? "character" ? ? ? ? ? ? no ? no no "35.2" yes no no "U" "" ""
     _FldNameList[4]   = base.CatVentanas.Archivo
     _Query            is OPENED
*/  /* BROWSE BROWSE-4 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Catalago Ventanas */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Catalago Ventanas */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME CatVentanas.Archivo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL CatVentanas.Archivo C-Win
ON RETURN OF CatVentanas.Archivo IN FRAME DEFAULT-FRAME /* Archivo */
DO:
    MESSAGE "¿Guardar Ventana?"
        VIEW-AS ALERT-BOX INFO BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp = YES THEN DO:
        FIND FIRST CatVentanas WHERE CatVentanas.IdVentana = INTEGER(CatVentanas.IdVentana:SCREEN-VALUE) SHARE-LOCK NO-ERROR.
        IF NOT AVAILABLE CatVentanas THEN DO:
            CREATE CatVentanas.
            ASSIGN CatVentanas.IdVentana = (sigue + 1).

            RUN RegAudit.p (INPUT "Inserta Ventana Nueva", iUsuario, 0, CatVentanas.IdVentana).

            RUN IncrementaSiguiente.p (INPUT "Ventanas").
        END.
        UPDATE CatVentanas.IdModulo = iModulo
            CatVentanas.Nombre = CatVentanas.Nombre:SCREEN-VALUE
            CatVentanas.Archivo = CatVentanas.Archivo:SCREEN-VALUE.
        
        CLEAR FRAME {&FRAME-NAME} ALL NO-PAUSE.
        {&OPEN-QUERY-{&BROWSE-NAME}}
        CatModulos.Nombre:READ-ONLY = TRUE.
        CatVentanas.Archivo:READ-ONLY = TRUE.
        CatVentanas.Nombre:READ-ONLY = TRUE.
        APPLY "ENTRY" TO {&BROWSE-NAME} IN FRAME {&FRAME-NAME}.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-4
&Scoped-define SELF-NAME BROWSE-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-4 C-Win
ON DEFAULT-ACTION OF BROWSE-4 IN FRAME DEFAULT-FRAME
DO:
    CatModulos.Nombre:READ-ONLY = FALSE.
    CatVentanas.Archivo:READ-ONLY = FALSE.
    CatVentanas.Nombre:READ-ONLY = FALSE.
    FIND CURRENT CatVentanas SHARE-LOCK.
    FIND FIRST CatModulos WHERE CatModulos.IdModulo = CatVentanas.IdModulo NO-LOCK NO-ERROR.
        IF AVAILABLE CatModulos THEN DO:
            iModulo = CatModulos.IdModulo.
            DISPLAY CatModulos.Nombre
                CatVentanas.Archivo 
                CatVentanas.IdVentana 
                CatVentanas.Nombre WITH FRAME {&FRAME-NAME}.

            RUN RegAudit.p (INPUT "Modifica Ventana", iUsuario, 0, CatVentanas.IdVentana).
        END.
    APPLY "ENTRY" TO CatVentanas.Nombre IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNueva
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNueva C-Win
ON CHOOSE OF BtnNueva IN FRAME DEFAULT-FRAME /* Nueva */
DO:
    RUN ObtenSiguiente.p (INPUT "Ventanas", OUTPUT sigue).  
    DISPLAY (sigue + 1) @ CatVentanas.IdVentana WITH FRAME {&FRAME-NAME}.
    CatModulos.Nombre:READ-ONLY = FALSE.
    CatVentanas.Archivo:READ-ONLY = FALSE.
    CatVentanas.Nombre:READ-ONLY = FALSE.
    APPLY "ENTRY" TO CatVentanas.Nombre IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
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


&Scoped-define SELF-NAME CatModulos.Nombre
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL CatModulos.Nombre C-Win
ON F2 OF CatModulos.Nombre IN FRAME DEFAULT-FRAME /* Modulo */
DO:
    DirReg = ?.
    RUN LModulos.w.
    IF DirReg <> ? THEN DO:
        FIND FIRST CatModulos WHERE RECID(CatModulos) = DirReg NO-LOCK NO-ERROR.
        IF AVAILABLE CatModulos THEN DO:
            iModulo = CatModulos.IdModulo.
            DISPLAY CatModulos.Nombre WITH FRAME {&FRAME-NAME}.
            APPLY "ENTRY" TO CatVentanas.Archivo IN FRAME {&FRAME-NAME}.
            RETURN NO-APPLY.
        END.
    END.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL CatModulos.Nombre C-Win
ON RETURN OF CatModulos.Nombre IN FRAME DEFAULT-FRAME /* Modulo */
DO:
    IF CatModulos.Nombre:SCREEN-VALUE = "" THEN DO:
        APPLY "F2" TO SELF IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
    ELSE DO:
        FIND FIRST CatModulos WHERE CatModulos.Nombre = CatModulos.Nombre:SCREEN-VALUE NO-LOCK NO-ERROR.
        IF AVAILABLE CatModulos THEN DO:
            iModulo = CatModulos.IdModulo.
            APPLY "ENTRY" TO CatVentanas.Archivo IN FRAME {&FRAME-NAME}.
            RETURN NO-APPLY.
        END.
        ELSE DO:
            MESSAGE "No se encuentra el modulo"
                VIEW-AS ALERT-BOX INFO BUTTONS OK.
            RETURN NO-APPLY.
        END.
    END.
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
  APPLY "ENTRY" TO {&BROWSE-NAME} IN FRAME {&FRAME-NAME}.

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
  IF AVAILABLE CatModulos THEN 
    DISPLAY CatModulos.Nombre 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  IF AVAILABLE CatVentanas THEN 
    DISPLAY CatVentanas.IdVentana CatVentanas.Nombre CatVentanas.Archivo 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE CatVentanas.IdVentana BtnNueva CatVentanas.Nombre CatModulos.Nombre 
         CatVentanas.Archivo BROWSE-4 BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

