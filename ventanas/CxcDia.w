&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpCxc NO-UNDO LIKE Cxc
       FIELD Nomcli AS CHARACTER FORMAT "X(30)"
       FIELD Tic AS INTEGER.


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
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
DEFINE VARIABLE cModif AS CHARACTER  NO-UNDO.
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
&Scoped-define BROWSE-NAME BROWSE-2

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES TmpCxc

/* Definitions for BROWSE BROWSE-2                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-2 TmpCxc.NomCli TmpCxc.Referencia ~
TmpCxc.Saldo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-2 
&Scoped-define QUERY-STRING-BROWSE-2 FOR EACH TmpCxc NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-2 OPEN QUERY BROWSE-2 FOR EACH TmpCxc NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-2 TmpCxc
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-2 TmpCxc


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-2}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BROWSE-2 FSaldo FPago BtnAplicar BUTTON-74 ~
BUTTON-75 BUTTON-76 BUTTON-77 BUTTON-78 BUTTON-79 BUTTON-80 BUTTON-84 ~
BUTTON-81 BUTTON-82 BUTTON-83 BtnEntrer-2 BUTTON-85 BUTTON-86 BtnSalir ~
Ftota 
&Scoped-Define DISPLAYED-OBJECTS FSaldo FPago Ftota 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnAplicar 
     LABEL "Aplicar" 
     SIZE 14 BY 2.14
     FONT 6.

DEFINE BUTTON BtnEntrer-2 
     LABEL "Enter" 
     SIZE 10 BY 4.52
     FONT 6.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 15 BY 1.91
     FONT 6.

DEFINE BUTTON BUTTON-74 
     LABEL "7" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-75 
     LABEL "8" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-76 
     LABEL "9" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-77 
     LABEL "CE" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-78 
     LABEL "4" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-79 
     LABEL "5" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-80 
     LABEL "6" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-81 
     LABEL "1" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-82 
     LABEL "2" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-83 
     LABEL "3" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-84 
     LABEL "<<" 
     SIZE 10 BY 2.14
     FONT 9.

DEFINE BUTTON BUTTON-85 
     LABEL "0" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-86 
     LABEL "." 
     SIZE 10 BY 2.14
     FONT 9.

DEFINE VARIABLE FPago AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FSaldo AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE Ftota AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 28 BY 1.43
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-2 FOR 
      TmpCxc SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-2 C-Win _STRUCTURED
  QUERY BROWSE-2 NO-LOCK DISPLAY
      TmpCxc.NomCli COLUMN-LABEL "Cliente" FORMAT "X(30)":U WIDTH 64.2
      TmpCxc.Referencia FORMAT "X(50)":U WIDTH 21.2
      TmpCxc.Saldo FORMAT "->,>>>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 119 BY 22.86
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BROWSE-2 AT ROW 1.95 COL 6
     FSaldo AT ROW 3.62 COL 132 COLON-ALIGNED NO-LABEL
     FPago AT ROW 6.48 COL 132 COLON-ALIGNED NO-LABEL
     BtnAplicar AT ROW 8.14 COL 155
     BUTTON-74 AT ROW 11.95 COL 128
     BUTTON-75 AT ROW 11.95 COL 139
     BUTTON-76 AT ROW 11.95 COL 150
     BUTTON-77 AT ROW 11.95 COL 161
     BUTTON-78 AT ROW 14.33 COL 128
     BUTTON-79 AT ROW 14.33 COL 139
     BUTTON-80 AT ROW 14.33 COL 150
     BUTTON-84 AT ROW 14.33 COL 161
     BUTTON-81 AT ROW 16.71 COL 128
     BUTTON-82 AT ROW 16.71 COL 139
     BUTTON-83 AT ROW 16.71 COL 150
     BtnEntrer-2 AT ROW 16.71 COL 161
     BUTTON-85 AT ROW 19.1 COL 128
     BUTTON-86 AT ROW 19.1 COL 150
     BtnSalir AT ROW 22.91 COL 142
     Ftota AT ROW 25.29 COL 92 COLON-ALIGNED NO-LABEL
     "Saldo" VIEW-AS TEXT
          SIZE 7 BY .62 AT ROW 2.91 COL 134
          FONT 6
     "Total:" VIEW-AS TEXT
          SIZE 12 BY 1.19 AT ROW 25.43 COL 81
          FONT 9
     "Pago" VIEW-AS TEXT
          SIZE 7 BY .62 AT ROW 5.76 COL 134
          FONT 6
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 173.8 BY 26.86.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpCxc T "?" NO-UNDO base Cxc
      ADDITIONAL-FIELDS:
          FIELD Nomcli AS CHARACTER FORMAT "X(30)"
          FIELD Tic AS INTEGER
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Ticket de credito x día"
         HEIGHT             = 26.86
         WIDTH              = 173.8
         MAX-HEIGHT         = 27.19
         MAX-WIDTH          = 199
         VIRTUAL-HEIGHT     = 27.19
         VIRTUAL-WIDTH      = 199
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
/* BROWSE-TAB BROWSE-2 1 DEFAULT-FRAME */
ASSIGN 
       FSaldo:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-2
