&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpCxc NO-UNDO LIKE Cxc
       FIELD Folio AS INTEGER
       .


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
DEFINE NEW SHARED VARIABLE iCliente AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
DEFINE VARIABLE cModif AS CHARACTER  NO-UNDO.
/* Parameters Definitions ---                                           */
DEFINE VARIABLE HBr AS HANDLE     NO-UNDO.
DEFINE VARIABLE HBr2 AS HANDLE     NO-UNDO.
DEFINE VARIABLE letra AS CHARACTER  NO-UNDO.
DEFINE VARIABLE fecha AS DATE       NO-UNDO.
DEFINE VARIABLE CtrlF AS COM-HANDLE     NO-UNDO.
DEFINE VARIABLE calend1 AS COM-HANDLE     NO-UNDO.
/* Local Variable Definitions ---                                       */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-14

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Cliente DetCxc TmpCxc

/* Definitions for BROWSE BROWSE-14                                     */
&Scoped-define FIELDS-IN-QUERY-BROWSE-14 ~
IF (Cliente.Nombre = '') THEN (Cliente.Apodo) ELSE ( IF (Cliente.Apodo = '') THEN (Cliente.Nombre) ELSE (Cliente.Nombre + " '" + Cliente.Apodo + "'")) ~
Cliente.Saldo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-14 
&Scoped-define QUERY-STRING-BROWSE-14 FOR EACH Cliente NO-LOCK ~
    BY Cliente.Saldo DESCENDING INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-14 OPEN QUERY BROWSE-14 FOR EACH Cliente NO-LOCK ~
    BY Cliente.Saldo DESCENDING INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-14 Cliente
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-14 Cliente


/* Definitions for BROWSE BROWSE-18                                     */
&Scoped-define FIELDS-IN-QUERY-BROWSE-18 DetCxc.Fecha DetCxc.Concepto ~
DetCxc.Importe 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-18 
&Scoped-define QUERY-STRING-BROWSE-18 FOR EACH DetCxc ~
      WHERE DetCxc.IdCxc = TmpCxc.IdCxc NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-18 OPEN QUERY BROWSE-18 FOR EACH DetCxc ~
      WHERE DetCxc.IdCxc = TmpCxc.IdCxc NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-18 DetCxc
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-18 DetCxc


/* Definitions for BROWSE BROWSE-9                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-9 TmpCxc.Fecha TmpCxc.Referencia ~
TmpCxc.Saldo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-9 
&Scoped-define QUERY-STRING-BROWSE-9 FOR EACH TmpCxc NO-LOCK ~
    BY TmpCxc.Fecha DESCENDING INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-9 OPEN QUERY BROWSE-9 FOR EACH TmpCxc NO-LOCK ~
    BY TmpCxc.Fecha DESCENDING INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-9 TmpCxc
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-9 TmpCxc


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-14}~
    ~{&OPEN-QUERY-BROWSE-18}~
    ~{&OPEN-QUERY-BROWSE-9}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS RADIO-SET-1 BROWSE-14 BUTTON-11 BROWSE-9 ~
BtnNuevo BUTTON-12 BtnConTic BUTTON-13 BUTTON-14 BUTTON-15 BUTTON-16 ~
BtnAplicar FSaldo FPago BUTTON-17 BROWSE-18 BUTTON-18 BUTTON-19 BUTTON-20 ~
BUTTON-21 BUTTON-22 BtnSalir BUTTON-87 
&Scoped-Define DISPLAYED-OBJECTS RADIO-SET-1 FSaldo FPago 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of handles for OCX Containers                            */
DEFINE VARIABLE Dt1 AS WIDGET-HANDLE NO-UNDO.
DEFINE VARIABLE chDt1 AS COMPONENT-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnAplicar 
     LABEL "Aplicar" 
     SIZE 14 BY 2.14
     FONT 6.

DEFINE BUTTON BtnConTic 
     LABEL "Ver Ticket" 
     SIZE 14 BY 2.14.

DEFINE BUTTON BtnNuevo 
     LABEL "Nuevo" 
     SIZE 14 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 15 BY 1.91
     FONT 6.

