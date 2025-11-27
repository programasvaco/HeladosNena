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

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Empresa

/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME Empresa.IdEmpresa ~
Empresa.Nombre Empresa.RSocial Empresa.Domicilio Empresa.Ciudad Empresa.CP ~
Empresa.Telefono Empresa.RFC 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME Empresa.IdEmpresa ~
Empresa.Nombre Empresa.RSocial Empresa.Domicilio Empresa.Ciudad Empresa.CP ~
Empresa.Telefono Empresa.RFC 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME Empresa
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME Empresa
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH Empresa SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH Empresa SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME Empresa
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME Empresa


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS Empresa.IdEmpresa Empresa.Nombre ~
Empresa.RSocial Empresa.Domicilio Empresa.Ciudad Empresa.CP ~
Empresa.Telefono Empresa.RFC 
&Scoped-define ENABLED-TABLES Empresa
&Scoped-define FIRST-ENABLED-TABLE Empresa
&Scoped-Define ENABLED-OBJECTS BtnGuarda BtnSalir 
&Scoped-Define DISPLAYED-FIELDS Empresa.IdEmpresa Empresa.Nombre ~
Empresa.RSocial Empresa.Domicilio Empresa.Ciudad Empresa.CP ~
Empresa.Telefono Empresa.RFC 
&Scoped-define DISPLAYED-TABLES Empresa
&Scoped-define FIRST-DISPLAYED-TABLE Empresa


/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnGuarda 
     LABEL "Guardar" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 11 BY 2.14.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY DEFAULT-FRAME FOR 
      Empresa SCROLLING.
&ANALYZE-RESUME

/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Empresa.IdEmpresa AT ROW 1.95 COL 16 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 16 BY 1
     Empresa.Nombre AT ROW 3.14 COL 16 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 82 BY 1
     Empresa.RSocial AT ROW 4.33 COL 16 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 82 BY 1
     Empresa.Domicilio AT ROW 5.52 COL 16 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 82 BY 1
     Empresa.Ciudad AT ROW 6.71 COL 16 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 43 BY 1
     Empresa.CP AT ROW 6.71 COL 82 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 16 BY 1
     Empresa.Telefono AT ROW 7.91 COL 16 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 36 BY 1
     Empresa.RFC AT ROW 7.91 COL 62 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 36 BY 1
     BtnGuarda AT ROW 9.57 COL 18
     BtnSalir AT ROW 9.57 COL 89
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 109.6 BY 11.81.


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
         TITLE              = "Datos de la empresa"
         HEIGHT             = 11.81
         WIDTH              = 109.6
         MAX-HEIGHT         = 19.76
         MAX-WIDTH          = 156.4
         VIRTUAL-HEIGHT     = 19.76
         VIRTUAL-WIDTH      = 156.4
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
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.Empresa"
     _Query            is OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Datos de la empresa */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Datos de la empresa */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGuarda
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuarda C-Win
ON CHOOSE OF BtnGuarda IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    IF Empresa.Nombre:SCREEN-VALUE = "" THEN DO:
        MESSAGE "Escriba un nombre  para la emrpesa"
            VIEW-AS ALERT-BOX ERROR BUTTONS OK.
        APPLY "ENTRY" TO Empresa.Nombre IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
    
    FIND FIRST Empresa WHERE Empresa.IdEmpresa = INTEGER(Empresa.IdEmpresa:SCREEN-VALUE) SHARE-LOCK NO-ERROR.
    IF NOT AVAILABLE Empresa THEN DO:
        CREATE Empresa.
        ASSIGN Empresa.IdEmpresa = INTEGER(Empresa.IdEmpresa:SCREEN-VALUE)
            Empresa.Nombre = Empresa.Nombre:SCREEN-VALUE
            Empresa.RSocial = Empresa.RSocial:SCREEN-VALUE
            Empresa.Domicilio = Empresa.Domicilio:SCREEN-VALUE
            Empresa.Ciudad = Empresa.Ciudad:SCREEN-VALUE
            Empresa.CP = INTEGER(Empresa.CP:SCREEN-VALUE)
            Empresa.RFC = Empresa.RFC:SCREEN-VALUE
            Empresa.Telefono = Empresa.Telefono:SCREEN-VALUE
            Empresa.Stat = 1.
    END.
    ELSE DO:
        UPDATE Empresa.Nombre = Empresa.Nombre:SCREEN-VALUE
            Empresa.RSocial = Empresa.RSocial:SCREEN-VALUE
            Empresa.Domicilio = Empresa.Domicilio:SCREEN-VALUE
            Empresa.Ciudad = Empresa.Ciudad:SCREEN-VALUE
            Empresa.CP = INTEGER(Empresa.CP:SCREEN-VALUE)
            Empresa.RFC = Empresa.RFC:SCREEN-VALUE
            Empresa.Telefono = Empresa.Telefono:SCREEN-VALUE
            Empresa.Stat = 1.
    END.
    MESSAGE "GUARDADO"
        VIEW-AS ALERT-BOX INFO BUTTONS OK.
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

  /*FIND LAST Empresa NO-LOCK NO-ERROR.
  IF NOT AVAILABLE Empresa THEN
      DISPLAY 1 @ base.Empresa.IdEmpresa WITH FRAME {&FRAME-NAME}.
  ELSE 
      DISPLAY (base.Empresa.IdEmpresa + 1) @ base.Empresa.IdEmpresa WITH FRAME {&FRAME-NAME}.*/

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
  IF AVAILABLE Empresa THEN 
    DISPLAY Empresa.IdEmpresa Empresa.Nombre Empresa.RSocial Empresa.Domicilio 
          Empresa.Ciudad Empresa.CP Empresa.Telefono Empresa.RFC 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE Empresa.IdEmpresa Empresa.Nombre Empresa.RSocial Empresa.Domicilio 
         Empresa.Ciudad Empresa.CP Empresa.Telefono Empresa.RFC BtnGuarda 
         BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

