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
DEFINE SHARED VARIABLE RespPag AS LOGICAL    NO-UNDO.
DEFINE SHARED VARIABLE RespEfe AS DECIMAL    NO-UNDO.
/* Parameters Definitions ---                                           */
/*DEFINE INPUT  PARAMETER dTota AS DECIMAL    NO-UNDO.*/
DEFINE SHARED VARIABLE dEnvTot AS DECIMAL    NO-UNDO.
/* Local Variable Definitions ---                                       */
DEFINE VARIABLE cAgreg AS CHARACTER  NO-UNDO.
DEFINE VARIABLE wh AS WIDGET-HANDLE     NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Dialog-Box
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME Dialog-Frame

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BUTTON-50 BUTTON-51 BUTTON-52 BUTTON-47 ~
BUTTON-48 BUTTON-49 BUTTON-44 BUTTON-45 BUTTON-46 BUTTON-53 BUTTON-54 ~
BUTTON-71 FTotal FEfectivo FCambio Btn_OK Btn_Cancel 
&Scoped-Define DISPLAYED-OBJECTS FTotal FEfectivo FCambio 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define a dialog box                                                  */

/* Definitions of the field level widgets                               */
DEFINE BUTTON Btn_Cancel AUTO-END-KEY 
     LABEL "Cancel" 
     SIZE 13 BY 2.14
     BGCOLOR 8 .

DEFINE BUTTON Btn_OK AUTO-GO 
     LABEL "OK" 
     SIZE 13 BY 2.14
     BGCOLOR 8 .

DEFINE BUTTON BUTTON-44 
     LABEL "1" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-45 
     LABEL "2" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-46 
     LABEL "3" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-47 
     LABEL "4" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-48 
     LABEL "5" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-49 
     LABEL "6" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-50 
     LABEL "7" 
     SIZE 13 BY 2.62
     BGCOLOR 14 FONT 9.

DEFINE BUTTON BUTTON-51 
     LABEL "8" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-52 
     LABEL "9" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-53 
     LABEL "0" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-54 
     LABEL "." 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BUTTON-71 
     LABEL "CE" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE VARIABLE FCambio AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FEfectivo AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FTotal AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.43
     FONT 9 NO-UNDO.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME Dialog-Frame
     BUTTON-50 AT ROW 1.24 COL 69
     BUTTON-51 AT ROW 1.24 COL 83
     BUTTON-52 AT ROW 1.24 COL 97
     BUTTON-47 AT ROW 4.1 COL 69
     BUTTON-48 AT ROW 4.1 COL 83
     BUTTON-49 AT ROW 4.1 COL 97
     BUTTON-44 AT ROW 6.95 COL 69
     BUTTON-45 AT ROW 6.95 COL 83
     BUTTON-46 AT ROW 6.95 COL 97
     BUTTON-53 AT ROW 9.81 COL 69
     BUTTON-54 AT ROW 9.81 COL 83
     BUTTON-71 AT ROW 9.81 COL 97
     FTotal AT ROW 13.43 COL 77.8 COLON-ALIGNED NO-LABEL
     FEfectivo AT ROW 15.29 COL 77.8 COLON-ALIGNED NO-LABEL
     FCambio AT ROW 16.95 COL 77.8 COLON-ALIGNED NO-LABEL
     Btn_OK AT ROW 19.33 COL 64
     Btn_Cancel AT ROW 19.33 COL 92.8
     "Total:" VIEW-AS TEXT
          SIZE 11 BY .95 AT ROW 13.67 COL 67.2
          FONT 9
     "Efectivo:" VIEW-AS TEXT
          SIZE 17 BY .95 AT ROW 15.48 COL 61
          FONT 9
     "Cambio:" VIEW-AS TEXT
          SIZE 16 BY .95 AT ROW 17.19 COL 61.8
          FONT 9
     SPACE(38.19) SKIP(3.90)
    WITH VIEW-AS DIALOG-BOX KEEP-TAB-ORDER 
         SIDE-LABELS NO-UNDERLINE THREE-D  SCROLLABLE 
         TITLE "Inserta Pago"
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