DEFINE BUTTON BUTTON-11 
     LABEL "A - B" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-12 
     LABEL "C - D" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-13 
     LABEL "E - F" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-14 
     LABEL "G - H" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-15 
     LABEL "I - J" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-16 
     LABEL "K - L" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-17 
     LABEL "M- N" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-18 
     LABEL "O - P" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-19 
     LABEL "Q - R" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-20 
     LABEL "S - T" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-21 
     LABEL "U - V" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-22 
     LABEL "Y - Z" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE BUTTON BUTTON-87 
     LABEL "Todos" 
     SIZE 11 BY 1.67
     FONT 6.

DEFINE VARIABLE FPago AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FSaldo AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE RADIO-SET-1 AS INTEGER 
     VIEW-AS RADIO-SET HORIZONTAL
     RADIO-BUTTONS 
          "Con Saldo", 1,
"Todo", 2
     SIZE 35 BY 1.19 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-14 FOR 
      Cliente SCROLLING.

DEFINE QUERY BROWSE-18 FOR 
      DetCxc SCROLLING.

DEFINE QUERY BROWSE-9 FOR 
      TmpCxc SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-14
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-14 C-Win _STRUCTURED
  QUERY BROWSE-14 NO-LOCK DISPLAY
      IF (Cliente.Nombre = '') THEN (Cliente.Apodo) ELSE ( IF (Cliente.Apodo = '') THEN (Cliente.Nombre) ELSE (Cliente.Nombre + " '" + Cliente.Apodo + "'")) COLUMN-LABEL "Cliente" FORMAT "X(50)":U
            WIDTH 47.2
      Cliente.Saldo FORMAT "->,>>>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 71 BY 25.48
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-18
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-18 C-Win _STRUCTURED
  QUERY BROWSE-18 NO-LOCK DISPLAY
      DetCxc.Fecha FORMAT "99/99/99":U WIDTH 22.2
      DetCxc.Concepto FORMAT "X(50)":U WIDTH 29.2
      DetCxc.Importe FORMAT "->,>>>,>>9.99":U WIDTH 17.4
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 76 BY 10.24
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-9
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-9 C-Win _STRUCTURED
  QUERY BROWSE-9 NO-LOCK DISPLAY
      TmpCxc.Fecha FORMAT "99/99/99":U WIDTH 24.2
      TmpCxc.Referencia FORMAT "X(50)":U WIDTH 27.2
      TmpCxc.Saldo FORMAT "->,>>>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 76 BY 9.29
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     RADIO-SET-1 AT ROW 1.48 COL 89 NO-LABEL
     BROWSE-14 AT ROW 1.95 COL 16
     BUTTON-11 AT ROW 2.19 COL 4
     BROWSE-9 AT ROW 2.91 COL 89
     BtnNuevo AT ROW 2.91 COL 166
     BUTTON-12 AT ROW 4.1 COL 4
     BtnConTic AT ROW 5.29 COL 166
     BUTTON-13 AT ROW 6 COL 4
     BUTTON-14 AT ROW 7.91 COL 4
     BUTTON-15 AT ROW 10.05 COL 4
     BUTTON-16 AT ROW 11.95 COL 4
     BtnAplicar AT ROW 12.67 COL 166.4
     FSaldo AT ROW 13.38 COL 87 COLON-ALIGNED NO-LABEL
     FPago AT ROW 13.38 COL 138 COLON-ALIGNED NO-LABEL
     BUTTON-17 AT ROW 13.86 COL 4
     BROWSE-18 AT ROW 15.29 COL 89
     BUTTON-18 AT ROW 15.76 COL 4
     BUTTON-19 AT ROW 17.67 COL 4
     BUTTON-20 AT ROW 19.57 COL 4
     BUTTON-21 AT ROW 21.48 COL 4
     BUTTON-22 AT ROW 23.62 COL 4
     BtnSalir AT ROW 24.1 COL 166
     BUTTON-87 AT ROW 25.52 COL 4
     "Saldo" VIEW-AS TEXT
          SIZE 7 BY .62 AT ROW 12.67 COL 90
          FONT 6
     "Pago" VIEW-AS TEXT
          SIZE 7 BY .62 AT ROW 12.67 COL 140.8
          FONT 6
     "Fecha" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 12.67 COL 116.2
          FONT 6
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 181.4 BY 26.67.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpCxc T "?" NO-UNDO base Cxc
      ADDITIONAL-FIELDS:
          FIELD Folio AS INTEGER
          
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Cuentas por Cobrar"
         HEIGHT             = 26.67
         WIDTH              = 181.4
         MAX-HEIGHT         = 26.67
         MAX-WIDTH          = 191.8
         VIRTUAL-HEIGHT     = 26.67
         VIRTUAL-WIDTH      = 191.8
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
/* BROWSE-TAB BROWSE-14 RADIO-SET-1 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-9 BUTTON-11 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-18 BUTTON-17 DEFAULT-FRAME */
ASSIGN 
       FSaldo:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-14
