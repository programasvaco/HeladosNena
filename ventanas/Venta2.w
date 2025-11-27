&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpDetTic NO-UNDO LIKE DetTicket
       FIELD Arti AS CHARACTER FORMAT "X(50)"
       FIELD AntCant AS DECIMAL.
DEFINE TEMP-TABLE TmpTic NO-UNDO LIKE Ticket
       FIELD NomCli LIKE Cliente.Nombre
       FIELD modif AS INTEGER
       FIELD AntTot AS DECIMAL.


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
DEFINE VARIABLE wh AS WIDGET-HANDLE.
DEFINE VARIABLE wh2 AS WIDGET-HANDLE.

DEFINE NEW SHARED VARIABLE iCli AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE iEmple AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE iTic AS INTEGER    NO-UNDO.
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */
DEFINE VARIABLE cCadena AS CHARACTER  NO-UNDO.
DEFINE VARIABLE sigue AS INTEGER   NO-UNDO.
DEFINE VARIABLE SigDia AS INTEGER    NO-UNDO.
DEFINE VARIABLE sigtic AS INTEGER    NO-UNDO.
DEFINE VARIABLE HBr AS HANDLE     NO-UNDO.

DEFINE VARIABLE iBrotam AS INTEGER    NO-UNDO.
DEFINE VARIABLE ilot AS INTEGER    NO-UNDO.
DEFINE VARIABLE iAcampo AS INTEGER    NO-UNDO.
DEFINE VARIABLE iModif AS INTEGER    NO-UNDO.
DEFINE VARIABLE cAgreg AS CHARACTER  NO-UNDO.
DEFINE VARIABLE dTara AS DECIMAL    NO-UNDO.
DEFINE NEW SHARED VARIABLE dPeso AS DECIMAL    NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-3

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES TmpTic TmpDetTic

/* Definitions for BROWSE BROWSE-3                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-3 TmpTic.folioTicket TmpTic.NomCli 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-3 
&Scoped-define QUERY-STRING-BROWSE-3 FOR EACH TmpTic NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-3 OPEN QUERY BROWSE-3 FOR EACH TmpTic NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-3 TmpTic
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-3 TmpTic


/* Definitions for BROWSE BROWSE-4                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-4 TmpDetTic.BTCJ TmpDetTic.Cantidad ~
TmpDetTic.Arti TmpDetTic.Precio 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-4 
&Scoped-define QUERY-STRING-BROWSE-4 FOR EACH TmpDetTic ~
      WHERE TmpDetTic.IdTicket = TmpTic.IdTicket NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-4 OPEN QUERY BROWSE-4 FOR EACH TmpDetTic ~
      WHERE TmpDetTic.IdTicket = TmpTic.IdTicket NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-4 TmpDetTic
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-4 TmpDetTic


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-3}~
    ~{&OPEN-QUERY-BROWSE-4}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BtnSalir BtnModifica BtnElimina Farti ~
BtnNuevo Ffecha BROWSE-3 BROWSE-4 BtnAnte BtnCliente BtnCliente-2 BtnEmp ~
FEmp FVar FCantidad FPrecio FBtCj BUTTON-50 BUTTON-51 BUTTON-52 BtnCEFA ~
RADIO-SET-3 BUTTON-47 BUTTON-48 BUTTON-49 BUTTON-71 BtnListo Ftara Fbrut ~
BUTTON-44 BUTTON-45 BUTTON-46 BtnEntrer BtnTara-2 BUTTON-53 BUTTON-54 ~
FTotal FEfectivo TOGGLE-1 FPago BtnGuardar BtnCajon RADIO-SET-1 RECT-10 ~
RECT-4 RECT-5 RECT-7 
&Scoped-Define DISPLAYED-OBJECTS Farti Ffecha FEmp FVar FCantidad FPrecio ~
FBtCj RADIO-SET-3 Ftara Fbrut FTotal FEfectivo TOGGLE-1 FPago FCambio ~
RADIO-SET-1 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME


/* ************************  Function Prototypes ********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION-FORWARD ValidaCantidad C-Win 
FUNCTION ValidaCantidad RETURNS LOGICAL
  ( /* parameter-definitions */ )  FORWARD.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of handles for OCX Containers                            */
DEFINE VARIABLE CtrlFrame AS WIDGET-HANDLE NO-UNDO.
DEFINE VARIABLE chCtrlFrame AS COMPONENT-HANDLE NO-UNDO.
DEFINE VARIABLE CtrlFrame-2 AS WIDGET-HANDLE NO-UNDO.
DEFINE VARIABLE chCtrlFrame-2 AS COMPONENT-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnAnte 
     LABEL "Buscar" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnCajon 
     LABEL "Cajón" 
     SIZE 11 BY 2.38.

DEFINE BUTTON BtnCEFA 
     LABEL "CE" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BtnCliente 
     LABEL "Cliente" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnCliente-2 
     LABEL "Nvo. Cli." 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnElimina 
     LABEL "Borrar" 
     SIZE 12 BY 1.43.

DEFINE BUTTON BtnEmp 
     LABEL "Cambiar" 
     SIZE 17 BY 1.67.

DEFINE BUTTON BtnEntrer 
     LABEL "Enter" 
     SIZE 10 BY 4.52
     FONT 6.

DEFINE BUTTON BtnGuardar 
     LABEL "Guardar" 
     SIZE 11 BY 2.38.

DEFINE BUTTON BtnLista 
     LABEL "Pedido" 
     SIZE 11 BY .95.

DEFINE BUTTON BtnListo 
     LABEL "Listo" 
     SIZE 10 BY 4.52.

DEFINE BUTTON BtnModifica 
     LABEL "Modifica" 
     SIZE 13 BY 1.43.

DEFINE BUTTON BtnNuevo 
     LABEL "Nuevo" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 18 BY 1.43.

DEFINE BUTTON BtnTara-2 
     LABEL "Tara" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-44 
     LABEL "1" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-45 
     LABEL "2" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-46 
     LABEL "3" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-47 
     LABEL "4" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-48 
     LABEL "5" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-49 
     LABEL "6" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-50 
     LABEL "7" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-51 
     LABEL "8" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-52 
     LABEL "9" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-53 
     LABEL "0" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BUTTON-54 
     LABEL "." 
     SIZE 10 BY 2.14
     FONT 9.

DEFINE BUTTON BUTTON-71 
     LABEL "<<" 
     SIZE 10 BY 2.14
     FONT 9.

DEFINE VARIABLE Farti AS INTEGER FORMAT "->,>>>,>>9":U INITIAL 0 
     LABEL "Articulos" 
     VIEW-AS FILL-IN 
     SIZE 10 BY 1 NO-UNDO.

DEFINE VARIABLE Fbrut AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 9 BY 1 NO-UNDO.

DEFINE VARIABLE FBtCj AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FCambio AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 23 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FCantidad AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FEfectivo AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 23 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FEmp AS CHARACTER FORMAT "X(256)":U 
     LABEL "Entrego" 
     VIEW-AS FILL-IN 
     SIZE 42 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE Ffecha AS DATE FORMAT "99/99/99":U 
     VIEW-AS FILL-IN 
     SIZE 16 BY .95
     FONT 6 NO-UNDO.

DEFINE VARIABLE FPago AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 23 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FPrecio AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 16 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE Ftara AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 10 BY 1 NO-UNDO.

DEFINE VARIABLE FTotal AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 23 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FVar AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 42 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE RADIO-SET-1 AS INTEGER 
     VIEW-AS RADIO-SET HORIZONTAL
     RADIO-BUTTONS 
          "0", 1,
"1", 2,
"2", 3
     SIZE 24 BY 1.19 NO-UNDO.

DEFINE VARIABLE RADIO-SET-3 AS INTEGER 
     VIEW-AS RADIO-SET HORIZONTAL
     RADIO-BUTTONS 
          "SI", 1,
"NO", 2
     SIZE 15 BY .71 NO-UNDO.

DEFINE RECTANGLE RECT-10
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 121 BY 2.67.

DEFINE RECTANGLE RECT-4
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 12 BY 4.29.

DEFINE RECTANGLE RECT-5
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 121 BY 8.1.

DEFINE RECTANGLE RECT-7
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 71 BY 6.91.

DEFINE VARIABLE TOGGLE-1 AS LOGICAL INITIAL no 
     LABEL "Credito" 
     VIEW-AS TOGGLE-BOX
     SIZE 13.4 BY 1.29 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-3 FOR 
      TmpTic SCROLLING.

