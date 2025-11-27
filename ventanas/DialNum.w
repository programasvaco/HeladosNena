&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
&Scoped-define WINDOW-NAME CURRENT-WINDOW
&Scoped-define FRAME-NAME Dialog-Frame
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _DEFINITIONS Dialog-Frame 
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
/*          This .W file was created with the Progress AppBuilder.       */
/*----------------------------------------------------------------------*/

/* ***************************  Definitions  ************************** */
DEFINE VARIABLE cAgreg AS CHARACTER  NO-UNDO.
DEFINE SHARED VARIABLE dCantidad AS DECIMAL    NO-UNDO.
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Dialog-Box
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME Dialog-Frame

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS FCantidad Btn7 Btn8 Btn9 Btn_Cancel Btn4 ~
Btn5 Btn6 Btn1 Btn2 Btn3 Btn_OK Btn0 BtnPunto BtnRetro 
&Scoped-Define DISPLAYED-OBJECTS FCantidad 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define a dialog box                                                  */

/* Definitions of the field level widgets                               */
DEFINE BUTTON Btn0 
     LABEL "0" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn1 
     LABEL "1" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn2 
     LABEL "2" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn3 
     LABEL "3" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn4 
     LABEL "4" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn5 
     LABEL "5" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn6 
     LABEL "6" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn7 
     LABEL "7" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn8 
     LABEL "8" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn9 
     LABEL "9" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON BtnPunto 
     LABEL "." 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON BtnRetro 
     LABEL "<<" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn_Cancel AUTO-END-KEY 
     LABEL "Cancel" 
     SIZE 11 BY 4.52
     BGCOLOR 8 .

DEFINE BUTTON Btn_OK AUTO-GO 
     LABEL "OK" 
     SIZE 11 BY 4.52
     BGCOLOR 8 .

DEFINE VARIABLE FCantidad AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 33 BY 1.43
     FONT 9 NO-UNDO.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME Dialog-Frame
     FCantidad AT ROW 1.71 COL 3 COLON-ALIGNED NO-LABEL
     Btn7 AT ROW 3.62 COL 4
     Btn8 AT ROW 3.62 COL 16
     Btn9 AT ROW 3.62 COL 28
     Btn_Cancel AT ROW 3.62 COL 40
     Btn4 AT ROW 6 COL 4
     Btn5 AT ROW 6 COL 16
     Btn6 AT ROW 6 COL 28
     Btn1 AT ROW 8.38 COL 4
     Btn2 AT ROW 8.38 COL 16
     Btn3 AT ROW 8.38 COL 28
     Btn_OK AT ROW 8.38 COL 40
     Btn0 AT ROW 10.76 COL 4
     BtnPunto AT ROW 10.76 COL 16
     BtnRetro AT ROW 10.76 COL 28
     SPACE(13.79) SKIP(0.38)
    WITH VIEW-AS DIALOG-BOX KEEP-TAB-ORDER 
         SIDE-LABELS NO-UNDERLINE THREE-D  SCROLLABLE 
         TITLE "Ins Cantidad"
         DEFAULT-BUTTON Btn_OK CANCEL-BUTTON Btn_Cancel.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Dialog-Box
   Allow: Basic,Browse,DB-Fields,Query
   Other Settings: COMPILE
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS



/* ***********  Runtime Attributes and AppBuilder Settings  *********** */

&ANALYZE-SUSPEND _RUN-TIME-ATTRIBUTES
/* SETTINGS FOR DIALOG-BOX Dialog-Frame
                                                                        */
