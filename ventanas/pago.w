&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpCxc NO-UNDO LIKE Cxc
       FIELD Pag AS DECIMAL
       FIELD SaF AS DECIMAL
       FIELD TicDia AS INTEGER.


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
DEFINE NEW SHARED VARIABLE iCli AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
/* Parameters Definitions ---                                           */
DEFINE VARIABLE fecha AS DATE       NO-UNDO.
DEFINE VARIABLE CtrlF AS COM-HANDLE     NO-UNDO.
DEFINE VARIABLE calend1 AS COM-HANDLE     NO-UNDO.
/* Local Variable Definitions ---                                       */
DEFINE VARIABLE dPagoTot AS DECIMAL    NO-UNDO.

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
&Scoped-define INTERNAL-TABLES TmpCxc PagoCte

/* Definitions for BROWSE BROWSE-5                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-5 TmpCxc.Referencia TmpCxc.TicDia ~
TmpCxc.Fecha TmpCxc.FEchaVen TmpCxc.Pag TmpCxc.SaF TmpCxc.Saldo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-5 TmpCxc.Saldo 
&Scoped-define ENABLED-TABLES-IN-QUERY-BROWSE-5 TmpCxc
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-BROWSE-5 TmpCxc
&Scoped-define QUERY-STRING-BROWSE-5 FOR EACH TmpCxc WHERE TRUE /* Join to PagoCte incomplete */ NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-5 OPEN QUERY BROWSE-5 FOR EACH TmpCxc WHERE TRUE /* Join to PagoCte incomplete */ NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-5 TmpCxc
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-5 TmpCxc


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME PagoCte.IdCliente ~
PagoCte.Importe 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME PagoCte.IdCliente ~
PagoCte.Importe 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME PagoCte
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME PagoCte
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-5}
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH PagoCte SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH PagoCte SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME PagoCte
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME PagoCte


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS PagoCte.IdCliente PagoCte.Importe 
&Scoped-define ENABLED-TABLES PagoCte
&Scoped-define FIRST-ENABLED-TABLE PagoCte
&Scoped-Define ENABLED-OBJECTS BtnBuscaCte FNombre BROWSE-5 BtnAplicar ~
BtnSalir FSalClie 
&Scoped-Define DISPLAYED-FIELDS PagoCte.IdCliente PagoCte.Importe 
&Scoped-define DISPLAYED-TABLES PagoCte
&Scoped-define FIRST-DISPLAYED-TABLE PagoCte
&Scoped-Define DISPLAYED-OBJECTS FNombre FSalClie 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of handles for OCX Containers                            */
DEFINE VARIABLE dt1 AS WIDGET-HANDLE NO-UNDO.
DEFINE VARIABLE chdt1 AS COMPONENT-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnAplicar 
     LABEL "Aplicar" 
     SIZE 14 BY 2.14
     FONT 6.

DEFINE BUTTON BtnBuscaCte 
     LABEL "Buscar" 
     SIZE 15 BY 1.19.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 15 BY 1.91
     FONT 6.

DEFINE VARIABLE FNombre AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 67 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FSalClie AS DECIMAL FORMAT "-ZZZ,ZZ9.99":U INITIAL 0 
     LABEL "Saldo" 
     VIEW-AS FILL-IN 
     SIZE 22 BY 1.19
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-5 FOR 
      TmpCxc SCROLLING.