DEFINE QUERY BROWSE-4 FOR 
      TmpDetTic SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-3 C-Win _STRUCTURED
  QUERY BROWSE-3 NO-LOCK DISPLAY
      TmpTic.folioTicket COLUMN-LABEL "Ticket" FORMAT "->,>>>,>>9":U
            WIDTH 10.2
      TmpTic.NomCli COLUMN-LABEL "Cliente"
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 71 BY 8.57
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-4 C-Win _STRUCTURED
  QUERY BROWSE-4 NO-LOCK DISPLAY
      TmpDetTic.BTCJ FORMAT "->,>>>,>>9.99":U WIDTH 14.2
      TmpDetTic.Cantidad FORMAT "->,>>>,>>9.999":U
      TmpDetTic.Arti COLUMN-LABEL "Articulo" WIDTH 50.2
      TmpDetTic.Precio FORMAT "->>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 106 BY 8.33
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BtnSalir AT ROW 1.24 COL 106
     BtnModifica AT ROW 1.24 COL 165
     BtnElimina AT ROW 1.24 COL 181
     Farti AT ROW 1.52 COL 147 COLON-ALIGNED
     BtnNuevo AT ROW 1.71 COL 4
     Ffecha AT ROW 1.71 COL 65 COLON-ALIGNED NO-LABEL
     BROWSE-3 AT ROW 2.91 COL 16
     BROWSE-4 AT ROW 2.91 COL 88
     BtnAnte AT ROW 4.1 COL 4
     BtnCliente AT ROW 6.71 COL 4
     BtnCliente-2 AT ROW 9.33 COL 4
     BtnEmp AT ROW 11.71 COL 66
     FEmp AT ROW 11.95 COL 17 COLON-ALIGNED
     FVar AT ROW 12.19 COL 93 COLON-ALIGNED NO-LABEL
     FCantidad AT ROW 12.19 COL 139.2 COLON-ALIGNED NO-LABEL
     FPrecio AT ROW 12.19 COL 160 COLON-ALIGNED NO-LABEL
     FBtCj AT ROW 12.19 COL 177 COLON-ALIGNED NO-LABEL
     BUTTON-50 AT ROW 13.86 COL 129
     BUTTON-51 AT ROW 13.86 COL 140
     BUTTON-52 AT ROW 13.86 COL 151
     BtnCEFA AT ROW 13.86 COL 163
     RADIO-SET-3 AT ROW 14.33 COL 178 NO-LABEL
     BUTTON-47 AT ROW 16.24 COL 129
     BUTTON-48 AT ROW 16.24 COL 140
     BUTTON-49 AT ROW 16.24 COL 151
     BUTTON-71 AT ROW 16.24 COL 163
     BtnListo AT ROW 16.24 COL 174
     Ftara AT ROW 16.24 COL 184 COLON-ALIGNED NO-LABEL
     Fbrut AT ROW 18.14 COL 184 COLON-ALIGNED NO-LABEL
     BUTTON-44 AT ROW 18.62 COL 129
     BUTTON-45 AT ROW 18.62 COL 140
     BUTTON-46 AT ROW 18.62 COL 151
     BtnEntrer AT ROW 18.62 COL 163
     BtnTara-2 AT ROW 19.81 COL 186
     BUTTON-53 AT ROW 21 COL 129
     BUTTON-54 AT ROW 21 COL 151
     FTotal AT ROW 24.1 COL 144 COLON-ALIGNED NO-LABEL
     FEfectivo AT ROW 24.1 COL 168 COLON-ALIGNED NO-LABEL
     TOGGLE-1 AT ROW 25.52 COL 130
     FPago AT ROW 25.52 COL 144 COLON-ALIGNED NO-LABEL
     FCambio AT ROW 25.52 COL 168 COLON-ALIGNED NO-LABEL
     BtnLista AT ROW 26.95 COL 184
     BtnGuardar AT ROW 27.43 COL 131
     BtnCajon AT ROW 27.43 COL 147
     RADIO-SET-1 AT ROW 28.86 COL 169 NO-LABEL
     RECT-10 AT ROW 13.57 COL 3
     RECT-4 AT ROW 15.29 COL 185
     RECT-5 AT ROW 16.48 COL 3
     RECT-7 AT ROW 23.38 COL 125
     "Total:" VIEW-AS TEXT
          SIZE 11 BY 1.19 AT ROW 24.33 COL 130
          FONT 9
     "Fecha:" VIEW-AS TEXT
          SIZE 10 BY .71 AT ROW 1 COL 67
          FONT 6
     "Lee Bascula" VIEW-AS TEXT
          SIZE 15 BY .62 AT ROW 13.62 COL 178
     "Copias" VIEW-AS TEXT
          SIZE 9 BY .62 AT ROW 28.14 COL 169
          FONT 0
     "Kilos" VIEW-AS TEXT
          SIZE 6 BY .62 AT ROW 11.48 COL 141.2
          FONT 6
     "Bt / Cj" VIEW-AS TEXT
          SIZE 10 BY .62 AT ROW 11.48 COL 179
          FONT 6
     "Precio" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 11.48 COL 162
          FONT 6
     "Variedad:" VIEW-AS TEXT
          SIZE 11 BY .62 AT ROW 12.43 COL 84
          FONT 6
     "Bruto" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 17.43 COL 186
     "Tara" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 15.52 COL 186
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 212 BY 30.86
         FONT 6.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpDetTic T "?" NO-UNDO base DetTicket
      ADDITIONAL-FIELDS:
          FIELD Arti AS CHARACTER FORMAT "X(50)"
          FIELD AntCant AS DECIMAL
      END-FIELDS.
      TABLE: TmpTic T "?" NO-UNDO base Ticket
      ADDITIONAL-FIELDS:
          FIELD NomCli LIKE Cliente.Nombre
          FIELD modif AS INTEGER
          FIELD AntTot AS DECIMAL
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Ventas"
         COLUMN             = 5.8
         ROW                = 1.48
         HEIGHT             = 29.95
         WIDTH              = 196.8
         MAX-HEIGHT         = 35.14
         MAX-WIDTH          = 256
         VIRTUAL-HEIGHT     = 35.14
         VIRTUAL-WIDTH      = 256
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
/* BROWSE-TAB BROWSE-3 Ffecha DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-4 BROWSE-3 DEFAULT-FRAME */
/* SETTINGS FOR BUTTON BtnLista IN FRAME DEFAULT-FRAME
   NO-ENABLE                                                            */
ASSIGN 
       BtnLista:HIDDEN IN FRAME DEFAULT-FRAME           = TRUE.

ASSIGN 
       Farti:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       Fbrut:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN FCambio IN FRAME DEFAULT-FRAME
   NO-ENABLE                                                            */
ASSIGN 
       FEmp:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       Ffecha:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FTotal:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-3
/* Query rebuild information for BROWSE BROWSE-3
     _TblList          = "Temp-Tables.TmpTic"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > Temp-Tables.TmpTic.folioTicket
"TmpTic.folioTicket" "Ticket" ? "integer" ? ? ? ? ? ? no ? no no "10.2" yes no no "U" "" ""
     _FldNameList[2]   > "_<CALC>"
"TmpTic.NomCli" "Cliente" ? ? ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-3 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-4
/* Query rebuild information for BROWSE BROWSE-4
     _TblList          = "Temp-Tables.TmpDetTic"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "Temp-Tables.TmpDetTic.IdTicket = TmpTic.IdTicket"
     _FldNameList[1]   > Temp-Tables.TmpDetTic.BTCJ
"TmpDetTic.BTCJ" ? ? "decimal" ? ? ? ? ? ? no ? no no "14.2" yes no no "U" "" ""
     _FldNameList[2]   = Temp-Tables.TmpDetTic.Cantidad
     _FldNameList[3]   > "_<CALC>"
"TmpDetTic.Arti" "Articulo" ? ? ? ? ? ? ? ? no ? no no "50.2" yes no no "U" "" ""
     _FldNameList[4]   = Temp-Tables.TmpDetTic.Precio
     _Query            is OPENED
*/  /* BROWSE BROWSE-4 */
&ANALYZE-RESUME

 


/* **********************  Create OCX Containers  ********************** */

&ANALYZE-SUSPEND _CREATE-DYNAMIC

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN

CREATE CONTROL-FRAME CtrlFrame ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 25.05
       COLUMN          = 116
       HEIGHT          = 1.67
       WIDTH           = 7
       HIDDEN          = yes
       SENSITIVE       = yes.

CREATE CONTROL-FRAME CtrlFrame-2 ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 26.95
       COLUMN          = 116
       HEIGHT          = 1.91
       WIDTH           = 8
       HIDDEN          = yes
       SENSITIVE       = yes.
      CtrlFrame:NAME = "CtrlFrame":U .
/* CtrlFrame OCXINFO:CREATE-CONTROL from: {648A5600-2C6E-101B-82B6-000000000014} type: MSComm */
      CtrlFrame-2:NAME = "CtrlFrame-2":U .
/* CtrlFrame-2 OCXINFO:CREATE-CONTROL from: {F0B88A90-F5DA-11CF-B545-0020AF6ED35A} type: PSTimer */
      CtrlFrame:MOVE-AFTER(FEfectivo:HANDLE IN FRAME DEFAULT-FRAME).
      CtrlFrame-2:MOVE-AFTER(FCambio:HANDLE IN FRAME DEFAULT-FRAME).

&ENDIF

&ANALYZE-RESUME /* End of _CREATE-DYNAMIC */


/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Ventas */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Ventas */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-3
&Scoped-define SELF-NAME BROWSE-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-3 C-Win
ON MOUSE-SELECT-CLICK OF BROWSE-3 IN FRAME DEFAULT-FRAME
DO:
    IF TmpTic.IdCliente <> 1 THEN DO: 
        ENABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
        DISPLAY 0 @ FPago WITH FRAME DEFAULT-FRAME.
    END.
    ELSE DO:
        DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
        DISPLAY 0 @ FPago WITH FRAME DEFAULT-FRAME.
    END.
    RUN Calc.
    {&OPEN-QUERY-BROWSE-4}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-3 C-Win
ON VALUE-CHANGED OF BROWSE-3 IN FRAME DEFAULT-FRAME
DO:
    IF TmpTic.IdCliente <> 1 THEN DO:
        ENABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
        DISPLAY 0 @ FPago WITH FRAME DEFAULT-FRAME.
    END.
    ELSE DO:
        DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
        DISPLAY 0 @ FPago WITH FRAME DEFAULT-FRAME.
    END.
    RUN Calc.
    {&OPEN-QUERY-BROWSE-4}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-4
&Scoped-define SELF-NAME BROWSE-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-4 C-Win
ON MOUSE-SELECT-CLICK OF BROWSE-4 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT TmpDetTic NO-ERROR.
    IF AVAILABLE TmpDetTic THEN DO:
        IF TmpDetTic.Tara <> 0 THEN
            DISPLAY TmpDetTic.Tara @ Ftara 
                (TmpDetTic.Tara + TmpDetTic.Cantidad) @ Fbrut WITH FRAME DEFAULT-FRAME.
        ELSE 
            DISPLAY 0 @ Ftara 
                0 @ Fbrut WITH FRAME DEFAULT-FRAME.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-4 C-Win
