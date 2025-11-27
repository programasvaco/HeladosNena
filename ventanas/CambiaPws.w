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
DEFINE NEW SHARED VARIABLE cPass AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cAnte AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cadena1 AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cadena2 AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cadenaN1 AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cadenaN2 AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cadenaC1 AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cadenaC2 AS CHARACTER  NO-UNDO.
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
&Scoped-define INTERNAL-TABLES Usuarios

/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME Usuarios.Nombre ~
Usuarios.IdUsuario Usuarios.Passwd 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME Usuarios.Nombre ~
Usuarios.IdUsuario Usuarios.Passwd 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME Usuarios
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME Usuarios
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH Usuarios SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH Usuarios SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME Usuarios
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME Usuarios


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS Usuarios.Nombre Usuarios.IdUsuario ~
Usuarios.Passwd 
&Scoped-define ENABLED-TABLES Usuarios
&Scoped-define FIRST-ENABLED-TABLE Usuarios
&Scoped-Define ENABLED-OBJECTS BtnNum1 BtnNum-2 FNueva FConfirm BtnNum-3 ~
BtnAceptar BtnSalir 
&Scoped-Define DISPLAYED-FIELDS Usuarios.Nombre Usuarios.IdUsuario ~
Usuarios.Passwd 
&Scoped-define DISPLAYED-TABLES Usuarios
&Scoped-define FIRST-DISPLAYED-TABLE Usuarios
&Scoped-Define DISPLAYED-OBJECTS FNueva FConfirm 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnAceptar 
     LABEL "Aceptar" 
     SIZE 15 BY 2.14.

DEFINE BUTTON BtnNum-2 
     LABEL "123" 
     SIZE 8 BY 1.14.

DEFINE BUTTON BtnNum-3 
     LABEL "123" 
     SIZE 8 BY 1.14.

DEFINE BUTTON BtnNum1 
     LABEL "123" 
     SIZE 8 BY 1.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 15 BY 1.91.

DEFINE VARIABLE FConfirm AS CHARACTER FORMAT "X(20)":U 
     LABEL "Confirmar nueva" 
     VIEW-AS FILL-IN 
     SIZE 22 BY 1 NO-UNDO.

DEFINE VARIABLE FNueva AS CHARACTER FORMAT "X(20)":U 
     LABEL "Nueva contraseña" 
     VIEW-AS FILL-IN 
     SIZE 22 BY 1 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY DEFAULT-FRAME FOR 
      Usuarios SCROLLING.
&ANALYZE-RESUME

/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Usuarios.Nombre AT ROW 1.95 COL 28 COLON-ALIGNED NO-LABEL
          VIEW-AS FILL-IN 
          SIZE 52 BY 1
     Usuarios.IdUsuario AT ROW 2 COL 17 COLON-ALIGNED
          LABEL "Usuario"
          VIEW-AS FILL-IN 
          SIZE 10 BY 1
     BtnNum1 AT ROW 3.52 COL 53
     Usuarios.Passwd AT ROW 3.62 COL 28 COLON-ALIGNED
          LABEL "Contraseña actual"
          VIEW-AS FILL-IN 
          SIZE 22 BY 1
     BtnNum-2 AT ROW 5.19 COL 53
     FNueva AT ROW 5.29 COL 28 COLON-ALIGNED
     FConfirm AT ROW 6.95 COL 28 COLON-ALIGNED
     BtnNum-3 AT ROW 6.95 COL 53
     BtnAceptar AT ROW 9.1 COL 11
     BtnSalir AT ROW 9.1 COL 60
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 89.6 BY 11.1.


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
         TITLE              = "Cambio de contraseña"
         COLUMN             = 51.2
         ROW                = 11
         HEIGHT             = 11.1
         WIDTH              = 89.6
         MAX-HEIGHT         = 16
         MAX-WIDTH          = 96
         VIRTUAL-HEIGHT     = 16
         VIRTUAL-WIDTH      = 96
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
/* SETTINGS FOR FILL-IN Usuarios.IdUsuario IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
ASSIGN 
       Usuarios.IdUsuario:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       Usuarios.Nombre:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN Usuarios.Passwd IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.Usuarios"
     _Query            is NOT OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Cambio de contraseña */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Cambio de contraseña */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnAceptar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAceptar C-Win