DEFINE QUERY DEFAULT-FRAME FOR 
      PagoCte SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-5 C-Win _STRUCTURED
  QUERY BROWSE-5 NO-LOCK DISPLAY
      TmpCxc.Referencia FORMAT "X(50)":U WIDTH 21.2
      TmpCxc.TicDia COLUMN-LABEL "Ticket" FORMAT ">,>>>,>>9":U
            WIDTH 13.2
      TmpCxc.Fecha FORMAT "99/99/99":U WIDTH 14.2
      TmpCxc.FEchaVen COLUMN-LABEL "Vencimiento" FORMAT "99/99/99":U
            WIDTH 17.2
      TmpCxc.Pag COLUMN-LABEL "Saldo Pend." FORMAT "->,>>>,>>9.99":U
      TmpCxc.SaF COLUMN-LABEL "Saldo Fin" FORMAT "->,>>>,>>9.99":U
            WIDTH 16.4
      TmpCxc.Saldo COLUMN-LABEL "Pago" FORMAT "->,>>>,>>9.99":U
  ENABLE
      TmpCxc.Saldo
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 126 BY 14.76 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     PagoCte.IdCliente AT ROW 1.95 COL 3 COLON-ALIGNED NO-LABEL
          VIEW-AS FILL-IN 
          SIZE 11 BY 1.19
          FONT 9
     BtnBuscaCte AT ROW 1.95 COL 18
     FNombre AT ROW 3.62 COL 3 COLON-ALIGNED NO-LABEL
     PagoCte.Importe AT ROW 3.62 COL 108 COLON-ALIGNED NO-LABEL
          VIEW-AS FILL-IN 
          SIZE 20.2 BY 1.19
          FONT 9
     BROWSE-5 AT ROW 5.52 COL 5
     BtnAplicar AT ROW 5.52 COL 134
     BtnSalir AT ROW 18.38 COL 134
     FSalClie AT ROW 20.52 COL 73 COLON-ALIGNED NO-TAB-STOP 
     "Total Pago:" VIEW-AS TEXT
          SIZE 22 BY 1.19 AT ROW 3.62 COL 87
          FONT 9
     "Fecha:" VIEW-AS TEXT
          SIZE 13 BY 1.19 AT ROW 1.95 COL 95
          FONT 9
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 153.2 BY 21.19.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpCxc T "?" NO-UNDO base Cxc
      ADDITIONAL-FIELDS:
          FIELD Pag AS DECIMAL
          FIELD SaF AS DECIMAL
          FIELD TicDia AS INTEGER
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Catura pago del cliente"
         HEIGHT             = 21.19
         WIDTH              = 153.2
         MAX-HEIGHT         = 21.91
         MAX-WIDTH          = 153.2
         VIRTUAL-HEIGHT     = 21.91
         VIRTUAL-WIDTH      = 153.2
         MIN-BUTTON         = no
         MAX-BUTTON         = no
         RESIZE             = yes
         SCROLL-BARS        = no
         STATUS-AREA        = no
         BGCOLOR            = ?
         FGCOLOR            = ?
         KEEP-FRAME-Z-ORDER = yes
         THREE-D            = yes
         CONTEXT-HELP       = yes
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
/* BROWSE-TAB BROWSE-5 Importe DEFAULT-FRAME */
ASSIGN 
       FSalClie:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-5
/* Query rebuild information for BROWSE BROWSE-5
     _TblList          = "Temp-Tables.TmpCxc WHERE base.PagoCte <external> ..."
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > Temp-Tables.TmpCxc.Referencia
"TmpCxc.Referencia" ? ? "character" ? ? ? ? ? ? no ? no no "21.2" yes no no "U" "" ""
     _FldNameList[2]   > "_<CALC>"
"TmpCxc.TicDia" "Ticket" ">,>>>,>>9" ? ? ? ? ? ? ? no ? no no "13.2" yes no no "U" "" ""
     _FldNameList[3]   > Temp-Tables.TmpCxc.Fecha
"TmpCxc.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "14.2" yes no no "U" "" ""
     _FldNameList[4]   > Temp-Tables.TmpCxc.FEchaVen
"TmpCxc.FEchaVen" "Vencimiento" ? "date" ? ? ? ? ? ? no ? no no "17.2" yes no no "U" "" ""
     _FldNameList[5]   > "_<CALC>"
"TmpCxc.Pag" "Saldo Pend." "->,>>>,>>9.99" ? ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _FldNameList[6]   > "_<CALC>"
"TmpCxc.SaF" "Saldo Fin" "->,>>>,>>9.99" ? ? ? ? ? ? ? no ? no no "16.4" yes no no "U" "" ""
     _FldNameList[7]   > Temp-Tables.TmpCxc.Saldo
"TmpCxc.Saldo" "Pago" ? "decimal" ? ? ? ? ? ? yes ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-5 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.PagoCte"
     _Query            is NOT OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 


/* **********************  Create OCX Containers  ********************** */