ASSIGN 
       FRAME Dialog-Frame:SCROLLABLE       = FALSE
       FRAME Dialog-Frame:HIDDEN           = TRUE.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME Dialog-Frame
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Dialog-Frame Dialog-Frame
ON WINDOW-CLOSE OF FRAME Dialog-Frame /* Ins Cantidad */
DO:
  APPLY "END-ERROR":U TO SELF.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn0
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn0 Dialog-Frame
ON CHOOSE OF Btn0 IN FRAME Dialog-Frame /* 0 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn1 Dialog-Frame
ON CHOOSE OF Btn1 IN FRAME Dialog-Frame /* 1 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn2 Dialog-Frame
ON CHOOSE OF Btn2 IN FRAME Dialog-Frame /* 2 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn3 Dialog-Frame
ON CHOOSE OF Btn3 IN FRAME Dialog-Frame /* 3 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn4 Dialog-Frame
ON CHOOSE OF Btn4 IN FRAME Dialog-Frame /* 4 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn5 Dialog-Frame
ON CHOOSE OF Btn5 IN FRAME Dialog-Frame /* 5 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn6 Dialog-Frame
ON CHOOSE OF Btn6 IN FRAME Dialog-Frame /* 6 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn7
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn7 Dialog-Frame
ON CHOOSE OF Btn7 IN FRAME Dialog-Frame /* 7 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn8
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn8 Dialog-Frame
ON CHOOSE OF Btn8 IN FRAME Dialog-Frame /* 8 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn9
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn9 Dialog-Frame
ON CHOOSE OF Btn9 IN FRAME Dialog-Frame /* 9 */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnPunto
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnPunto Dialog-Frame
ON CHOOSE OF BtnPunto IN FRAME Dialog-Frame /* . */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnRetro
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnRetro Dialog-Frame
ON CHOOSE OF BtnRetro IN FRAME Dialog-Frame /* << */
DO:
    cAgreg = SUBSTRING(cAgreg, 1 ,LENGTH(cAgreg) - 1,"CHARACTER").
    DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME Dialog-Frame.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn_OK
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn_OK Dialog-Frame
ON CHOOSE OF Btn_OK IN FRAME Dialog-Frame /* OK */
DO:
    dCantidad = DECIMA(FCantidad:SCREEN-VALUE).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&UNDEFINE SELF-NAME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _MAIN-BLOCK Dialog-Frame 


/* ***************************  Main Block  *************************** */

/* Parent the dialog-box to the ACTIVE-WINDOW, if there is no parent.   */
IF VALID-HANDLE(ACTIVE-WINDOW) AND FRAME {&FRAME-NAME}:PARENT eq ?
THEN FRAME {&FRAME-NAME}:PARENT = ACTIVE-WINDOW.


/* Now enable the interface and wait for the exit condition.            */
/* (NOTE: handle ERROR and END-KEY so cleanup code will always fire.    */
MAIN-BLOCK:
DO ON ERROR   UNDO MAIN-BLOCK, LEAVE MAIN-BLOCK
   ON END-KEY UNDO MAIN-BLOCK, LEAVE MAIN-BLOCK:
  RUN enable_UI.
  WAIT-FOR GO OF FRAME {&FRAME-NAME}.
END.
RUN disable_UI.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE disable_UI Dialog-Frame  _DEFAULT-DISABLE
PROCEDURE disable_UI :
/*------------------------------------------------------------------------------
  Purpose:     DISABLE the User Interface
  Parameters:  <none>
  Notes:       Here we clean-up the user-interface by deleting
               dynamic widgets we have created and/or hide 
               frames.  This procedure is usually called when
               we are ready to "clean-up" after running.
------------------------------------------------------------------------------*/
  /* Hide all frames. */
  HIDE FRAME Dialog-Frame.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE enable_UI Dialog-Frame  _DEFAULT-ENABLE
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
  DISPLAY FCantidad 
      WITH FRAME Dialog-Frame.
  ENABLE FCantidad Btn7 Btn8 Btn9 Btn_Cancel Btn4 Btn5 Btn6 Btn1 Btn2 Btn3 
         Btn_OK Btn0 BtnPunto BtnRetro 
      WITH FRAME Dialog-Frame.
  VIEW FRAME Dialog-Frame.
  {&OPEN-BROWSERS-IN-QUERY-Dialog-Frame}
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Escribe Dialog-Frame 
PROCEDURE Escribe :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE INPUT  PARAMETER IpNum AS CHARACTER  NO-UNDO.

  cAgreg = cAgreg + IpNum.
  DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME Dialog-Frame.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