ON CHOOSE OF BtnAceptar IN FRAME DEFAULT-FRAME /* Aceptar */
DO:
    IF Cadena2 = "" THEN DO:
        MESSAGE "Escriba la contraseñan anterior"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        APPLY "ENTRY" TO Usuarios.Passwd IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
    IF CadenaN2 = "" THEN DO:
        MESSAGE "Escriba la contraseñan nueva"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        APPLY "ENTRY" TO FNueva IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
    IF CadenaC2 = "" THEN DO:
        MESSAGE "confirme la contraseña nueva"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        APPLY "ENTRY" TO FConfirm IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
    IF cAnte <> ENCODE(cadena2) THEN DO:
        MESSAGE "no coincide la contraseñan anterior"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        cadena1 = "". cadena2 = "".
        APPLY "ENTRY" TO Usuarios.Passwd IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
    IF cadenaN2 <> cadenaC2 THEN DO:
        MESSAGE "No coiciden las contraseñas"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        cadenaN1 = "". cadenaN2 = "".
        cadenaC1 = "". cadenaC2 = "".
        APPLY "ENTRY" TO FNueva IN FRAME {&FRAME-NAME}. 
        RETURN NO-APPLY.
    END.

    FIND FIRST Usuarios WHERE Usuarios.IdUsuario = INTEGER(Usuarios.IdUsuario:SCREEN-VALUE IN FRAME {&FRAME-NAME}) SHARE-LOCK NO-ERROR.
    IF AVAILABLE Usuarios THEN DO:
        UPDATE Usuarios.Passwd = ENCODE(cadenaN2).
        RUN RegAudit.p (INPUT "Cambio de Contraseña", iUsuario, 0, Usuarios.IdUsuario).
        MESSAGE "Contraseña actualizada"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        APPLY "CLOSE":U TO THIS-PROCEDURE.
    END.
    
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNum-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNum-2 C-Win
ON CHOOSE OF BtnNum-2 IN FRAME DEFAULT-FRAME /* 123 */
DO:
    cPass = ?.

    RUN DialPas.w.

    IF cPass <> ? THEN DO:
        cadenaN1 = "****".
        cadenaN2 = cPass.
        DISPLAY cadenaN1 @ FNueva WITH FRAME {&FRAME-NAME}.
        APPLY "END" TO FNueva.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNum-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNum-3 C-Win
ON CHOOSE OF BtnNum-3 IN FRAME DEFAULT-FRAME /* 123 */
DO:
    cPass = ?.

    RUN DialPas.w.

    IF cPass <> ? THEN DO:
        cadenaC1 = "****".
        cadenaC2 = cPass.
        DISPLAY cadenaC1 @ FConfirm WITH FRAME {&FRAME-NAME}.
        APPLY "END" TO FConfirm.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNum1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNum1 C-Win
ON CHOOSE OF BtnNum1 IN FRAME DEFAULT-FRAME /* 123 */
DO:
    cPass = ?.

    RUN DialPas.w.

    IF cPass <> ? THEN DO:
        cadena1 = "****".
        cadena2 = cPass.
        DISPLAY cadena1 @ Usuarios.Passwd WITH FRAME {&FRAME-NAME}.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir C-Win
ON CHOOSE OF BtnSalir IN FRAME DEFAULT-FRAME /* Salir */
DO:
    MESSAGE "No se cambio la contraseña"
        VIEW-AS ALERT-BOX INFO BUTTONS OK.
    APPLY "CLOSE":U TO THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FConfirm
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FConfirm C-Win
ON ANY-PRINTABLE OF FConfirm IN FRAME DEFAULT-FRAME /* Confirmar nueva */
DO:
    IF LENGTH(cadenaC1) < 10 THEN
        cadenaC1 = cadenaC1 + "*".
    IF LENGTH(cadenaC2) < 10 THEN
        cadenaC2 = cadenaC2 + KEYFUNCTION(LASTKEY).
    DISPLAY cadenaC1 @ FConfirm WITH FRAME {&FRAME-NAME}.
    APPLY "END" TO FConfirm.
    RETURN NO-APPLY.  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FConfirm C-Win