&ANALYZE-SUSPEND _CREATE-DYNAMIC

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN

CREATE CONTROL-FRAME dt1 ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 1.95
       COLUMN          = 110
       HEIGHT          = 1.19
       WIDTH           = 20
       HIDDEN          = no
       SENSITIVE       = yes.
      dt1:NAME = "dt1":U .
/* dt1 OCXINFO:CREATE-CONTROL from: {20DD1B9E-87C4-11D1-8BE3-0000F8754DA1} type: DTPicker */
      dt1:MOVE-AFTER(BtnBuscaCte:HANDLE IN FRAME DEFAULT-FRAME).

&ENDIF

&ANALYZE-RESUME /* End of _CREATE-DYNAMIC */


/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Catura pago del cliente */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Catura pago del cliente */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-5
&Scoped-define SELF-NAME BROWSE-5
&Scoped-define SELF-NAME TmpCxc.Saldo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL TmpCxc.Saldo BROWSE-5 _BROWSE-COLUMN C-Win
ON LEAVE OF TmpCxc.Saldo IN BROWSE BROWSE-5 /* Pago */
DO:
    UPDATE TmpCxc.Saldo = DECIMAL(TmpCxc.Saldo:SCREEN-VALUE IN BROWSE BROWSE-5)
           TmpCxc.SaF =  TmpCxc.Pag - TmpCxc.Saldo.
    DISPLAY TmpCxc.SaF WITH BROWSE BROWSE-5.
    APPLY "ENTRY" TO BtnAplicar IN FRAME {&FRAME-NAME}.
    RUN Calcula.
    APPLY "ENTRY" TO TmpCxc.FEchaVen IN BROWSE BROWSE-5.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL TmpCxc.Saldo BROWSE-5 _BROWSE-COLUMN C-Win
ON RETURN OF TmpCxc.Saldo IN BROWSE BROWSE-5 /* Pago */
DO:
    UPDATE TmpCxc.Saldo = DECIMAL(TmpCxc.Saldo:SCREEN-VALUE IN BROWSE BROWSE-5)
           TmpCxc.SaF =  TmpCxc.Pag - TmpCxc.Saldo.
    DISPLAY TmpCxc.SaF WITH BROWSE BROWSE-5.
    APPLY "ENTRY" TO BtnAplicar IN FRAME {&FRAME-NAME}.
    RUN Calcula.
    APPLY "ENTRY" TO TmpCxc.FEchaVen IN BROWSE BROWSE-5.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnAplicar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAplicar C-Win
ON CHOOSE OF BtnAplicar IN FRAME DEFAULT-FRAME /* Aplicar */
DO:
    DEFINE VARIABLE iReg AS INTEGER INITIAL 0   NO-UNDO.
    DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

    FOR EACH TmpCxc:
        IF TmpCxc.Saldo <> 0 THEN
            iReg = iReg + 1.
    END.
    IF iReg = 0 THEN DO:
        MESSAGE "No se han Capturado pagos"
            VIEW-AS ALERT-BOX ERROR BUTTONS OK.
        RETURN NO-APPLY.
    END.
    MESSAGE "Guardar los pagos capturados"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp THEN DO:
        fecha = calend1:VALUE.
        hora = STRING(TIME, "HH:MM:SS").

        RUN ObtenSiguiente.p (INPUT "PagoCte", OUTPUT sigue).
        CREATE PagoCte.
        ASSIGN PagoCte.IdPago = sigue + 1
            PagoCte.IdCliente = integer(base.PagoCte.IdCliente:SCREEN-VALUE)
            PagoCte.Fecha = fecha
            PagoCte.Hora = hora 
            PagoCte.Importe = DECIMAL(base.PagoCte.Importe:SCREEN-VALUE). 
        RUN IncrementaSiguiente.p (INPUT "PagoCte").

        FOR EACH TmpCxc:
            IF TmpCxc.Saldo <> 0 THEN DO:
                /*RUN RegDetCxc.p (cxc, fecha, concepto, referencia, importe, TipoMov (1 = cargo, 2= abono)).*/
                RUN RegDetCxc.p (TmpCxc.IdCxc, fecha, "Pago Multiple", "Pago:" + STRING(PagoCte.IdPago), TmpCxc.Saldo, 2).
            END.
        END.

        /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
        RUN InsCaja.p (INPUT PagoCte.Importe, "Pago Multiple", TODAY, STRING(TIME,"HH:MM"), giCajon, 1).  

        MESSAGE "Pagos registrados"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        /* Imprime */
        RUN Imprime (INPUT PagoCte.IdPago).

        APPLY "CLOSE":U TO THIS-PROCEDURE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnBuscaCte
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnBuscaCte C-Win
ON CHOOSE OF BtnBuscaCte IN FRAME DEFAULT-FRAME /* Buscar */
DO: 
    iCli = 0.
    RUN DialCli.w.
    FIND FIRST Cliente WHERE Cliente.IdCliente = iCli NO-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        DISPLAY Cliente.IdCliente @ base.PagoCte.IdCliente
            Cliente.Nombre @ FNombre WITH FRAME {&FRAME-NAME}.
        RUN BuscaNotas (INPUT Cliente.IdCliente).
    END.
    APPLY "ENTRY" TO BROWSE-5 IN FRAME {&FRAME-NAME}.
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