/* Query rebuild information for BROWSE BROWSE-14
     _TblList          = "base.Cliente"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.Cliente.Saldo|no"
     _FldNameList[1]   > "_<CALC>"
"IF (Cliente.Nombre = '') THEN (Cliente.Apodo) ELSE ( IF (Cliente.Apodo = '') THEN (Cliente.Nombre) ELSE (Cliente.Nombre + "" '"" + Cliente.Apodo + ""'""))" "Cliente" "X(50)" ? ? ? ? ? ? ? no ? no no "47.2" yes no no "U" "" ""
     _FldNameList[2]   = base.Cliente.Saldo
     _Query            is OPENED
*/  /* BROWSE BROWSE-14 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-18
/* Query rebuild information for BROWSE BROWSE-18
     _TblList          = "base.DetCxc"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "base.DetCxc.IdCxc = TmpCxc.IdCxc"
     _FldNameList[1]   > base.DetCxc.Fecha
"DetCxc.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "22.2" yes no no "U" "" ""
     _FldNameList[2]   > base.DetCxc.Concepto
"DetCxc.Concepto" ? ? "character" ? ? ? ? ? ? no ? no no "29.2" yes no no "U" "" ""
     _FldNameList[3]   > base.DetCxc.Importe
"DetCxc.Importe" ? ? "decimal" ? ? ? ? ? ? no ? no no "17.4" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-18 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-9
/* Query rebuild information for BROWSE BROWSE-9
     _TblList          = "Temp-Tables.TmpCxc"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "Temp-Tables.TmpCxc.Fecha|no"
     _FldNameList[1]   > Temp-Tables.TmpCxc.Fecha
"TmpCxc.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "24.2" yes no no "U" "" ""
     _FldNameList[2]   > Temp-Tables.TmpCxc.Referencia
"TmpCxc.Referencia" ? ? "character" ? ? ? ? ? ? no ? no no "27.2" yes no no "U" "" ""
     _FldNameList[3]   = Temp-Tables.TmpCxc.Saldo
     _Query            is OPENED
*/  /* BROWSE BROWSE-9 */
&ANALYZE-RESUME

 


/* **********************  Create OCX Containers  ********************** */

&ANALYZE-SUSPEND _CREATE-DYNAMIC

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN

CREATE CONTROL-FRAME Dt1 ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 13.38
       COLUMN          = 116
       HEIGHT          = 1.43
       WIDTH           = 21
       HIDDEN          = no
       SENSITIVE       = yes.
      Dt1:NAME = "Dt1":U .
/* Dt1 OCXINFO:CREATE-CONTROL from: {20DD1B9E-87C4-11D1-8BE3-0000F8754DA1} type: DTPicker */
      Dt1:MOVE-AFTER(FSaldo:HANDLE IN FRAME DEFAULT-FRAME).

&ENDIF

&ANALYZE-RESUME /* End of _CREATE-DYNAMIC */


/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Cuentas por Cobrar */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Cuentas por Cobrar */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-14
&Scoped-define SELF-NAME BROWSE-14
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-14 C-Win
ON MOUSE-SELECT-CLICK OF BROWSE-14 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT Cliente NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        RUN CargaCxc (Cliente.IdCliente).
        cModif = "".
        DISPLAY 0 @ FSaldo
            0 @ FPago WITH FRAME {&FRAME-NAME}.
    END.
    ELSE 
        MESSAGE "error"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-14 C-Win
