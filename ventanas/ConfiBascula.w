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
DEFINE VARIABLE cComName AS CHARACTER  NO-UNDO.
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */

DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Configura

/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME Configura.CPUNom ~
Configura.Nombre 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME Configura.CPUNom ~
Configura.Nombre 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME Configura
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME Configura
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH Configura SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH Configura SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME Configura
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME Configura


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS Configura.CPUNom Configura.Nombre 
&Scoped-define ENABLED-TABLES Configura
&Scoped-define FIRST-ENABLED-TABLE Configura
&Scoped-Define ENABLED-OBJECTS COMBO-BOX-1 BtnGuardar BtnSalir 
&Scoped-Define DISPLAYED-FIELDS Configura.CPUNom Configura.Nombre 
&Scoped-define DISPLAYED-TABLES Configura
&Scoped-define FIRST-DISPLAYED-TABLE Configura
&Scoped-Define DISPLAYED-OBJECTS COMBO-BOX-1 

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
     SIZE 12 BY 1.91.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 12 BY 1.91.

DEFINE VARIABLE COMBO-BOX-1 AS INTEGER FORMAT "->,>>>,>>9":U INITIAL 0 
     LABEL "Puerto" 
     VIEW-AS COMBO-BOX INNER-LINES 5
     LIST-ITEM-PAIRS "COM1",         1,
                     "COM2",         2,
                     "COM3",         3,
                     "COM4",         4,
                     "COM5",         5,
                     "COM6",         6,
                     "COM7",         7,
                     "COM8",         8
     DROP-DOWN-LIST
     SIZE 33 BY 1 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY DEFAULT-FRAME FOR 
      Configura SCROLLING.
&ANALYZE-RESUME

/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Configura.CPUNom AT ROW 1.95 COL 9.2
          VIEW-AS FILL-IN 
          SIZE 33 BY 1
     Configura.Nombre AT ROW 3.38 COL 15 COLON-ALIGNED
          LABEL "Nombre"
          VIEW-AS FILL-IN 
          SIZE 33 BY 1
     COMBO-BOX-1 AT ROW 5.05 COL 16 COLON-ALIGNED
     BtnGuardar AT ROW 7.67 COL 10
     BtnSalir AT ROW 7.67 COL 44
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 62.2 BY 10.1.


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
         TITLE              = "Configuración bascula"
         HEIGHT             = 10.1
         WIDTH              = 62.2
         MAX-HEIGHT         = 16
         MAX-WIDTH          = 100.6
         VIRTUAL-HEIGHT     = 16
         VIRTUAL-WIDTH      = 100.6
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
/* SETTINGS FOR FILL-IN Configura.CPUNom IN FRAME DEFAULT-FRAME
   ALIGN-L                                                              */
ASSIGN 
       Configura.CPUNom:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN Configura.Nombre IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
ASSIGN 
       Configura.Nombre:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.Configura"
     _Query            is OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Configuración bascula */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Configuración bascula */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    MESSAGE "¿Guardar los cambios?"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp THEN DO:
        FIND FIRST Configura WHERE Configura.Nombre = "Puerto Bascula" AND Configura.CPUNom = cComName SHARE-LOCK NO-ERROR.
        IF AVAILABLE Configura THEN DO:
            UPDATE Configura.ParamInt = integer(COMBO-BOX-1:SCREEN-VALUE).
        END.
    END.

    APPLY "CLOSE":U TO THIS-PROCEDURE.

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

  cComName = OS-GETENV("COMPUTERNAME").

  FIND FIRST Configura WHERE Configura.Nombre = "Puerto Bascula" AND Configura.CPUNom = cComName SHARE-LOCK NO-ERROR.
  IF NOT AVAILABLE Configura THEN DO:
      RUN ObtenSiguiente.p (INPUT "Configura", OUTPUT sigue).
      CREATE Configura.
      ASSIGN Configura.IdConfig = sigue + 1
          Configura.CPUNom = cComName
          Configura.Nombre = "Puerto Bascula"
          Configura.ParamInt = 1.
      RUN IncrementaSiguiente.p (INPUT "Configura").
      COMBO-BOX-1 = Configura.ParamInt.
      DISPLAY Configura.CPUNom 
          Configura.Nombre 
          COMBO-BOX-1 WITH FRAME DEFAULT-FRAME.
  END.
  ELSE DO:
      COMBO-BOX-1 = Configura.ParamInt.
      DISPLAY Configura.CPUNom 
          Configura.Nombre 
          COMBO-BOX-1 WITH FRAME DEFAULT-FRAME.
  END.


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

  {&OPEN-QUERY-DEFAULT-FRAME}
  GET FIRST DEFAULT-FRAME.
  DISPLAY COMBO-BOX-1 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  IF AVAILABLE Configura THEN 
    DISPLAY Configura.CPUNom Configura.Nombre 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE Configura.CPUNom Configura.Nombre COMBO-BOX-1 BtnGuardar BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