/* Query rebuild information for BROWSE BROWSE-2
     _TblList          = "Temp-Tables.TmpCxc"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > "_<CALC>"
"TmpCxc.NomCli" "Cliente" "X(30)" ? ? ? ? ? ? ? no ? no no "64.2" yes no no "U" "" ""
     _FldNameList[2]   > Temp-Tables.TmpCxc.Referencia
"TmpCxc.Referencia" ? ? "character" ? ? ? ? ? ? no ? no no "21.2" yes no no "U" "" ""
     _FldNameList[3]   = Temp-Tables.TmpCxc.Saldo
     _Query            is OPENED
*/  /* BROWSE BROWSE-2 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Ticket de credito x día */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Ticket de credito x día */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-2
&Scoped-define SELF-NAME BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-2 C-Win
ON MOUSE-SELECT-CLICK OF BROWSE-2 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT TmpCxc NO-ERROR.
    IF AVAILABLE TmpCxc THEN DO:
        DISPLAY TmpCxc.Saldo @ FSaldo 
            TmpCxc.Saldo @ FPago WITH FRAME {&FRAME-NAME}.
        APPLY "ENTRY" TO FPago IN FRAME DEFAULT-FRAME.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-2 C-Win
ON VALUE-CHANGED OF BROWSE-2 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT TmpCxc NO-ERROR.
    IF AVAILABLE TmpCxc THEN DO:
        DISPLAY TmpCxc.Saldo @ FSaldo 
            TmpCxc.Saldo @ FPago WITH FRAME {&FRAME-NAME}.
        APPLY "ENTRY" TO FPago IN FRAME DEFAULT-FRAME.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnAplicar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAplicar C-Win
ON CHOOSE OF BtnAplicar IN FRAME DEFAULT-FRAME /* Aplicar */
DO:
    FIND CURRENT TmpCxc SHARE-LOCK NO-ERROR.
    IF AVAILABLE TmpCxc THEN DO:
        /*RUN RegDetCxc.p (cxc, fecha, concepto, referencia, importe, TipoMov (1 = cargo, 2= abono)).*/
        RUN RegDetCxc.p (TmpCxc.IdCxc, TODAY, "Pago", "", DECIMAL(FPago:SCREEN-VALUE), 2).

        /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
        RUN InsCaja.p (INPUT DECIMAL(FPago:SCREEN-VALUE), TmpCxc.Referencia, TODAY, STRING(TIME,"HH:MM"), giCajon, 1).  
        
        RUN CargaCxc.
        APPLY "VALUE-CHANGED" TO BROWSE-2 IN FRAME {&FRAME-NAME}.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnEntrer-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnEntrer-2 C-Win
ON CHOOSE OF BtnEntrer-2 IN FRAME DEFAULT-FRAME /* Enter */
DO:
    APPLY "CHOOSE" TO BtnAplicar IN FRAME {&FRAME-NAME}.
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