ON VALUE-CHANGED OF BROWSE-14 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT Cliente NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        RUN CargaCxc (Cliente.IdCliente).
        APPLY "VALUE-CHANGED" TO BROWSE-14 IN FRAME {&FRAME-NAME}.
        cModif = "".
        DISPLAY 0 @ FSaldo
            0 @ FPago WITH FRAME {&FRAME-NAME}.
    END.
    ELSE 
        MESSAGE "error"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-9
&Scoped-define SELF-NAME BROWSE-9
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-9 C-Win
ON MOUSE-SELECT-CLICK OF BROWSE-9 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT TmpCxc NO-ERROR.
    IF AVAILABLE TmpCxc THEN DO:
        DISPLAY TmpCxc.Saldo @ FSaldo 
            TmpCxc.Saldo @ FPago WITH FRAME {&FRAME-NAME}.
        {&OPEN-QUERY-BROWSE-18}
        APPLY "ENTRY" TO FPago IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
    END.
    ELSE DO:
        {&OPEN-QUERY-BROWSE-18}
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-9 C-Win
ON VALUE-CHANGED OF BROWSE-9 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT TmpCxc NO-ERROR.
    IF AVAILABLE TmpCxc THEN DO:
        DISPLAY TmpCxc.Saldo @ FSaldo 
            TmpCxc.Saldo @ FPago WITH FRAME {&FRAME-NAME}.
        {&OPEN-QUERY-BROWSE-18}
        APPLY "ENTRY" TO FPago IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
    END.
    ELSE DO:
        {&OPEN-QUERY-BROWSE-18}
        APPLY "ENTRY" TO FPago IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnAplicar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAplicar C-Win
ON CHOOSE OF BtnAplicar IN FRAME DEFAULT-FRAME /* Aplicar */
DO:
    DEFINE VARIABLE trec AS RECID      NO-UNDO.
    DEFINE VARIABLE dPago AS DECIMAL    NO-UNDO.
    DEFINE VARIABLE iCte AS INTEGER    NO-UNDO.
    DEFINE BUFFER BTmpCxc FOR TmpCxc.
    
    IF DECIMAL(FPago:SCREEN-VALUE) = 0 THEN DO:
        RETURN NO-APPLY.
    END.
    fecha = calend1:VALUE.
    MESSAGE "¿Aplica pago multiple?"
            VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE respam AS LOG.
    IF respam THEN DO:
        dPago = DECIMAL(FPago:SCREEN-VALUE).
        FOR EACH BTmpCxc WHERE BTmpCxc.Saldo <> 0 NO-LOCK BY BTmpCxc.Fecha:
            IF dPago > 0 THEN DO:
                IF BTmpCxc.Saldo < dPago THEN DO:
                    /*RUN RegDetCxc.p (cxc, fecha, concepto, referencia, importe, TipoMov (1 = cargo, 2= abono)).*/
                    RUN RegDetCxc.p (BTmpCxc.IdCxc, fecha, "Pago", "", BTmpCxc.Saldo, 2).
                    dPago = dPago - BTmpCxc.Saldo.
                END.
                ELSE DO:
                    /*RUN RegDetCxc.p (cxc, fecha, concepto, referencia, importe, TipoMov (1 = cargo, 2= abono)).*/
                    RUN RegDetCxc.p (BTmpCxc.IdCxc, fecha, "Pago", "", dPago, 2).
                    dPago = 0.
                END.
                iCte = Cliente.IdCliente.
            END.
        END.
        /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
        RUN InsCaja.p (INPUT DECIMAL(FPago:SCREEN-VALUE), "Pago multiple", TODAY, STRING(TIME,"HH:MM"), giCajon, 1).
    END.
    ELSE DO:
        FIND CURRENT TmpCxc SHARE-LOCK NO-ERROR.
        IF AVAILABLE TmpCxc THEN DO:
            /*RUN RegDetCxc.p (cxc, fecha, concepto, referencia, importe, TipoMov (1 = cargo, 2= abono)).*/
            RUN RegDetCxc.p (TmpCxc.IdCxc, fecha, "Pago", "", DECIMAL(FPago:SCREEN-VALUE), 2).
            /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
            RUN InsCaja.p (INPUT DECIMAL(FPago:SCREEN-VALUE), TmpCxc.Referencia, TODAY, STRING(TIME,"HH:MM"), giCajon, 1).
        END.
    END.
    FIND CURRENT Cliente NO-LOCK.
    trec = RECID(Cliente).

    {&OPEN-QUERY-BROWSE-14}
    REPOSITION BROWSE-14 TO RECID trec NO-ERROR.
    APPLY "VALUE-CHANGED" TO BROWSE-14 IN FRAME {&FRAME-NAME}.

    cModif = "".
    DISPLAY 0 @ FSaldo
        0 @ FPago WITH FRAME {&FRAME-NAME}.
    MESSAGE "Pago aplicado"
        VIEW-AS ALERT-BOX INFO BUTTONS OK.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnConTic
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnConTic C-Win
ON CHOOSE OF BtnConTic IN FRAME DEFAULT-FRAME /* Ver Ticket */
DO:
    FIND CURRENT TmpCxc NO-ERROR.
    IF AVAILABLE TmpCxc THEN DO:
        FIND FIRST Ticket WHERE Ticket.IdTicket = integer(TmpCxc.Referencia) NO-LOCK NO-ERROR.
        IF AVAILABLE Ticket THEN DO:
            RUN DialConTic (INPUT Ticket.IdTicket).
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNuevo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNuevo C-Win
ON CHOOSE OF BtnNuevo IN FRAME DEFAULT-FRAME /* Nuevo */
DO:
    FIND CURRENT Cliente NO-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        iCliente = Cliente.IdCliente.

        RUN DialCxCNvo.w.

        RUN CargaCxc (Cliente.IdCliente).
    END.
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