ASSIGN 
       FTotal:READ-ONLY IN FRAME Dialog-Frame        = TRUE.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME Dialog-Frame
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Dialog-Frame Dialog-Frame
ON WINDOW-CLOSE OF FRAME Dialog-Frame /* Inserta Pago */
DO:
  APPLY "END-ERROR":U TO SELF.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn_Cancel
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn_Cancel Dialog-Frame
ON CHOOSE OF Btn_Cancel IN FRAME Dialog-Frame /* Cancel */
DO:
    RespEfe = ?.
    RespPag = FALSE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn_OK
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn_OK Dialog-Frame
ON CHOOSE OF Btn_OK IN FRAME Dialog-Frame /* OK */
DO:
    RespEfe = DECIMAL(FEfectivo:SCREEN-VALUE).
    RespPag = TRUE.
    
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-44
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-44 Dialog-Frame
ON CHOOSE OF BUTTON-44 IN FRAME Dialog-Frame /* 1 */
DO:
    RUN EscribeNum ("1", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-45
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-45 Dialog-Frame
ON CHOOSE OF BUTTON-45 IN FRAME Dialog-Frame /* 2 */
DO:
    RUN EscribeNum ("2", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-46
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-46 Dialog-Frame
ON CHOOSE OF BUTTON-46 IN FRAME Dialog-Frame /* 3 */
DO:
    RUN EscribeNum ("3", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-47
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-47 Dialog-Frame
ON CHOOSE OF BUTTON-47 IN FRAME Dialog-Frame /* 4 */
DO:
    RUN EscribeNum ("4", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-48
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-48 Dialog-Frame
ON CHOOSE OF BUTTON-48 IN FRAME Dialog-Frame /* 5 */
DO:
    RUN EscribeNum ("5", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-49
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-49 Dialog-Frame
ON CHOOSE OF BUTTON-49 IN FRAME Dialog-Frame /* 6 */
DO:
    RUN EscribeNum ("6", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-50
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-50 Dialog-Frame
ON CHOOSE OF BUTTON-50 IN FRAME Dialog-Frame /* 7 */
DO:
    RUN EscribeNum ("7", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-51
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-51 Dialog-Frame
ON CHOOSE OF BUTTON-51 IN FRAME Dialog-Frame /* 8 */
DO:
    RUN EscribeNum ("8", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-52
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-52 Dialog-Frame
ON CHOOSE OF BUTTON-52 IN FRAME Dialog-Frame /* 9 */
DO:
    RUN EscribeNum ("9", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-53
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-53 Dialog-Frame
ON CHOOSE OF BUTTON-53 IN FRAME Dialog-Frame /* 0 */
DO:
    RUN EscribeNum ("0", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-54
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-54 Dialog-Frame
ON CHOOSE OF BUTTON-54 IN FRAME Dialog-Frame /* . */
DO:
    RUN EscribeNum (".", 0).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-71
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-71 Dialog-Frame
ON CHOOSE OF BUTTON-71 IN FRAME Dialog-Frame /* CE */
DO:
    cAgreg = "0".
    DISPLAY DECIMAL(cAgreg) @ FEfectivo WITH FRAME Dialog-Frame.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FEfectivo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FEfectivo Dialog-Frame
ON VALUE-CHANGED OF FEfectivo IN FRAME Dialog-Frame
DO:
    DEFINE VARIABLE dCambio AS DECIMAL    NO-UNDO.
    
    dCambio = DECIMAL(SELF:SCREEN-VALUE) - DECIMAL(FTotal:SCREEN-VALUE).
    IF dCambio < 0 THEN DO:
        DISPLAY 0 @ FCambio WITH FRAME {&FRAME-NAME}.
        /*DISPLAY -(dCambio) @ FPago WITH FRAME {&FRAME-NAME}.*/
    END.
    ELSE DO:
        /*DISPLAY 0 @ FPago WITH FRAME {&FRAME-NAME}.*/
        DISPLAY dCambio @ FCambio WITH FRAME {&FRAME-NAME}.
    END.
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

  RUN CargaImg.
  
  DISPLAY dEnvTot @ FTotal WITH FRAME {&FRAME-NAME}.
  APPLY "ENTRY" TO FEfectivo IN FRAME {&FRAME-NAME}.

  WAIT-FOR GO OF FRAME {&FRAME-NAME}.
END.
RUN disable_UI.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaImg Dialog-Frame 
PROCEDURE CargaImg :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
/* 500 */
    CREATE IMAGE wh /*IN WIDGET-POOL "Articulos"*/
    ASSIGN FRAME = FRAME Dialog-Frame:HANDLE
        ROW = 1.24
        COLUMN = 3
        WIDTH = 28
        HEIGHT = 3.3
        STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
        NAME = "500"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON MOUSE-SELECT-CLICK PERSISTEN RUN EscribeBill IN THIS-PROCEDURE.
        END.
    wh:LOAD-IMAGE("billetes/500.jpg").
/* 200 */
    CREATE IMAGE wh /*IN WIDGET-POOL "Articulos"*/
    ASSIGN FRAME = FRAME Dialog-Frame:HANDLE
        ROW = 1.24
        COLUMN = 33
        WIDTH = 28
        HEIGHT = 3.3
        STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
        NAME = "200"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON MOUSE-SELECT-CLICK PERSISTEN RUN EscribeBill IN THIS-PROCEDURE.
        END.
    wh:LOAD-IMAGE("billetes/200.jpg").
/* 100 */
    CREATE IMAGE wh /*IN WIDGET-POOL "Articulos"*/
    ASSIGN FRAME = FRAME Dialog-Frame:HANDLE
        ROW = 4.81
        COLUMN = 3
        WIDTH = 28
        HEIGHT = 3.3
        STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
        NAME = "100"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON MOUSE-SELECT-CLICK PERSISTEN RUN EscribeBill IN THIS-PROCEDURE.
        END.
    wh:LOAD-IMAGE("billetes/100.jpg").
/* 50 */
    CREATE IMAGE wh /*IN WIDGET-POOL "Articulos"*/
    ASSIGN FRAME = FRAME Dialog-Frame:HANDLE
        ROW = 4.81
        COLUMN = 33
        WIDTH = 28
        HEIGHT = 3.3
        STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
        NAME = "50"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON MOUSE-SELECT-CLICK PERSISTEN RUN EscribeBill IN THIS-PROCEDURE.
        END.
    wh:LOAD-IMAGE("billetes/50.jpg").
/* 20 */
    CREATE IMAGE wh /*IN WIDGET-POOL "Articulos"*/
    ASSIGN FRAME = FRAME Dialog-Frame:HANDLE
        ROW = 8.38
        COLUMN = 3
        WIDTH = 28
        HEIGHT = 3.3
        STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
        NAME = "20"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON MOUSE-SELECT-CLICK PERSISTEN RUN EscribeBill IN THIS-PROCEDURE.
        END.
    wh:LOAD-IMAGE("billetes/20.jpg").
/* 10 */
    CREATE IMAGE wh /*IN WIDGET-POOL "Articulos"*/
    ASSIGN FRAME = FRAME Dialog-Frame:HANDLE
        ROW = 12.19
        COLUMN = 4
        WIDTH = 17
        HEIGHT = 3.3
        STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
        NAME = "10"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON MOUSE-SELECT-CLICK PERSISTEN RUN EscribeBill IN THIS-PROCEDURE.
        END.
    wh:LOAD-IMAGE("billetes/mon_10.jpg").
/* 5 */
    CREATE IMAGE wh /*IN WIDGET-POOL "Articulos"*/
    ASSIGN FRAME = FRAME Dialog-Frame:HANDLE
        ROW = 12.19
        COLUMN = 33
        WIDTH = 17
        HEIGHT = 3.3
        STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
        NAME = "5"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON MOUSE-SELECT-CLICK PERSISTEN RUN EscribeBill IN THIS-PROCEDURE.
        END.
    wh:LOAD-IMAGE("billetes/mon_5.jpg").
/* 2 */
    CREATE IMAGE wh /*IN WIDGET-POOL "Articulos"*/
    ASSIGN FRAME = FRAME Dialog-Frame:HANDLE
        ROW = 16.71
        COLUMN = 4
        WIDTH = 17
        HEIGHT = 3.3
        STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
        NAME = "2"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON MOUSE-SELECT-CLICK PERSISTEN RUN EscribeBill IN THIS-PROCEDURE.
        END.
    wh:LOAD-IMAGE("billetes/mon_2.jpg").
/* 1 */
    CREATE IMAGE wh /*IN WIDGET-POOL "Articulos"*/
    ASSIGN FRAME = FRAME Dialog-Frame:HANDLE
        ROW = 16.71
        COLUMN = 33
        WIDTH = 17
        HEIGHT = 3.3
        STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
        NAME = "1"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON MOUSE-SELECT-CLICK PERSISTEN RUN EscribeBill IN THIS-PROCEDURE.
        END.
    wh:LOAD-IMAGE("billetes/mon_1.jpg").
    

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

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
  DISPLAY FTotal FEfectivo FCambio 
      WITH FRAME Dialog-Frame.
  ENABLE BUTTON-50 BUTTON-51 BUTTON-52 BUTTON-47 BUTTON-48 BUTTON-49 BUTTON-44 
         BUTTON-45 BUTTON-46 BUTTON-53 BUTTON-54 BUTTON-71 FTotal FEfectivo 
         FCambio Btn_OK Btn_Cancel 
      WITH FRAME Dialog-Frame.
  VIEW FRAME Dialog-Frame.
  {&OPEN-BROWSERS-IN-QUERY-Dialog-Frame}
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE EscribeBill Dialog-Frame 
PROCEDURE EscribeBill :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    RUN EscribeNum (SELF:NAME, 1).  
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE EscribeNum Dialog-Frame 
PROCEDURE EscribeNum :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE INPUT  PARAMETER IpNum AS CHARACTER  NO-UNDO.
    DEFINE INPUT  PARAMETER ipOrg AS INTEGER    NO-UNDO.

    IF ipOrg = 0 THEN DO:
        cAgreg = cAgreg + ipNum.
    END.
    ELSE DO:
        cAgreg = STRING(DECIMAL(cAgreg) + DECIMAL(ipNum)).
    END.
    DISPLAY DECIMAL(cAgreg) @ FEfectivo WITH FRAME Dialog-Frame.
    APPLY "VALUE-CHANGED" TO FEfectivo IN FRAME Dialog-Frame.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