&Scoped-define SELF-NAME BUTTON-74
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-74 C-Win
ON CHOOSE OF BUTTON-74 IN FRAME DEFAULT-FRAME /* 7 */
DO:
    RUN EscribeMod ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-75
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-75 C-Win
ON CHOOSE OF BUTTON-75 IN FRAME DEFAULT-FRAME /* 8 */
DO:
    RUN EscribeMod ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-76
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-76 C-Win
ON CHOOSE OF BUTTON-76 IN FRAME DEFAULT-FRAME /* 9 */
DO:
    RUN EscribeMod ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-77
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-77 C-Win
ON CHOOSE OF BUTTON-77 IN FRAME DEFAULT-FRAME /* CE */
DO:
    cModif = "".
    DISPLAY DECIMAL(cModif) @ FPago WITH FRAME {&FRAME-NAME}. 
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-78
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-78 C-Win
ON CHOOSE OF BUTTON-78 IN FRAME DEFAULT-FRAME /* 4 */
DO:
    RUN EscribeMod ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-79
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-79 C-Win
ON CHOOSE OF BUTTON-79 IN FRAME DEFAULT-FRAME /* 5 */
DO:
    RUN EscribeMod ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-80
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-80 C-Win
ON CHOOSE OF BUTTON-80 IN FRAME DEFAULT-FRAME /* 6 */
DO:
    RUN EscribeMod ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-81
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-81 C-Win
ON CHOOSE OF BUTTON-81 IN FRAME DEFAULT-FRAME /* 1 */
DO:
    RUN EscribeMod ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-82
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-82 C-Win
ON CHOOSE OF BUTTON-82 IN FRAME DEFAULT-FRAME /* 2 */
DO:
    RUN EscribeMod ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-83
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-83 C-Win
ON CHOOSE OF BUTTON-83 IN FRAME DEFAULT-FRAME /* 3 */
DO:
    RUN EscribeMod ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-84
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-84 C-Win
ON CHOOSE OF BUTTON-84 IN FRAME DEFAULT-FRAME /* << */
DO:
    cModif = SUBSTRING(cModif, 1 ,LENGTH(cModif) - 1,"CHARACTER").
    DISPLAY DECIMAL(cModif) @ FPago WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-85
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-85 C-Win
ON CHOOSE OF BUTTON-85 IN FRAME DEFAULT-FRAME /* 0 */
DO:
    RUN EscribeMod ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-86
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-86 C-Win
ON CHOOSE OF BUTTON-86 IN FRAME DEFAULT-FRAME /* . */
DO:
    RUN EscribeMod (".").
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

  /*CENTRANDO LA VENTANA*/
   ASSIGN {&WINDOW-NAME}:X = (SESSION:WIDTH-PIXELS - {&WINDOW-NAME}:WIDTH-PIXELS) / 2    
          {&WINDOW-NAME}:Y = ((SESSION:HEIGHT-PIXELS - {&WINDOW-NAME}:HEIGHT-PIXELS) - 50)  / 2. 
    
  RUN CargaCxc.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE calc C-Win 
PROCEDURE calc :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE VARIABLE dSuma AS DECIMAL    NO-UNDO.

dSuma = 0.
FOR EACH TmpCxc NO-LOCK:
    dSuma = dSuma + TmpCxc.Saldo.
END.

DISPLAY dSuma @ Ftota WITH FRAME {&FRAME-NAME}.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCxc C-Win 
PROCEDURE CargaCxc :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
EMPTY TEMP-TABLE TmpCxc.
FOR EACH Cxc WHERE Cxc.Stat = 1 AND Cxc.Fecha = TODAY:
    FIND FIRST Cliente WHERE Cliente.IdCliente = Cxc.IdCliente NO-LOCK.
    FIND FIRST Ticket WHERE Ticket.IdTicket = INTEGER(Cxc.Referencia) AND Ticket.IdCajon = giCajon NO-LOCK NO-ERROR.
    IF AVAILABLE Ticket THEN DO:
        CREATE TmpCxc.
        ASSIGN TmpCxc.Fecha = Cxc.Fecha
            TmpCxc.FEchaVen = Cxc.FEchaVen 
            TmpCxc.IdCliente = Cxc.IdCliente
            TmpCxc.IdCxc = Cxc.IdCxc
            TmpCxc.Saldo = Cxc.Saldo
            TmpCxc.Stat =  Cxc.Stat.
        UPDATE TmpCxc.Referencia = STRING(Ticket.folioTicket).
        IF Cliente.Nombre = "" THEN 
            UPDATE TmpCxc.NomCli = Cliente.Apodo.
        ELSE DO:
            IF Cliente.Apodo = "" THEN 
                UPDATE TmpCxc.NomCli = Cliente.Nombre.
            ELSE 
                UPDATE TmpCxc.NomCli = Cliente.Nombre + " '" + Cliente.Apodo + "'".
        END.
    END.
END.

RUN calc.
{&OPEN-QUERY-{&BROWSE-NAME}}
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
  DISPLAY FSaldo FPago Ftota 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE BROWSE-2 FSaldo FPago BtnAplicar BUTTON-74 BUTTON-75 BUTTON-76 
         BUTTON-77 BUTTON-78 BUTTON-79 BUTTON-80 BUTTON-84 BUTTON-81 BUTTON-82 
         BUTTON-83 BtnEntrer-2 BUTTON-85 BUTTON-86 BtnSalir Ftota 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE EscribeMod C-Win 
PROCEDURE EscribeMod :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipModif AS CHARACTER  NO-UNDO.

  cModif = cModif + ipModif.
  DISPLAY DECIMAL(cModif) @ FPago WITH FRAME DEFAULT-FRAME.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