&Scoped-define SELF-NAME BUTTON-11
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-11 C-Win
ON CHOOSE OF BUTTON-11 IN FRAME DEFAULT-FRAME /* A - B */
DO:
    IF letra <> "A" THEN DO:
        letra = "A".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING ").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "A" THEN DO:
        letra  = "B".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE  Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-12
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-12 C-Win
ON CHOOSE OF BUTTON-12 IN FRAME DEFAULT-FRAME /* C - D */
DO:
    IF letra <> "C" THEN DO:
        letra = "C".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "C" THEN DO:
        letra  = "D".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-13
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-13 C-Win
ON CHOOSE OF BUTTON-13 IN FRAME DEFAULT-FRAME /* E - F */
DO:
    IF letra <> "E" THEN DO:
        letra = "E".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "E" THEN DO:
        letra  = "F".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-14
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-14 C-Win
ON CHOOSE OF BUTTON-14 IN FRAME DEFAULT-FRAME /* G - H */
DO:
    IF letra <> "G" THEN DO:
        letra = "G".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "G" THEN DO:
        letra  = "H".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-15
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-15 C-Win
ON CHOOSE OF BUTTON-15 IN FRAME DEFAULT-FRAME /* I - J */
DO:
   IF letra <> "I" THEN DO:
        letra = "I".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "I" THEN DO:
        letra  = "J".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-16
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-16 C-Win
ON CHOOSE OF BUTTON-16 IN FRAME DEFAULT-FRAME /* K - L */
DO:
    IF letra <> "K" THEN DO:
        letra = "K".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "K" THEN DO:
        letra  = "L".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-17
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-17 C-Win
ON CHOOSE OF BUTTON-17 IN FRAME DEFAULT-FRAME /* M- N */
DO:
    IF letra <> "M" THEN DO:
        letra = "M".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "M" THEN DO:
        letra  = "N".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-18
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-18 C-Win
ON CHOOSE OF BUTTON-18 IN FRAME DEFAULT-FRAME /* O - P */
DO:
    IF letra <> "O" THEN DO:
        letra = "O".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "O" THEN DO:
        letra  = "P".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-19
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-19 C-Win
ON CHOOSE OF BUTTON-19 IN FRAME DEFAULT-FRAME /* Q - R */
DO:
    IF letra <> "Q" THEN DO:
        letra = "Q".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "Q" THEN DO:
        letra  = "R".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-20
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-20 C-Win
ON CHOOSE OF BUTTON-20 IN FRAME DEFAULT-FRAME /* S - T */
DO:
    IF letra <> "S" THEN DO:
        letra = "S".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "S" THEN DO:
        letra  = "T".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-21
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-21 C-Win
ON CHOOSE OF BUTTON-21 IN FRAME DEFAULT-FRAME /* U - V */
DO:
    IF letra <> "U" THEN DO:
        letra = "U".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "U" THEN DO:
        letra  = "V".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-22
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-22 C-Win
ON CHOOSE OF BUTTON-22 IN FRAME DEFAULT-FRAME /* Y - Z */
DO:
    IF letra <> "Y" THEN DO:
        letra = "Y".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "Y" THEN DO:
        letra  = "Z".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.Saldo DESCENDING").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-87
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-87 C-Win
ON CHOOSE OF BUTTON-87 IN FRAME DEFAULT-FRAME /* Todos */
DO:
    letra = "".
    HBr = QUERY BROWSE-14:HANDLE.
    HBr:QUERY-PREPARE("FOR EACH Cliente NO-LOCK BY Cliente.Saldo DESCENDING").
    HBr:QUERY-OPEN().
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME RADIO-SET-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL RADIO-SET-1 C-Win
ON VALUE-CHANGED OF RADIO-SET-1 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT Cliente NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        RUN CargaCxc (Cliente.IdCliente).
        APPLY "VALUE-CHANGED" TO BROWSE-14 IN FRAME {&FRAME-NAME}.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-14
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
   /* configura control */
  CtrlF = dt1:COM-HANDLE.
  calend1 = CtrlF:controls:ITEM(1).
  calend1:VALUE = TODAY.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCxc C-Win 