ON MOUSE-SELECT-DBLCLICK OF BROWSE-4 IN FRAME DEFAULT-FRAME
DO:
    BROWSE-4:MOVE-TO-TOP().
    CASE iBrotam:
        WHEN 0 THEN DO:
            BROWSE-4:HEIGHT = 25.
            iBrotam = 1.
        END.
        WHEN 1 THEN DO:
            BROWSE-4:HEIGHT = 8.33.
            iBrotam = 0.
        END.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-4 C-Win
ON VALUE-CHANGED OF BROWSE-4 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT TmpDetTic NO-ERROR.
    IF AVAILABLE TmpDetTic THEN DO:
        IF TmpDetTic.Tara <> 0 THEN
            DISPLAY TmpDetTic.Tara @ Ftara 
                (TmpDetTic.Tara + TmpDetTic.Cantidad) @ Fbrut WITH FRAME DEFAULT-FRAME.
        ELSE 
            DISPLAY 0 @ Ftara 
                0 @ Fbrut WITH FRAME DEFAULT-FRAME.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnAnte
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAnte C-Win
ON CHOOSE OF BtnAnte IN FRAME DEFAULT-FRAME /* Buscar */
DO:
    DEFINE VARIABLE trec AS RECID      NO-UNDO.
    
    trec = RECID(TmpTic).
    iTic = 0.
    RUN DialTic.w.
    FIND FIRST Ticket WHERE Ticket.IdTicket = iTic NO-LOCK NO-ERROR.
    IF AVAILABLE Ticket THEN DO:
        CREATE TmpTic.
        ASSIGN TmpTic.IdTicket = Ticket.IdTicket
            TmpTic.folioTicket = Ticket.folioTicket
            TmpTic.Fecha = Ticket.Fecha
            TmpTic.Efectivo = Ticket.Efectivo 
            TmpTic.Pago = Ticket.Pago
            TmpTic.modif = 1.
        
        trec = RECID(TmpTic).
        FIND FIRST Cliente WHERE Cliente.IdCliente = Ticket.IdCliente NO-LOCK.
        UPDATE TmpTic.IdCliente = Cliente.IdCliente.
        IF Cliente.Nombre = "" THEN 
            UPDATE TmpTic.NomCli = Cliente.Apodo.
        ELSE DO:
            IF Cliente.Apodo = "" THEN 
                UPDATE TmpTic.NomCli = Cliente.Nombre.
            ELSE 
                UPDATE TmpTic.NomCli = Cliente.Nombre + " '" + Cliente.Apodo + "'".
        END.
        FOR EACH DetTicket WHERE DetTicket.IdTicket = Ticket.IdTicket NO-LOCK:
            FIND FIRST Inventario WHERE Inventario.IdLote = DetTicket.IdLote NO-LOCK NO-ERROR.
            IF AVAILABLE Inventario THEN DO:
                FIND FIRST Articulo WHERE Articulo.IdArticulo = Inventario.IdArticulo NO-LOCK.
                CREATE TmpDetTic.
                ASSIGN TmpDetTic.Cantidad = DetTicket.Cantidad
                    TmpDetTic.AntCant = DetTicket.Cantidad
                    TmpDetTic.BTCJ = DetTicket.BTCJ
                    TmpDetTic.IdTicket = DetTicket.IdTicket
                    TmpDetTic.Tara = DetTicket.Tara
                    TmpDetTic.Arti = Articulo.Nombre + " " + Inventario.Variedad
                    TmpDetTic.IdArticulo = DetTicket.IdArticulo
                    TmpDetTic.IdLote = DetTicket.IdLote
                    TmpDetTic.Precio = DetTicket.Precio.

                /*RUN AfectaKardex.p (articulo, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
                RUN AfectaKardex.p (TmpDetTic.IdLote, TmpDetTic.Cantidad, TODAY, 2, TmpTic.IdCliente, STRING(TmpDetTic.IdTicket), TmpDetTic.Precio, 0).
            END.
        END.
        FIND FIRST Cxc WHERE Cxc.Referencia = STRING(Ticket.IdTicket) NO-LOCK NO-ERROR. 
        IF AVAILABLE Cxc THEN DO:
            TOGGLE-1 = TRUE.
            DISPLAY TOGGLE-1 WITH FRAME {&FRAME-NAME}.
            APPLY "VALUE-CHANGED" TO TOGGLE-1 IN FRAME {&FRAME-NAME}.
            IF Ticket.Credito = 0 THEN
                DISPLAY Ticket.Efectivo @ FEfectivo WITH FRAME {&FRAME-NAME}.
            ELSE
                DISPLAY Ticket.Pago @ FEfectivo WITH FRAME {&FRAME-NAME}.
        END.
            
    END.
    {&OPEN-QUERY-BROWSE-3}
    REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
    RELEASE DetTicket.
    RELEASE Ticket.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCajon
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCajon C-Win
ON CHOOSE OF BtnCajon IN FRAME DEFAULT-FRAME /* Cajón */
DO:
    OUTPUT TO PRINTER.
    PUT CONTROL  CHR(27) + CHR(112) + CHR(48) + CHR(55) + CHR(121).
    OUTPUT CLOSE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCEFA
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCEFA C-Win
ON CHOOSE OF BtnCEFA IN FRAME DEFAULT-FRAME /* CE */
DO:
    cAgreg = "".
    CASE iAcampo:
        WHEN 1 THEN DO:
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME DEFAULT-FRAME. 
            Dtara = 0.
            DISPLAY Dtara @ Fbrut WITH FRAME DEFAULT-FRAME.
        END.
        WHEN 2 THEN
            DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME DEFAULT-FRAME.
        WHEN 3 THEN
            DISPLAY DECIMAL(cAgreg) @ FBtCj WITH FRAME DEFAULT-FRAME.
        WHEN 4 THEN
            DISPLAY DECIMAL(cAgreg) @ FPago WITH FRAME DEFAULT-FRAME.
        WHEN 5 THEN DO:
            DISPLAY DECIMAL(cAgreg) @ FEfectivo WITH FRAME DEFAULT-FRAME.
            APPLY "VALUE-CHANGED" TO FEfectivo IN FRAME {&FRAME-NAME}.
        END.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCliente
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCliente C-Win
ON CHOOSE OF BtnCliente IN FRAME DEFAULT-FRAME /* Cliente */
DO:
    DEFINE VARIABLE trec AS RECID      NO-UNDO.
    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        trec = RECID(TmpTic).
        iCli = 0.
        RUN DialCli.w.
        FIND FIRST Cliente WHERE Cliente.IdCliente = iCli NO-LOCK NO-ERROR.
        IF AVAILABLE Cliente THEN DO:
            UPDATE TmpTic.IdCliente = Cliente.IdCliente.
            IF Cliente.Nombre = "" THEN 
                UPDATE TmpTic.NomCli = Cliente.Apodo.
            ELSE DO:
                IF Cliente.Apodo = "" THEN 
                    UPDATE TmpTic.NomCli = Cliente.Nombre.
                ELSE 
                    UPDATE TmpTic.NomCli = Cliente.Nombre + " '" + Cliente.Apodo + "'".
            END.
            ENABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
        END.
        {&OPEN-QUERY-BROWSE-3}
        REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCliente-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCliente-2 C-Win
