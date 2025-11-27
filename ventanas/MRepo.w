&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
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
DEFINE VARIABLE hPrograma AS HANDLE     NO-UNDO.
DEFINE SHARED VARIABLE iUsuario AS INTEGER    NO-UNDO.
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

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BUTTON-34 BUTTON-73 BUTTON-74 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME


/* ************************  Function Prototypes ********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION-FORWARD compruebaVentana C-Win 
FUNCTION compruebaVentana RETURNS LOGICAL
(INPUT cProg AS CHARACTER,
   INPUT cSource AS CHARACTER,
   OUTPUT phand AS HANDLE )  FORWARD.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BUTTON-34 
     LABEL "Caja" 
     SIZE 17 BY 2.14.

DEFINE BUTTON BUTTON-73 
     LABEL "Cortes" 
     SIZE 17 BY 2.14.

DEFINE BUTTON BUTTON-74 
     LABEL "Vta x Art" 
     SIZE 17 BY 2.14.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BUTTON-34 AT ROW 1.48 COL 5
     BUTTON-73 AT ROW 1.48 COL 26
     BUTTON-74 AT ROW 1.48 COL 47
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 157.8 BY 3.33.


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
         TITLE              = "Menu Reportes"
         COLUMN             = 14
         ROW                = 6.38
         HEIGHT             = 3.33
         WIDTH              = 157.8
         MAX-HEIGHT         = 16
         MAX-WIDTH          = 157.8
         VIRTUAL-HEIGHT     = 16
         VIRTUAL-WIDTH      = 157.8
         SHOW-IN-TASKBAR    = no
         CONTROL-BOX        = no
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
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Menu Reportes */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Menu Reportes */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-34
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-34 C-Win
ON CHOOSE OF BUTTON-34 IN FRAME DEFAULT-FRAME /* Caja */
DO:
    DEFINE VARIABLE hVentana AS HANDLE     NO-UNDO.
    
    IF NOT DYNAMIC-FUNCTION('compruebaVentana',
                            INPUT "Caja.w",
                            INPUT THIS-PROCEDURE:FILE-NAME,
                            OUTPUT hVentana)
        
    THEN DO:
        RUN Caja.w PERSISTENT SET hPrograma.
        
        hPrograma:PRIVATE-DATA = THIS-PROCEDURE:FILE-NAME.
    END.
    ELSE DO:
        hVentana = hVentana:CURRENT-WINDOW.
        hVentana:WINDOW-STATE = 3.
        hVentana:MOVE-TO-TOP().
        APPLY "ENTRY" TO hVentana.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-73
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-73 C-Win
ON CHOOSE OF BUTTON-73 IN FRAME DEFAULT-FRAME /* Cortes */
DO:
    DEFINE VARIABLE hVentana AS HANDLE     NO-UNDO.
    
    IF NOT DYNAMIC-FUNCTION('compruebaVentana',
                            INPUT "Cortes.w",
                            INPUT THIS-PROCEDURE:FILE-NAME,
                            OUTPUT hVentana)
        
    THEN DO:
        RUN Cortes.w PERSISTENT SET hPrograma.
        
        hPrograma:PRIVATE-DATA = THIS-PROCEDURE:FILE-NAME.
    END.
    ELSE DO:
        hVentana = hVentana:CURRENT-WINDOW.
        hVentana:WINDOW-STATE = 3.
        hVentana:MOVE-TO-TOP().
        APPLY "ENTRY" TO hVentana.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-74
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-74 C-Win
ON CHOOSE OF BUTTON-74 IN FRAME DEFAULT-FRAME /* Vta x Art */
DO:
    DEFINE VARIABLE hVentana AS HANDLE     NO-UNDO.
    
    IF NOT DYNAMIC-FUNCTION('compruebaVentana',
                            INPUT "RepArt.w",
                            INPUT THIS-PROCEDURE:FILE-NAME,
                            OUTPUT hVentana)
        
    THEN DO:
        RUN RepArt.w PERSISTENT SET hPrograma.
        
        hPrograma:PRIVATE-DATA = THIS-PROCEDURE:FILE-NAME.
    END.
    ELSE DO:
        hVentana = hVentana:CURRENT-WINDOW.
        hVentana:WINDOW-STATE = 3.
        hVentana:MOVE-TO-TOP().
        APPLY "ENTRY" TO hVentana.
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
  ENABLE BUTTON-34 BUTTON-73 BUTTON-74 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Permisos C-Win 
PROCEDURE Permisos :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
FIND FIRST Usuarios WHERE Usuarios.IdUsuario = iUsuario NO-LOCK NO-ERROR.
IF AVAILABLE Usuarios THEN DO:
    CASE Usuarios.Nivel:
        WHEN 0 THEN DO:
            DISABLE BUTTON-73 WITH FRAME {&FRAME-NAME}.
        END.
        WHEN 1 THEN DO:
            ENABLE BUTTON-73 WITH FRAME {&FRAME-NAME}.
        END.
    END CASE.

END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

/* ************************  Function Implementations ***************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION compruebaVentana C-Win 
FUNCTION compruebaVentana RETURNS LOGICAL
(INPUT cProg AS CHARACTER,
   INPUT cSource AS CHARACTER,
   OUTPUT phand AS HANDLE ) :
/*------------------------------------------------------------------------------
  Purpose: comprueba que la ventana que se pasa por parametro no se esté ejecutando
    Notes:  
------------------------------------------------------------------------------*/
DEFINE VARIABLE nhand AS HANDLE NO-UNDO.


phand = SESSION:FIRST-PROCEDURE.
DO WHILE VALID-HANDLE(phand):
    nhand = phand:NEXT-SIBLING.
    IF phand:FILE-NAME = cProg THEN 
        IF phand:PRIVATE-DATA = cSource THEN 
            RETURN TRUE.
    phand = nhand.
END.
RETURN FALSE.
END FUNCTION.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