PROCEDURE CargaCxc :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipClie AS INTEGER    NO-UNDO.

EMPTY TEMP-TABLE TmpCxc.
FOR EACH Cxc WHERE Cxc.IdCliente = ipClie NO-LOCK:
    CREATE TmpCxc.
    ASSIGN TmpCxc.Fecha = Cxc.Fecha
        TmpCxc.FEchaVen = Cxc.FEchaVen
        TmpCxc.IdCliente = Cxc.IdCliente 
        TmpCxc.IdCxc = Cxc.IdCxc
        TmpCxc.Referencia = Cxc.Referencia
        TmpCxc.Saldo = Cxc.Saldo
        TmpCxc.Stat = Cxc.Stat.
END.

CASE INTEGER(RADIO-SET-1:SCREEN-VALUE IN FRAME DEFAULT-FRAME):
    WHEN 1 THEN DO:
        HBr2 = QUERY BROWSE-9:HANDLE.
        HBr2:QUERY-PREPARE("FOR EACH TmpCxc WHERE TmpCxc.Saldo <> 0 NO-LOCK BY TmpCxc.Fecha DESCENDING ").
        HBr2:QUERY-OPEN().
    END.
    WHEN 2 THEN DO:
        HBr2 = QUERY BROWSE-9:HANDLE.
        HBr2:QUERY-PREPARE("FOR EACH TmpCxc NO-LOCK BY TmpCxc.Fecha DESCENDING ").
        HBr2:QUERY-OPEN().
    END.
END CASE.
    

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

OCXFile = SEARCH( "Cxc.wrx":U ).
IF OCXFile = ? THEN
  OCXFile = SEARCH(SUBSTRING(THIS-PROCEDURE:FILE-NAME, 1,
                     R-INDEX(THIS-PROCEDURE:FILE-NAME, ".":U), "CHARACTER":U) + "wrx":U).

IF OCXFile <> ? THEN
DO:
  ASSIGN
    chDt1 = Dt1:COM-HANDLE
    UIB_S = chDt1:LoadControls( OCXFile, "Dt1":U)
  .
  RUN initialize-controls IN THIS-PROCEDURE NO-ERROR.
END.
ELSE MESSAGE "Cxc.wrx":U SKIP(1)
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
  DISPLAY RADIO-SET-1 FSaldo FPago 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE RADIO-SET-1 BROWSE-14 BUTTON-11 BROWSE-9 BtnNuevo BUTTON-12 BtnConTic 
         BUTTON-13 BUTTON-14 BUTTON-15 BUTTON-16 BtnAplicar FSaldo FPago 
         BUTTON-17 BROWSE-18 BUTTON-18 BUTTON-19 BUTTON-20 BUTTON-21 BUTTON-22 
         BtnSalir BUTTON-87 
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