&Scoped-define SELF-NAME PagoCte.IdCliente
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL PagoCte.IdCliente C-Win
ON RETURN OF PagoCte.IdCliente IN FRAME DEFAULT-FRAME /* IdCliente */
DO:
    IF SELF:SCREEN-VALUE = "" THEN DO:
        iCli = 0.
        RUN DialCli.w.
        FIND FIRST Cliente WHERE Cliente.IdCliente = iCli NO-LOCK NO-ERROR.
        IF AVAILABLE Cliente THEN DO:
            DISPLAY Cliente.IdCliente @ base.PagoCte.IdCliente
                Cliente.Nombre @ FNombre WITH FRAME {&FRAME-NAME}.
            RUN BuscaNotas (INPUT Cliente.IdCliente).
        END.
    END.
    ELSE DO:
        FIND FIRST Cliente WHERE Cliente.IdCliente = INTEGER(SELF:SCREEN-VALUE) NO-LOCK NO-ERROR.
        IF AVAILABLE Cliente THEN DO:
            DISPLAY Cliente.IdCliente @ base.PagoCte.IdCliente
                Cliente.Nombre @ FNombre WITH FRAME {&FRAME-NAME}.
            RUN BuscaNotas (INPUT Cliente.IdCliente).
        END.
    END.
    APPLY "ENTRY" TO BROWSE-5 IN FRAME {&FRAME-NAME}.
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

  CtrlF = dt1:COM-HANDLE.
  calend1 = CtrlF:controls:ITEM(1).
  calend1:VALUE = TODAY.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE BuscaNotas C-Win 
PROCEDURE BuscaNotas :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE INPUT  PARAMETER ipClie AS INTEGER    NO-UNDO.
    DEFINE VARIABLE dSalClie AS DECIMAL    NO-UNDO.

    EMPTY TEMP-TABLE TmpCxc.
    dSalClie = 0.
    FOR EACH Cxc WHERE Cxc.IdCliente = ipClie AND base.Cxc.Saldo > 0 NO-LOCK:
        CREATE TmpCxc.
        ASSIGN TmpCxc.Fecha = Cxc.Fecha
            TmpCxc.FEchaVen = Cxc.FEchaVen
            TmpCxc.IdCliente = Cxc.IdCliente 
            TmpCxc.IdCxc = Cxc.IdCxc
            TmpCxc.Referencia = Cxc.Referencia
            TmpCxc.Saldo = 0
            TmpCxc.SaF = Cxc.Saldo
            TmpCxc.Pag = Cxc.Saldo
            TmpCxc.Stat = Cxc.Stat.
        FIND FIRST Ticket WHERE Ticket.IdTicket = INTEGER(Cxc.Referencia) NO-LOCK NO-ERROR.
        IF AVAILABLE Ticket THEN DO:
            UPDATE TmpCxc.TicDia = Ticket.folioTicket.
        END.
        dSalClie = dSalClie + Cxc.Saldo.
    END.

    dPagoTot = 0.
    {&OPEN-QUERY-{&BROWSE-NAME}}
    DISPLAY dSalClie @ FSalClie 
        dPagoTot @ PagoCte.Importe WITH FRAME DEFAULT-FRAME.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Calcula C-Win 