ON CHOOSE OF BtnCliente-2 IN FRAME DEFAULT-FRAME /* Nvo. Cli. */
DO:
    DEFINE VARIABLE trec AS RECID      NO-UNDO.
    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        trec = RECID(TmpTic).
        iCli = 0.
        RUN CClientes2.w.
        FIND FIRST Cliente WHERE Cliente.IdCliente = iCli NO-LOCK NO-ERROR.
        IF AVAILABLE Cliente THEN DO:
            UPDATE TmpTic.IdCliente = Cliente.IdCliente.
            IF Cliente.Nombre = "" THEN 
                UPDATE TmpTic.NomCli = Cliente.Apodo.
            ELSE DO:
                IF Cliente.Apodo = "" THEN 
                    UPDATE TmpTic.NomCli = Cliente.Nombre.
                ELSE 
                    UPDATE TmpTic.NomCli = Cliente.Nombre + " '" + Cliente.Apodo + "'".
            END.
                
        END.
        {&OPEN-QUERY-BROWSE-3}
        REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnElimina
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnElimina C-Win
ON CHOOSE OF BtnElimina IN FRAME DEFAULT-FRAME /* Borrar */
DO:
    FIND CURRENT TmpDetTic NO-ERROR.
    IF AVAILABLE TmpDetTic THEN DO:
        DELETE TmpDetTic.

        {&OPEN-QUERY-BROWSE-4}
        RUN Calc.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnEmp
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnEmp C-Win
ON CHOOSE OF BtnEmp IN FRAME DEFAULT-FRAME /* Cambiar */
DO:
    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        iEmple = 0.
        RUN DialEmp.w.
        FIND FIRST empleado WHERE empleado.IdEmple = iEmple NO-LOCK NO-ERROR.
        IF AVAILABLE empleado THEN DO:
            UPDATE TmpTic.IdEmple = empleado.IdEmple.
            DISPLAY empleado.Nombre @ FEmp WITH FRAME DEFAULT-FRAME.
        END.
    END.  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnEntrer
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnEntrer C-Win
ON CHOOSE OF BtnEntrer IN FRAME DEFAULT-FRAME /* Enter */
DO:
    DEFINE VARIABLE dResulta AS DECIMAL    NO-UNDO.
    DEFINE VARIABLE trec AS RECID      NO-UNDO.

    CASE iAcampo:
        WHEN 1 THEN DO:
            IF dTara <> 0 THEN DO:
                dResulta = dTara - DECIMA(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
                DISPLAY (DECIMA(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME)) @ Ftara WITH FRAME DEFAULT-FRAME.
                DISPLAY dResulta @ FCantidad WITH FRAME DEFAULT-FRAME.
            END.
            IF ValidaCantidad() = FALSE THEN DO:
                MESSAGE "No hay Existencias suficientes"
                    VIEW-AS ALERT-BOX INFO BUTTONS OK.
                RETURN NO-APPLY.
            END.
            APPLY "MOUSE-SELECT-CLICK" TO FPrecio IN FRAME DEFAULT-FRAME.
            APPLY "ENTRY" TO FPrecio IN FRAME DEFAULT-FRAME.
            RETURN NO-APPLY.
        END.
        WHEN 2 THEN DO:
            APPLY "MOUSE-SELECT-CLICK" TO FBtCj IN FRAME DEFAULT-FRAME.
            APPLY "ENTRY" TO FBtCj IN FRAME DEFAULT-FRAME.
            RETURN NO-APPLY.
        END.
        WHEN 3 THEN DO:
            IF iModif = 1 THEN DO:
                FIND CURRENT TmpDetTic NO-ERROR.
                IF AVAILABLE TmpDetTic THEN DO:
                    trec = RECID(TmpDetTic).
                    UPDATE TmpDetTic.Cantidad  = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                        TmpDetTic.BTCJ  = DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                        TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
                END.
            
                ilot = 0.
                dTara = 0.
                cAgreg = "".
                DISPLAY "" @ FVar
                    0 @ FCantidad 0 @ Ftara 0 @ Fbrut
                    0 @ FBtCj
                    0 @ FPrecio WITH FRAME DEFAULT-FRAME.
                iModif = 0.
                {&OPEN-QUERY-BROWSE-4}
                REPOSITION BROWSE-4 TO RECID trec NO-ERROR.
                RUN Calc. 
            END.
            ELSE DO:
                APPLY "CHOOSE" TO BtnListo IN FRAME DEFAULT-FRAME.
                RETURN NO-APPLY.
            END.
        END.

    END CASE.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    ASSIGN RADIO-SET-1.
    DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE iReg AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iTmp AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iTic AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iSal AS DECIMAL    NO-UNDO.

    DEFINE VARIABLE lPag AS LOGICAL    NO-UNDO.
    DEFINE VARIABLE iPaga AS INTEGER    NO-UNDO.

    hora = STRING(TIME,"HH:MM").
    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO: /* verifica que haya un ticket */ 
        IF TmpTic.modif = 0 THEN DO: /* si el ticket es nuevo */
            iReg = 0.
            FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket: /* verifica que el ticket tenga registros */
                iReg = iReg + 1.
            END.
            IF iReg = 0 THEN
                RETURN NO-APPLY. /* si el ticket no tiene sale */
            ELSE DO: /* comienza a grabar ticket nuevo */
                RUN ObtenSiguiente.p (INPUT "Ticket", OUTPUT sigue).
                RUN octd.p (INPUT giCajon, OUTPUT SigDia).
                CREATE Ticket.
                ASSIGN Ticket.IdTicket  = sigue
                    Ticket.folioTicket = sigdia + 1
                    Ticket.Fecha = DATE(Ffecha:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                    Ticket.Hora = TIME
                    Ticket.IdCliente = TmpTic.IdCliente
                    Ticket.IVA = 0
                    Ticket.IdEmple = iEmple
                    Ticket.TOTAL = DECIMAL(FTotal:SCREEN-VALUE)
                    Ticket.Copia = 0
                    Ticket.IdCajon = giCajon
                    Ticket.Stat = 1.
        
                RUN IncrementaSiguiente.p (INPUT "Ticket").
            
                FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket NO-LOCK: /* graba detalle ticket nuevo */
                    CREATE DetTicket.
                    ASSIGN DetTicket.IdTicket = Ticket.IdTicket
                        DetTicket.BTCJ = TmpDetTic.BTCJ
                        DetTicket.IdArticulo = TmpDetTic.IdArticulo
                        DetTicket.Tara = TmpDetTic.Tara
                        DetTicket.IdLote = TmpDetTic.IdLote
                        DetTicket.Cantidad = TmpDetTic.Cantidad
                        DetTicket.Precio = TmpDetTic.Precio.
                    DELETE TmpdetTic.

                    /*RUN AfectaKardex.p (articulo, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
                    RUN AfectaKardex.p (DetTicket.IdLote, DetTicket.Cantidad, TODAY, 50, Ticket.IdCliente, STRING(DetTicket.IdTicket), DetTicket.Precio, 0).

                END.
                
                IF LOGICAL(TOGGLE-1:SCREEN-VALUE IN FRAME DEFAULT-FRAME) THEN DO:
                    UPDATE Ticket.Credito = 1
                        Ticket.Pago = DECIMAL(FEfectivo:SCREEN-VALUE).
                    iSal = Ticket.Total - Ticket.Pago.
                    Run RegistraCxc.p (Ticket.IdCliente, TODAY, Ticket.Fecha, Ticket.IdTicket, iSal, 1, "Venta"). /* Run RegistraCxc.p */
                    IF Ticket.Pago <> 0 THEN
                        RUN InsCaja.p (INPUT Ticket.Pago, string(Ticket.IdTicket), Ticket.Fecha, Ticket.Hora, giCajon, 1).
                    lPag = TRUE.
                    iPaga = Ticket.IdTicket.
                    /*CASE INTEGER(RADIO-SET-1:SCREEN-VALUE):
                        WHEN 1 THEN
                            RUN Imprime3 (Ticket.IdTicket).
                        WHEN 2 THEN DO:
                            RUN Imprime3 (Ticket.IdTicket).
                            RUN Imprime3 (Ticket.IdTicket).
                        END.
                    END CASE.*/

                END.
                ELSE DO:
                    IF DECIMAL(FEfectivo:SCREEN-VALUE) = 0 THEN
                        UPDATE Ticket.Efectivo = DECIMAL(FTotal:SCREEN-VALUE).
                    ELSE
                        UPDATE Ticket.Efectivo = DECIMAL(FEfectivo:SCREEN-VALUE).

                    /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
                    RUN InsCaja.p (INPUT Ticket.Total, string(Ticket.IdTicket), Ticket.Fecha, Ticket.Hora, giCajon, 1).
                END.
                iTic = Ticket.IdTicket.
                /*CASE INTEGER(RADIO-SET-1:SCREEN-VALUE):
                    WHEN 1 THEN 
                        RUN Imprime1 (Ticket.IdTicket).
                    WHEN 2 THEN DO:
                        RUN Imprime1 (Ticket.IdTicket).
                        RUN Imprime1 (Ticket.IdTicket).
                    END.
                END CASE.*/
                
            END. /* terminan de Grabar ticket nuevo */
        END. /* if TmpTic.modif */
        ELSE DO: /* comienza a grabar ticket modificado */
            FIND FIRST Ticket WHERE Ticket.IdTicket = TmpTic.IdTicket SHARE-LOCK NO-ERROR.
            IF AVAILABLE Ticket THEN DO:
                UPDATE Ticket.Fecha = TmpTic.Fecha
                    Ticket.Hora = TIME
                    Ticket.IdCliente = TmpTic.IdCliente
                    Ticket.Stat = 1
                    Ticket.TOTAL = DECIMAL(FTotal:SCREEN-VALUE).
                
                FOR EACH DetTicket WHERE DetTicket.IdTicket = Ticket.IdTicket SHARE-LOCK: /* borra los registros del tic anterior */
                    DELETE DetTicket.
                END.

                FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket NO-LOCK:
                    CREATE DetTicket.
                    ASSIGN DetTicket.IdTicket = Ticket.IdTicket
                        DetTicket.IdArticulo = TmpDetTic.IdArticulo
                        DetTicket.IdLote = TmpDetTic.IdLote
                        DetTicket.Cantidad = TmpDetTic.Cantidad
                        DetTicket.BTCJ = TmpDetTic.BTCJ
                        DetTicket.Precio = TmpDetTic.Precio.
                    DELETE TmpdetTic.
                    /*RUN AfectaKardex.p (articulo, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
                    RUN AfectaKardex.p (DetTicket.IdLote, DetTicket.Cantidad, TODAY, 50, Ticket.IdCliente, STRING(DetTicket.IdTicket), DetTicket.Precio, 0).
                END.

                IF LOGICAL(TOGGLE-1:SCREEN-VALUE IN FRAME DEFAULT-FRAME) THEN DO:
                    UPDATE Ticket.Credito = 1
                        Ticket.Pago = DECIMAL(FEfectivo:SCREEN-VALUE).
                    iSal = Ticket.Total - Ticket.Pago.
                    FIND FIRST Cxc WHERE Cxc.Referencia = STRING(Ticket.IdTicket) SHARE-LOCK NO-ERROR.
                    IF AVAILABLE Cxc THEN DO:
                        FOR EACH DetCxc WHERE DetCxc.IdCxc = Cxc.IdCxc SHARE-LOCK:
                            DELETE DetCxc.
                        END.
                        FIND FIRST cliente WHERE Cliente.IdCliente = Cxc.IdCliente SHARE-LOCK.
                        UPDATE Cliente.Saldo = Cliente.Saldo - Cxc.Saldo.
                        DELETE Cxc.
                        FIND FIRST Caja WHERE Caja.Referencia = STRING(Ticket.IdTicket) SHARE-LOCK NO-ERROR.
                        IF AVAILABLE Caja THEN DO:
                            FIND FIRST Cajon WHERE Cajon.IdCajon = giCajon SHARE-LOCK.
                            UPDATE Cajon.Saldo = Cajon.Saldo - Caja.Cantidad.
                            DELETE Caja.
                        
                        END.
                    END.
                    Run RegistraCxc.p (Ticket.IdCliente, TODAY, Ticket.Fecha, Ticket.IdTicket, iSal, 1, "Venta").
                    IF Ticket.Pago <> 0 THEN
                        RUN InsCaja.p (INPUT Ticket.Pago, string(Ticket.IdTicket), Ticket.Fecha, Ticket.Hora, giCajon, 1).
                    lPag = TRUE.
                    iPaga = Ticket.IdTicket.
                    /*CASE INTEGER(RADIO-SET-1:SCREEN-VALUE):
                        WHEN 1 THEN
                            RUN Imprime3 (Ticket.IdTicket).
                        WHEN 2 THEN DO:
                            RUN Imprime3 (Ticket.IdTicket).
                            RUN Imprime3 (Ticket.IdTicket).
                        END.
                    END CASE.*/
                END.
                ELSE DO:
                    IF DECIMAL(FEfectivo:SCREEN-VALUE) = 0 THEN
                        UPDATE Ticket.Efectivo = DECIMAL(FTotal:SCREEN-VALUE).
                    ELSE
                        UPDATE Ticket.Efectivo = DECIMAL(FEfectivo:SCREEN-VALUE).
                    FIND FIRST Caja WHERE Caja.Referencia = STRING(Ticket.IdTicket) SHARE-LOCK NO-ERROR.
                    IF AVAILABLE Caja THEN DO:
                        FIND FIRST Cajon WHERE Cajon.IdCajon = giCajon SHARE-LOCK NO-ERROR.
                        UPDATE Cajon.Saldo = Cajon.Saldo - Caja.Cantidad.
                        DELETE Caja.
                    END.
                    /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
                    RUN InsCaja.p (INPUT Ticket.Total, string(Ticket.IdTicket), Ticket.Fecha, Ticket.Hora, giCajon, 1).
                END.
                iTic = Ticket.IdTicket.
            END. /* termina de guardar ticket modificado */

            RELEASE Ticket.
            /*CASE INTEGER(RADIO-SET-1:SCREEN-VALUE):
                WHEN 1 THEN
                    RUN Imprime1 (iTic).
                WHEN 2 THEN DO:
                    RUN Imprime1 (iTic).
                    RUN Imprime1 (iTic).
                END.
            END CASE.*/
        END. /* else TmpTic.modif */
    END. /* if available TmpTic*/

    /* impresion */        
    IF lPag = TRUE THEN 
        RUN Imprime3 (iPaga).
    RUN Imprime1 (iTic). 
    /* copias */
    IF RADIO-SET-1 = 2 THEN DO:
        IF lPag = TRUE THEN
            RUN Imprime3 (iPaga).
        RUN Imprime1 (iTic). 
    END.
    IF RADIO-SET-1 = 3 THEN DO:
        IF lPag = TRUE THEN DO:
            RUN Imprime3 (iPaga).
            RUN Imprime3 (iPaga).
        END.
        RUN Imprime1 (iTic). 
        RUN Imprime1 (iTic). 
    END.
    APPLY "CHOOSE" TO BtnCajon IN FRAME {&FRAME-NAME}.

    DELETE Tmptic.
    iEmple = 0.
    iTmp = 0.
    FOR EACH TmpTic NO-LOCK:
        iTmp = iTmp + 1.
    END.
    IF iTmp = 0 THEN
        APPLY "CHOOSE" TO BtnNuevo IN FRAME {&FRAME-NAME}.
    TOGGLE-1 = FALSE.
    RADIO-SET-1 = 1.
    DISPLAY TOGGLE-1 
        RADIO-SET-1 
        TODAY @ Ffecha WITH FRAME DEFAULT-FRAME.
    DISABLE TOGGLE-1 WITH FRAME {&FRAME-NAME}.
    DISPLAY 0 @ FPago WITH FRAME DEFAULT-FRAME.
    cAgreg = "".
    {&OPEN-QUERY-BROWSE-3}
    {&OPEN-QUERY-BROWSE-4}
    RUN calc.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnLista
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnLista C-Win
ON CHOOSE OF BtnLista IN FRAME DEFAULT-FRAME /* Pedido */
DO:
    DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE iReg AS INTEGER    NO-UNDO.

    hora = STRING(TIME,"HH:MM").
    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO: /* verifica que haya un ticket */ 
        iReg = 0.
        FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket: /* verifica que el ticket tenga registros */
            iReg = iReg + 1.
        END.
        IF iReg = 0 THEN
            RETURN NO-APPLY. /* si el ticket no tiene sale */
        ELSE DO: /* comienza a grabar ticket nuevo */
            RUN ObtenSiguiente.p (INPUT "Ticket", OUTPUT sigue).
            RUN octd.p (INPUT giCajon, OUTPUT SigDia).
            CREATE Ticket.
            ASSIGN Ticket.IdTicket  = sigue
                Ticket.folioTicket = sigdia + 1
                Ticket.Fecha = DATE(Ffecha:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                Ticket.Hora = TIME
                Ticket.IdCliente = TmpTic.IdCliente
                Ticket.IVA = 0
                Ticket.TOTAL = DECIMAL(FTotal:SCREEN-VALUE)
                Ticket.Copia = 0
                Ticket.Stat = 1.
    
            RUN IncrementaSiguiente.p (INPUT "Ticket").
            
            FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket NO-LOCK: /* graba detalle ticket nuevo */
                CREATE DetTicket.
                ASSIGN DetTicket.IdTicket = Ticket.IdTicket
                    DetTicket.IdArticulo = TmpDetTic.IdArticulo
                    DetTicket.IdLote = TmpDetTic.IdLote
                    DetTicket.Cantidad = TmpDetTic.Cantidad
                    DetTicket.BTCJ = TmpDetTic.BTCJ
                    DetTicket.Precio = TmpDetTic.Precio.
                UPDATE TmpDetTic.IdTicket = DetTicket.IdTicket.
            END.

            UPDATE TmpTic.IdTicket = Ticket.IdTicket
                TmpTic.folioTicket = Ticket.folioTicket.
            
            RUN Imprime2 (Ticket.IdTicket).
    
            {&OPEN-QUERY-BROWSE-3}
            {&OPEN-QUERY-BROWSE-4}
            RUN calc.
        END. /* terminan de Grabar ticket nuevo */
    END. /* if available  */
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnListo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnListo C-Win
ON CHOOSE OF BtnListo IN FRAME DEFAULT-FRAME /* Listo */
DO:
   DEFINE VARIABLE trec AS RECID      NO-UNDO.
    IF iModif = 1 THEN DO:
        FIND CURRENT TmpDetTic NO-ERROR.
        IF AVAILABLE TmpDetTic THEN DO:
            trec = RECID(TmpDetTic).
            UPDATE TmpDetTic.Cantidad  = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                TmpDetTic.BTCJ  = DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
            IF dTara <> 0 THEN
                UPDATE TmpDetTic.Tara = dTara - TmpDetTic.Cantidad.
        END.
    
        ilot = 0.
        dTara = 0.
        cAgreg = "".
        DISPLAY "" @ FVar
            0 @ FCantidad  0 @ Ftara 0 @ Fbrut
            0 @ FBtCj
            0 @ FPrecio WITH FRAME DEFAULT-FRAME.
        iModif = 0.
        {&OPEN-QUERY-BROWSE-4}
        REPOSITION BROWSE-4 TO RECID trec NO-ERROR.
        RUN Calc. 
    END.
    ELSE DO:
        FIND FIRST Inventario WHERE Inventario.IdLote = ilot NO-LOCK NO-ERROR.
        IF AVAILABLE Inventario THEN DO:
            FIND FIRST Articulo WHERE Articulo.IdArticulo = Inventario.IdArticulo NO-LOCK.
            CREATE TmpDetTic.
            ASSIGN TmpDetTic.Cantidad = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                TmpDetTic.BTCJ = DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                TmpDetTic.IdTicket = TmpTic.IdTicket
                TmpDetTic.Arti = Articulo.Nombre + " " + Inventario.Variedad
                TmpDetTic.IdArticulo = Inventario.IdArticulo
                TmpDetTic.IdLote = ilot
                TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
            IF dTara <> 0 THEN
                UPDATE TmpDetTic.Tara = dTara - TmpDetTic.Cantidad.
            trec = RECID(TmpDetTic).
    
        END.
    
        RELEASE Inventario.
        DELETE WIDGET-POOL "Variedad" NO-ERROR.
        ilot = 0.
        dTara = 0.
        cAgreg = "".
        DISPLAY "" @ FVar
            0 @ FCantidad  0 @ Ftara 0 @ Fbrut
            0 @ FBtCj
            0 @ FPrecio WITH FRAME DEFAULT-FRAME.
    
        {&OPEN-QUERY-BROWSE-4}
        REPOSITION BROWSE-4 TO RECID trec NO-ERROR.
        RUN Calc.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnModifica
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnModifica C-Win
ON CHOOSE OF BtnModifica IN FRAME DEFAULT-FRAME /* Modifica */
DO:
    FIND CURRENT TmpDetTic NO-ERROR.
    IF AVAILABLE TmpDetTic THEN DO:
        
        DISPLAY TmpDetTic.Arti @ FVar
            TmpDetTic.BTCJ @ FBtCj
            TmpDetTic.Cantidad @ FCantidad
            TmpDetTic.Precio @ FPrecio WITH FRAME DEFAULT-FRAME.
        IF TmpDetTic.Tara <> 0 THEN DO:
            DISPLAY TmpDetTic.Tara @ Ftara 
                (TmpDetTic.Tara + TmpDetTic.Cantidad) @ Fbrut WITH FRAME DEFAULT-FRAME.
            dTara = TmpDetTic.Tara.
        END.
        ELSE DO:
            DISPLAY 0 @ Ftara 
                0 @ Fbrut WITH FRAME DEFAULT-FRAME.
            dTara = 0.
        END.
        iAcampo = 1.
        iModif = 1.

        RELEASE Inventario.
        DELETE WIDGET-POOL "Variedad" NO-ERROR.
        ilot = 0.
        cAgreg = "".

        APPLY "ENTRY" TO FCantidad IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNuevo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNuevo C-Win
ON CHOOSE OF BtnNuevo IN FRAME DEFAULT-FRAME /* Nuevo */
DO:
    DEFINE VARIABLE trec AS RECID      NO-UNDO.

    IF sigtic = 0 THEN DO:
        RUN octd.p (INPUT giCajon, OUTPUT SigDia).
        IF sigdia = 0 THEN
            sigtic = 1.
        ELSE
            sigtic = sigdia + 1.
    END.
    ELSE DO:
        sigtic = sigtic + 1.
    END.

    CREATE TmpTic.
    ASSIGN TmpTic.IdTicket = sigtic
        TmpTic.folioTicket = sigtic            
        TmpTic.IdCliente = 1.
    trec = RECID(TmpTic).
    FIND FIRST Cliente WHERE Cliente.IdCliente = 1 NO-LOCK.
    UPDATE TmpTic.NomCli = Cliente.Nombre.

    iAcampo = 1.
    {&OPEN-QUERY-BROWSE-3}
    REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
    APPLY "VALUE-CHANGED" TO BROWSE-3 IN FRAME DEFAULT-FRAME.
    {&OPEN-QUERY-BROWSE-4}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir C-Win
ON CHOOSE OF BtnSalir IN FRAME DEFAULT-FRAME /* Salir */
DO:
    MESSAGE "Se borraran los tickes sin guardar" SKIP "¿Desea Salir?"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp THEN DO:
        FOR EACH TmpTic WHERE TmpTic.modif = 1:
            FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket:
                /*RUN AfectaKardex.p (articulo, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
                RUN AfectaKardex.p (TmpDetTic.IdLote, TmpDetTic.Cantidad, TODAY, 50, TmpTic.IdCliente, STRING(TmpDetTic.IdTicket), TmpDetTic.Precio, 0).
            END.
        END.
        APPLY "CLOSE":U TO THIS-PROCEDURE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnTara-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnTara-2 C-Win
ON CHOOSE OF BtnTara-2 IN FRAME DEFAULT-FRAME /* Tara */
DO:
    IF DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME) <> 0 THEN DO:
        Dtara = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
        DISPLAY Dtara @ Fbrut WITH FRAME DEFAULT-FRAME.
        iAcampo = 1.
        cAgreg = "".
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-44
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-44 C-Win
ON CHOOSE OF BUTTON-44 IN FRAME DEFAULT-FRAME /* 1 */
DO:
    RUN EscribeNum ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-45
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-45 C-Win
ON CHOOSE OF BUTTON-45 IN FRAME DEFAULT-FRAME /* 2 */
DO:
    RUN EscribeNum ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-46
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-46 C-Win
ON CHOOSE OF BUTTON-46 IN FRAME DEFAULT-FRAME /* 3 */
DO:
    RUN EscribeNum ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-47
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-47 C-Win
ON CHOOSE OF BUTTON-47 IN FRAME DEFAULT-FRAME /* 4 */
DO:
    RUN EscribeNum ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-48
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-48 C-Win
ON CHOOSE OF BUTTON-48 IN FRAME DEFAULT-FRAME /* 5 */
DO:
    RUN EscribeNum ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-49
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-49 C-Win
ON CHOOSE OF BUTTON-49 IN FRAME DEFAULT-FRAME /* 6 */
DO:
    RUN EscribeNum ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-50
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-50 C-Win
ON CHOOSE OF BUTTON-50 IN FRAME DEFAULT-FRAME /* 7 */
DO:
    RUN EscribeNum ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-51
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-51 C-Win
ON CHOOSE OF BUTTON-51 IN FRAME DEFAULT-FRAME /* 8 */
DO:
    RUN EscribeNum ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-52
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-52 C-Win
ON CHOOSE OF BUTTON-52 IN FRAME DEFAULT-FRAME /* 9 */
DO:
    RUN EscribeNum ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-53
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-53 C-Win
ON CHOOSE OF BUTTON-53 IN FRAME DEFAULT-FRAME /* 0 */
DO:
    RUN EscribeNum ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-54
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-54 C-Win
ON CHOOSE OF BUTTON-54 IN FRAME DEFAULT-FRAME /* . */
DO:
    RUN EscribeNum (".").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-71
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-71 C-Win
ON CHOOSE OF BUTTON-71 IN FRAME DEFAULT-FRAME /* << */
DO:
    cAgreg = SUBSTRING(cAgreg, 1 ,LENGTH(cAgreg) - 1,"CHARACTER").
    CASE iAcampo:
        WHEN 1 THEN DO:
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME DEFAULT-FRAME.
            APPLY "VALUE-CHANGED" TO FCantidad IN FRAME {&FRAME-NAME}.
        END.
        WHEN 2 THEN
            DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME DEFAULT-FRAME.
        WHEN 3 THEN
            DISPLAY DECIMAL(cAgreg) @ FBtCj WITH FRAME DEFAULT-FRAME.
        WHEN 4 THEN
            DISPLAY DECIMAL(cAgreg) @ FPago WITH FRAME DEFAULT-FRAME.
        WHEN 5 THEN DO:
            DISPLAY DECIMAL(cAgreg) @ FEfectivo WITH FRAME DEFAULT-FRAME.
            APPLY "VALUE-CHANGED" TO FEfectivo IN FRAME {&FRAME-NAME}.
        END.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME CtrlFrame-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL CtrlFrame-2 C-Win OCX.Tick
PROCEDURE CtrlFrame-2.PSTimer.Tick .
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  None required for OCX.
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VAR vd-capturapeso AS CHAR FORMAT "X(15)" NO-UNDO. 
    DEFINE VARIABLE dPeso AS DECIMAL     NO-UNDO.
    DEFINE VARIABLE dta AS DECIMAL    NO-UNDO.
    DEFINE VARIABLE dki AS DECIMAL    NO-UNDO.

    IF INTEGER(RADIO-SET-3:SCREEN-VALUE IN FRAME {&FRAME-NAME}) = 2 THEN DO:
        RETURN NO-APPLY.
    END.

    /* abre el puerto de comunicación */
    IF NOT chCtrlFrame:MSComm:PortOpen THEN 
        ASSIGN chCtrlFrame:MSComm:PortOpen = TRUE NO-ERROR. 
    
    /* en caso de error salir de la rutina */
    IF ERROR-STATUS:ERROR THEN DO:
        RETURN NO-APPLY.
    END.

    PAUSE 0. 

    /* envia los parametros */
    ASSIGN chCtrlFrame:MSComm:OUTPUT = "P" 
        vd-capturapeso = chCtrlFrame:MSComm:INPUT. 

    IF SUBSTRING(TRIM(vd-capturapeso),1, 1) = "N" THEN DO:
        RETURN NO-APPLY.
    END.
    dta = DECIMAL(Ftara:SCREEN-VALUE IN FRAME {&FRAME-NAME}).
    dPeso = decimal(SUBSTRING(vd-capturapeso, 1, 7)).
    dki = dPeso - dta.
    DISPLAY dPeso @ Fbrut 
        dki @ FCantidad WITH FRAME {&FRAME-NAME}.
    
    
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FBtCj
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FBtCj C-Win
ON MOUSE-SELECT-CLICK OF FBtCj IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 3.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FCambio
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCambio C-Win
ON MOUSE-SELECT-CLICK OF FCambio IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 4.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FCantidad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCantidad C-Win
ON MOUSE-SELECT-CLICK OF FCantidad IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCantidad C-Win
ON VALUE-CHANGED OF FCantidad IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT Inventario NO-ERROR.
    IF AVAILABLE Inventario THEN DO:
        IF DECIMAL(SELF:SCREEN-VALUE) < 10 THEN DO:
            DISPLAY Inventario.PrecioMin @ FPrecio WITH FRAME {&FRAME-NAME}.
        END.
        ELSE DO:
            DISPLAY Inventario.PrecioLista @ FPrecio WITH FRAME {&FRAME-NAME}.
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FEfectivo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FEfectivo C-Win
ON MOUSE-SELECT-CLICK OF FEfectivo IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 5.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FEfectivo C-Win
ON VALUE-CHANGED OF FEfectivo IN FRAME DEFAULT-FRAME
DO:
    DEFINE VARIABLE dCambio AS DECIMAL    NO-UNDO.
    
    dCambio = DECIMAL(SELF:SCREEN-VALUE) - DECIMAL(FTotal:SCREEN-VALUE).
    IF dCambio < 0 THEN DO:
        DISPLAY 0 @ FCambio WITH FRAME {&FRAME-NAME}.
        DISPLAY -(dCambio) @ FPago WITH FRAME {&FRAME-NAME}.
    END.
    ELSE DO:
        DISPLAY 0 @ FPago WITH FRAME {&FRAME-NAME}.
        DISPLAY dCambio @ FCambio WITH FRAME {&FRAME-NAME}.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FPago
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPago C-Win
ON MOUSE-SELECT-CLICK OF FPago IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 4.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FPrecio
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPrecio C-Win
ON MOUSE-SELECT-CLICK OF FPrecio IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 2.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Ftara
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Ftara C-Win
ON MOUSE-SELECT-CLICK OF Ftara IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 6.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME RADIO-SET-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL RADIO-SET-3 C-Win
ON VALUE-CHANGED OF RADIO-SET-3 IN FRAME DEFAULT-FRAME
DO:
    DEFINE VAR vd-capturapeso AS CHAR FORMAT "X(15)" NO-UNDO. 
    DEFINE VARIABLE dPeso AS DECIMAL     NO-UNDO.
    DEFINE VARIABLE dta AS DECIMAL    NO-UNDO.
    DEFINE VARIABLE dki AS DECIMAL    NO-UNDO.

    /* abre el puerto de comunicación */
    IF NOT chCtrlFrame:MSComm:PortOpen THEN 
        ASSIGN chCtrlFrame:MSComm:PortOpen = TRUE NO-ERROR. 
    
    /* en caso de error salir de la rutina */
    IF ERROR-STATUS:ERROR THEN DO:
        RETURN NO-APPLY.
    END.

    PAUSE 0. 

    /* envia los parametros */
    ASSIGN chCtrlFrame:MSComm:OUTPUT = "P" 
        vd-capturapeso = chCtrlFrame:MSComm:INPUT. 

    IF SUBSTRING(TRIM(vd-capturapeso),1, 1) = "N" THEN DO:
        RETURN NO-APPLY.
    END.
    dta = DECIMAL(Ftara:SCREEN-VALUE IN FRAME {&FRAME-NAME}).
    dPeso = decimal(SUBSTRING(vd-capturapeso, 1, 7)).
    dki = dPeso - dta.
    DISPLAY dPeso @ Fbrut 
        dki @ FCantidad WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME TOGGLE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL TOGGLE-1 C-Win
ON VALUE-CHANGED OF TOGGLE-1 IN FRAME DEFAULT-FRAME /* Credito */
DO:
    IF LOGICAL(SELF:SCREEN-VALUE) = YES THEN DO:
        cAgreg = "".
        iAcampo = 4.
        ENABLE FPago WITH FRAME {&FRAME-NAME}.
    END.
    ELSE DO:
        cAgreg = "".
        iAcampo = 1.
        /*DISPLAY 0 @ FPago WITH FRAME {&FRAME-NAME}.*/
        DISABLE FPago WITH FRAME {&FRAME-NAME}.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-3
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

  ASSIGN {&WINDOW-NAME}:X = (SESSION:WIDTH-PIXELS - {&WINDOW-NAME}:WIDTH-PIXELS) / 2    
          {&WINDOW-NAME}:Y = ((SESSION:HEIGHT-PIXELS - {&WINDOW-NAME}:HEIGHT-PIXELS) - 50)  / 2. 

  APPLY "CHOOSE" TO BtnNuevo IN FRAME {&FRAME-NAME}.
  RUN CargaCate.
  DISPLAY TODAY @ Ffecha WITH FRAME DEFAULT-FRAME.
  DISABLE TOGGLE-1 FPago WITH FRAME DEFAULT-FRAME.
  ON ANY-PRINTABLE OF {&WINDOW-NAME} ANYWHERE DO:
      RUN EscribeNum (CHR(LASTKEY)).
  END.

  ON RETURN OF {&WINDOW-NAME} ANYWHERE DO:
      APPLY "CHOOSE" TO BtnEntrer IN FRAME DEFAULT-FRAME.
      RETURN NO-APPLY.
  END.

  ON "F5" OF {&WINDOW-NAME} ANYWHERE DO:
      APPLY "CHOOSE" TO BtnGuardar IN FRAME DEFAULT-FRAME.
      RETURN NO-APPLY.
  END.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE AgregaArt C-Win 
PROCEDURE AgregaArt :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  
  FIND FIRST Inventario WHERE Inventario.IdLote = INTEGER(SELF:NAME) NO-LOCK NO-ERROR.
  IF AVAILABLE Inventario THEN DO:
      ilot = Inventario.IdLote.
      iACampo = 1.
      DISPLAY Inventario.Variedad @ FVar 
          Inventario.PrecioLista @ FPrecio WITH FRAME DEFAULT-FRAME.
  END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Calc C-Win 
PROCEDURE Calc :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE dTot AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE Trow AS RECID      NO-UNDO.
  DEFINE VARIABLE icuenta AS INTEGER    NO-UNDO.

  FIND CURRENT TmpTic NO-ERROR.
  IF AVAILABLE TmpTic THEN DO:
      dTot = 0.
      icuenta = 0.
      FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket NO-LOCK:
          dTot = dTot + (TmpDetTic.Cantidad * TmpDetTic.Precio).
          iCuenta = iCuenta + 1.
      END.
    
      FIND FIRST empleado WHERE empleado.IdEmple = TmpTic.IdEmple NO-LOCK NO-ERROR.
      IF AVAILABLE empleado THEN
          DISPLAY empleado.Nombre @ FEmp WITH FRAME DEFAULT-FRAME.
      ELSE 
          DISPLAY "" @ FEmp WITH FRAME DEFAULT-FRAME.
      DISPLAY dTot @ FTotal 
          iCuenta @ Farti 
          0 @ FPago WITH FRAME DEFAULT-FRAME.
      IF TmpTic.Efectivo = 0 THEN DO:
          DISPLAY 0 @ Fefectivo WITH FRAME {&FRAME-NAME}.
          APPLY "VALUE-CHANGED" TO FEfectivo IN FRAME {&FRAME-NAME}.
      END.
      ELSE DO:
          DISPLAY TmpTic.Efectivo @ FEfectivo WITH FRAME {&FRAME-NAME}.
          
      END.
      IF TmpTic.Pago <> 0 THEN DO:
          DISPLAY TmpTic.Pago @ FEfectivo WITH FRAME {&FRAME-NAME}.
          APPLY "VALUE-CHANGED" TO FEfectivo IN FRAME {&FRAME-NAME}.
      END.
  END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaArt C-Win 
PROCEDURE CargaArt :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE iRow AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE iCol AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE iButton AS INTEGER INITIAL 1   NO-UNDO.
  DEFINE VARIABLE iCuentaInv AS INTEGER    NO-UNDO.

  iRow = 17.
  iCol = 5.
  
  DELETE WIDGET-POOL "Articulos" NO-ERROR.
  CREATE WIDGET-POOL "Articulos" PERSISTENT NO-ERROR.
  DELETE WIDGET-POOL "Variedad" NO-ERROR.
  CREATE WIDGET-POOL "Variedad" PERSISTENT NO-ERROR.
  
  FOR EACH Articulo WHERE Articulo.IdCategoria = INTEGER(SELF:NAME) AND Articulo.Stat > 0 NO-LOCK BY base.Articulo.Orden:
      iCuentaInv = 0.
      FOR EACH Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo NO-LOCK:
          IF Inventario.Stat = 1 THEN
              iCuentaInv = iCuentaInv + 1.
      END.
      IF iCuentaInv <> 0 THEN DO:
          CASE base.Articulo.Imagen:
              WHEN "" THEN DO:
                  CREATE BUTTON wh IN WIDGET-POOL "Articulos"
                  ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
                  ROW = iRow
                  COLUMN = iCol
                  WIDTH = 18
                  HEIGHT = 3
                  LABEL = Articulo.Nombre
                  NAME = STRING(Articulo.IdArticulo)
                  SENSITIVE = TRUE
                  VISIBLE = TRUE
                  TRIGGERS:
                    ON CHOOSE PERSISTEN RUN CargaVar IN THIS-PROCEDURE.
                  END.
              iCol = iCol + 20.
              IF iCol > 110 THEN DO:
                  iCol = 5.
                  iRow = iRow + 3.5.
              END.
              wh:LOAD-IMAGE(Articulo.Imagen).
              ibutton = ibutton + 1.
              END.
              OTHERWISE DO:
                  CREATE IMAGE wh IN WIDGET-POOL "Articulos"
                  ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
                  ROW = iRow
                  COLUMN = iCol
                  WIDTH = 18
                  HEIGHT = 3
                  STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
                  NAME = STRING(Articulo.IdArticulo)
                  SENSITIVE = TRUE
                  VISIBLE = TRUE
                  TRIGGERS:
                    ON MOUSE-SELECT-CLICK PERSISTEN RUN CargaVar IN THIS-PROCEDURE.
                  END.
              iCol = iCol + 20.
              IF iCol > 110 THEN DO:
                  iCol = 5.
                  iRow = iRow + 3.5.
              END.
              wh:LOAD-IMAGE(Articulo.Imagen).
              ibutton = ibutton + 1.
              END.
          END CASE.
      END.
  END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCate C-Win 
PROCEDURE CargaCate :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE iRow AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE iCol AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE iButton AS INTEGER INITIAL 1   NO-UNDO.
  DEFINE VARIABLE iCuentaInv AS INTEGER    NO-UNDO.

  iRow = 14.
  iCol = 5.
  
  DELETE WIDGET-POOL "Categoria" NO-ERROR.
  CREATE WIDGET-POOL "Categoria" PERSISTENT NO-ERROR.

  FOR EACH Categoria WHERE Categoria.Stat > 0 NO-LOCK BY Categoria.Orden:
      CREATE BUTTON wh IN WIDGET-POOL "Categoria"
          ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
          ROW = iRow
          COLUMN = iCol
          WIDTH = 15
          HEIGHT = 2
          LABEL = Categoria.Descripcion
          NAME = STRING(Categoria.IdCategoria)
          SENSITIVE = TRUE
          VISIBLE = TRUE
          TRIGGERS:
              ON CHOOSE PERSISTEN RUN CargaArt IN THIS-PROCEDURE.
          END.
      iCol = iCol + 17.
      IF iCol > 130 THEN DO:
          iCol = 5.
          iRow = iRow + 3.5.
      END.
      /*wh:LOAD-IMAGE(Articulo.Imagen).*/
      ibutton = ibutton + 1.
  END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaVar C-Win 
PROCEDURE CargaVar :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE iRow AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE iCol AS INTEGER    NO-UNDO.
  DEFINE VARIABLE iBoton AS INTEGER    NO-UNDO.

  iRow = 25.
  iCol = 5.
  DELETE WIDGET-POOL "Variedad" NO-ERROR.
  CREATE WIDGET-POOL "Variedad" PERSISTENT NO-ERROR.

  FIND FIRST Articulo WHERE Articulo.IdArticulo = INTEGER(SELF:NAME) NO-LOCK NO-ERROR.
  IF AVAILABLE Articulo THEN DO:
      iboton = 0.
      FOR EACH Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo AND Inventario.Stat = 1 SHARE-LOCK:
          IF Inventario.Existencia <= 0 THEN DO:
              UPDATE base.Inventario.Stat = 0.
          END.
          CREATE BUTTON wh2 IN WIDGET-POOL "Variedad"
              ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
              ROW = iRow
              COLUMN = iCol
              WIDTH = 18
              HEIGHT = 2.38
              LABEL = Inventario.Variedad + "'(" + STRING(base.Inventario.Existencia) + ")"
              NAME = STRING(Inventario.IdLote) 
              SENSITIVE = TRUE
              VISIBLE = TRUE
              TRIGGERS:
                ON CHOOSE PERSISTEN RUN AgregaArt IN THIS-PROCEDURE.
              END.
          iCol = iCol + 19.
          IF iCol > 115 THEN DO:
              iCol = 5.
              iRow = iRow + 2.5.
          END.
          RUN Multiline.p (INPUT wh2, "'").
          iboton = iboton + 1.
      END.
  END.
  IF iboton = 1 THEN DO:
     FIND FIRST Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo AND Inventario.Stat = 1 NO-LOCK NO-ERROR.
     IF AVAILABLE Inventario THEN DO:
         ilot = Inventario.IdLote.
         iACampo = 1.
         DISPLAY STRING(Articulo.Nombre + " " + Inventario.Variedad) @ FVar 
             Inventario.PrecioLista @ FPrecio WITH FRAME DEFAULT-FRAME.
     END. 
  END.
  ELSE DO:
      DISPLAY "" @ FVar 
             0 @ FPrecio WITH FRAME DEFAULT-FRAME.  
  END.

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

OCXFile = SEARCH( "Venta2.wrx":U ).
IF OCXFile = ? THEN
  OCXFile = SEARCH(SUBSTRING(THIS-PROCEDURE:FILE-NAME, 1,
                     R-INDEX(THIS-PROCEDURE:FILE-NAME, ".":U), "CHARACTER":U) + "wrx":U).

IF OCXFile <> ? THEN
DO:
  ASSIGN
    chCtrlFrame = CtrlFrame:COM-HANDLE
    UIB_S = chCtrlFrame:LoadControls( OCXFile, "CtrlFrame":U)
    chCtrlFrame-2 = CtrlFrame-2:COM-HANDLE
    UIB_S = chCtrlFrame-2:LoadControls( OCXFile, "CtrlFrame-2":U)
  .
  RUN initialize-controls IN THIS-PROCEDURE NO-ERROR.
END.
ELSE MESSAGE "Venta2.wrx":U SKIP(1)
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
  DISPLAY Farti Ffecha FEmp FVar FCantidad FPrecio FBtCj RADIO-SET-3 Ftara Fbrut 
          FTotal FEfectivo TOGGLE-1 FPago FCambio RADIO-SET-1 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE BtnSalir BtnModifica BtnElimina Farti BtnNuevo Ffecha BROWSE-3 
         BROWSE-4 BtnAnte BtnCliente BtnCliente-2 BtnEmp FEmp FVar FCantidad 
         FPrecio FBtCj BUTTON-50 BUTTON-51 BUTTON-52 BtnCEFA RADIO-SET-3 
         BUTTON-47 BUTTON-48 BUTTON-49 BUTTON-71 BtnListo Ftara Fbrut BUTTON-44 
         BUTTON-45 BUTTON-46 BtnEntrer BtnTara-2 BUTTON-53 BUTTON-54 FTotal 
         FEfectivo TOGGLE-1 FPago BtnGuardar BtnCajon RADIO-SET-1 RECT-10 
         RECT-4 RECT-5 RECT-7 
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

/*CASE iMCampo:
    WHEN 1 THEN DO:
        cModif = cModif + ipModif.
        DISPLAY DECIMAL(cModif) @ FMCant WITH FRAME FRAME-C.
    END.
    WHEN 2 THEN DO:
        cModif = cModif + ipModif.
        DISPLAY DECIMAL(cModif) @ FMPrecio WITH FRAME FRAME-C.
    END.
    WHEN 3 THEN DO:
        cModif = cModif + ipModif.
        DISPLAY DECIMAL(cModif) @ FMBtCj WITH FRAME FRAME-C.
    END.
END CASE.
*/
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE EscribeNum C-Win 
PROCEDURE EscribeNum :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/

DEFINE INPUT  PARAMETER IpNum AS CHARACTER  NO-UNDO.

CASE iAcampo:
    WHEN 1 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME DEFAULT-FRAME.
        APPLY "VALUE-CHANGED" TO FCantidad IN FRAME {&FRAME-NAME}.
    END.
    WHEN 2 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME DEFAULT-FRAME.
    END.
    WHEN 3 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FBtCj WITH FRAME DEFAULT-FRAME.
    END.
    WHEN 4 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FPago WITH FRAME DEFAULT-FRAME.
    END.
    WHEN 5 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FEfectivo WITH FRAME DEFAULT-FRAME.
        APPLY "VALUE-CHANGED" TO FEfectivo IN FRAME {&FRAME-NAME}.
    END.
    WHEN 6 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ Ftara WITH FRAME DEFAULT-FRAME.
    END.
END CASE.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Imprime1 C-Win 
PROCEDURE Imprime1 :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE CId AS CHARACTER  NO-UNDO.
  DEFINE INPUT  PARAMETER ipTick  AS INTEGER    NO-UNDO.
  
  FIND FIRST Ticket WHERE Ticket.IdTicket = ipTick NO-LOCK NO-ERROR.
  CId = STRING(Ticket.IdTicket).
  
  RUN  aderb\_printrb(
    "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
    "Ticket",                    /* RB-REPORT-NAME */
    "",                           /* RB-DB-CONNECTION */
    "O",                          /* RB-INCLUDE-RECORDS */
    "Ticket.IdTicket = " + CId,    /* RB-FILTER */
    "",                           /* RB-MEMO-FILE */
    "",                           /* RB-PRINT-DESTINATION */
    "",                          /* RB-PRINTER-NAME */
    "",                           /* RB-PRINTER-PORT */
    "",                           /* RB-OUTPUT-FILE */
    0,                            /* RB-NUMBER-COPIES  - zero */ 
    0,                            /* RB-BEGIN-PAGE - zero */
    0,                            /* RB-END-PAGE - zero */
    no,                           /* RB-TEST-PATTERN */
    "Ticket",                    /* RB-WINDOW-TITLE */
    yes,                          /* RB-DISPLAY-ERRORS */
    yes,                          /* RB-DISPLAY-STATUS */
    no,                           /* RB-NO-WAIT */
    "").                        /* RB-OTHER-PARAMETERS */

  APPLY "CHOOSE" TO BtnCajon IN FRAME {&FRAME-NAME}.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Imprime2 C-Win 
PROCEDURE Imprime2 :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE CId AS CHARACTER  NO-UNDO.
  DEFINE INPUT  PARAMETER ipTick  AS INTEGER    NO-UNDO.
  
  CId = STRING(ipTick).
  
  RUN  aderb\_printrb(
    "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
    "Sutir",                    /* RB-REPORT-NAME */
    "",                           /* RB-DB-CONNECTION */
    "O",                          /* RB-INCLUDE-RECORDS */
    "Ticket.IdTicket = " + CId,    /* RB-FILTER */
    "",                           /* RB-MEMO-FILE */
    "",                           /* RB-PRINT-DESTINATION */
    "",                          /* RB-PRINTER-NAME */
    "",                           /* RB-PRINTER-PORT */
    "",                           /* RB-OUTPUT-FILE */
    0,                            /* RB-NUMBER-COPIES  - zero */ 
    0,                            /* RB-BEGIN-PAGE - zero */
    0,                            /* RB-END-PAGE - zero */
    no,                           /* RB-TEST-PATTERN */
    "Pedido",                    /* RB-WINDOW-TITLE */
    yes,                          /* RB-DISPLAY-ERRORS */
    yes,                          /* RB-DISPLAY-STATUS */
    no,                           /* RB-NO-WAIT */
    "").                        /* RB-OTHER-PARAMETERS */

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Imprime3 C-Win 
PROCEDURE Imprime3 :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE CId AS CHARACTER  NO-UNDO.
  DEFINE INPUT  PARAMETER ipTick  AS INTEGER    NO-UNDO.
  
  FIND FIRST Ticket WHERE Ticket.IdTicket = ipTick NO-LOCK.
  
  CId = STRING(Ticket.IdTicket).
  
  RUN  aderb\_printrb(
    "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
    "TicPagare",                    /* RB-REPORT-NAME */
    "",                           /* RB-DB-CONNECTION */
    "O",                          /* RB-INCLUDE-RECORDS */
    "Ticket.IdTicket = " + CId,    /* RB-FILTER */
    "",                           /* RB-MEMO-FILE */
    "",                           /* RB-PRINT-DESTINATION */
    "",                          /* RB-PRINTER-NAME */
    "",                           /* RB-PRINTER-PORT */
    "",                           /* RB-OUTPUT-FILE */
    0,                            /* RB-NUMBER-COPIES  - zero */ 
    0,                            /* RB-BEGIN-PAGE - zero */
    0,                            /* RB-END-PAGE - zero */
    no,                           /* RB-TEST-PATTERN */
    "Ticket",                    /* RB-WINDOW-TITLE */
    yes,                          /* RB-DISPLAY-ERRORS */
    yes,                          /* RB-DISPLAY-STATUS */
    no,                           /* RB-NO-WAIT */
    "").                        /* RB-OTHER-PARAMETERS */
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

/* ************************  Function Implementations ***************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION ValidaCantidad C-Win 
FUNCTION ValidaCantidad RETURNS LOGICAL
  ( /* parameter-definitions */ ) :
/*------------------------------------------------------------------------------
  Purpose:  
    Notes:  
------------------------------------------------------------------------------*/
  FIND CURRENT TmpTic NO-LOCK.
  IF AVAILABLE TmpTic THEN DO:
      IF TmpTic.modif = 0 THEN DO:
          FIND FIRST Inventario WHERE Inventario.IdLote = ilot NO-ERROR.
          IF AVAILABLE Inventario THEN DO:
              IF Inventario.Existencia < DECIMAL(FCantidad:SCREEN-VALUE IN FRAME {&FRAME-NAME}) THEN
                  RETURN FALSE.   /* Function return value. */
              ELSE
                  RETURN TRUE.
          END.
      END.
  END.
END FUNCTION.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