ON BACKSPACE OF FConfirm IN FRAME DEFAULT-FRAME /* Confirmar nueva */
DO:
    cadenaC1  = SUBSTRING(cadenaC1,1,LENGTH(cadenaC1) - 1).
    cadenaC2 = SUBSTRING(cadenaC2,1,LENGTH(cadenaC2) - 1).
    DISPLAY cadenaN1 @ FConfirm WITH FRAME {&FRAME-NAME}.  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FConfirm C-Win
ON RETURN OF FConfirm IN FRAME DEFAULT-FRAME /* Confirmar nueva */
DO:
    APPLY "CHOOSE" TO BtnAceptar IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FNueva
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FNueva C-Win
ON ANY-PRINTABLE OF FNueva IN FRAME DEFAULT-FRAME /* Nueva contraseña */
DO:
    IF LENGTH(cadenaN1) < 10 THEN
        cadenaN1 = cadenaN1 + "*".
    IF LENGTH(cadenaN2) < 10 THEN
        cadenaN2 = cadenaN2 + KEYFUNCTION(LASTKEY).
    DISPLAY cadenaN1 @ FNueva WITH FRAME {&FRAME-NAME}.
    APPLY "END" TO FNueva.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FNueva C-Win
ON BACKSPACE OF FNueva IN FRAME DEFAULT-FRAME /* Nueva contraseña */
DO:
    cadenaN1  = SUBSTRING(cadenaN1,1,LENGTH(cadenaN1) - 1).
    cadenaN2 = SUBSTRING(cadenaN2,1,LENGTH(cadenaN2) - 1).
    DISPLAY cadenaN1 @ FNueva WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FNueva C-Win
ON RETURN OF FNueva IN FRAME DEFAULT-FRAME /* Nueva contraseña */
DO:
    APPLY "ENTRY" TO FConfirm IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Usuarios.Passwd
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Passwd C-Win
ON ANY-PRINTABLE OF Usuarios.Passwd IN FRAME DEFAULT-FRAME /* Contraseña actual */
DO:
    IF LENGTH(cadena1) < 10 THEN
        cadena1 = cadena1 + "*".
    IF LENGTH(cadena2) < 10 THEN
        cadena2 = cadena2 + KEYFUNCTION(LASTKEY).
    DISPLAY cadena1 @ Usuarios.Passwd WITH FRAME {&FRAME-NAME}.
    APPLY "END" TO Usuarios.Passwd.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Passwd C-Win
ON BACKSPACE OF Usuarios.Passwd IN FRAME DEFAULT-FRAME /* Contraseña actual */
DO:
    cadena1  = SUBSTRING(cadena1,1,LENGTH(cadena1) - 1).
    cadena2 = SUBSTRING(cadena2,1,LENGTH(cadena2) - 1).
    DISPLAY cadena1 @ Usuarios.Passwd WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Passwd C-Win
ON RETURN OF Usuarios.Passwd IN FRAME DEFAULT-FRAME /* Contraseña actual */
DO:
    APPLY "ENTRY" TO FNueva IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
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

  RUN CargaUsu (iUsuario).

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaUsu C-Win 
PROCEDURE CargaUsu :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER IpUsu AS INTEGER    NO-UNDO.

FIND FIRST Usuarios WHERE Usuarios.IdUsuario = IpUsu NO-LOCK NO-ERROR.
IF AVAILABLE Usuarios THEN DO:
    cAnte = Usuarios.Passwd.
    DISPLAY Usuarios.IdUsuario Usuarios.Nombre WITH FRAME {&FRAME-NAME}.
    APPLY "ENTRY" TO Usuarios.Passwd IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.

END.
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
  DISPLAY FNueva FConfirm 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  IF AVAILABLE Usuarios THEN 
    DISPLAY Usuarios.Nombre Usuarios.IdUsuario Usuarios.Passwd 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE Usuarios.Nombre Usuarios.IdUsuario BtnNum1 Usuarios.Passwd BtnNum-2 
         FNueva FConfirm BtnNum-3 BtnAceptar BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