PROCEDURE Calcula :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE VARIABLE dTota AS DECIMAL    NO-UNDO.

dTota = 0.
FOR EACH TmpCxc:
    dTota = dTota + TmpCxc.Saldo.
END.

DISPLAY dTota @ base.PagoCte.Importe WITH FRAME {&FRAME-NAME}.


END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE control_load C-Win  _CONTROL-LOAD
PROCEDURE control_load :
/*------------------------------------------------------------------------------
  Purpose:     Load the OCXs    
  Parameters:  <none>
  Notes:       Here we load, initialize and make visible the 
               OCXs in the interface.                        
------------------------------------------------------------------------------*/

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN
DEFINE VARIABLE UIB_S    AS LOGICAL    NO-UNDO.
DEFINE VARIABLE OCXFile  AS CHARACTER  NO-UNDO.

OCXFile = SEARCH( "pago.wrx":U ).
IF OCXFile = ? THEN
  OCXFile = SEARCH(SUBSTRING(THIS-PROCEDURE:FILE-NAME, 1,
                     R-INDEX(THIS-PROCEDURE:FILE-NAME, ".":U), "CHARACTER":U) + "wrx":U).

IF OCXFile <> ? THEN
DO:
  ASSIGN
    chdt1 = dt1:COM-HANDLE
    UIB_S = chdt1:LoadControls( OCXFile, "dt1":U)
  .
  RUN initialize-controls IN THIS-PROCEDURE NO-ERROR.
END.
ELSE MESSAGE "pago.wrx":U SKIP(1)
             "The binary control file could not be found. The controls cannot be loaded."
             VIEW-AS ALERT-BOX TITLE "Controls Not Loaded".

&ENDIF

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
  RUN control_load.
  DISPLAY FNombre FSalClie 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  IF AVAILABLE PagoCte THEN 
    DISPLAY PagoCte.IdCliente PagoCte.Importe 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE PagoCte.IdCliente BtnBuscaCte FNombre PagoCte.Importe BROWSE-5 
         BtnAplicar BtnSalir FSalClie 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Imprime C-Win 
PROCEDURE Imprime :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE CId AS CHARACTER  NO-UNDO.
  DEFINE INPUT  PARAMETER ipPagCte  AS INTEGER    NO-UNDO.
  
  FIND FIRST PagoCte WHERE base.PagoCte.IdPago = ipPagCte NO-LOCK NO-ERROR.
  IF AVAILABLE PagoCte THEN DO:
      CId = STRING(PagoCte.IdPago).
  
      RUN  aderb\_printrb(
        "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
        "Pago",                    /* RB-REPORT-NAME */
        "",                           /* RB-DB-CONNECTION */
        "O",                          /* RB-INCLUDE-RECORDS */
        "PagoCte.IdPago = " + CId,    /* RB-FILTER */
        "",                           /* RB-MEMO-FILE */
        "",                           /* RB-PRINT-DESTINATION */
        "",                          /* RB-PRINTER-NAME */
        "",                           /* RB-PRINTER-PORT */
        "",                           /* RB-OUTPUT-FILE */
        0,                            /* RB-NUMBER-COPIES  - zero */ 
        0,                            /* RB-BEGIN-PAGE - zero */
        0,                            /* RB-END-PAGE - zero */
        no,                           /* RB-TEST-PATTERN */
        "Pago",                    /* RB-WINDOW-TITLE */
        yes,                          /* RB-DISPLAY-ERRORS */
        yes,                          /* RB-DISPLAY-STATUS */
        no,                           /* RB-NO-WAIT */
        "").                        /* RB-OTHER-PARAMETERS */
  END.
  
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

