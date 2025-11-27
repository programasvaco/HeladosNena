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
DEFINE SHARED VARIABLE cParam AS CHARACTER  NO-UNDO.
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE dPesoBas AS DECIMAL FORMAT ">,>>.999"   NO-UNDO.
DEFINE VARIABLE wh AS WIDGET-HANDLE.
DEFINE VARIABLE wh2 AS WIDGET-HANDLE.
DEFINE NEW SHARED VARIABLE cConCod AS CHARACTER  NO-UNDO.

DEFINE NEW SHARED VARIABLE iCli AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE iEmple AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE iTic AS INTEGER    NO-UNDO.
DEFINE VARIABLE iCamPre AS INTEGER INITIAL 0   NO-UNDO.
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

DEFINE VARIABLE iHayTick AS INTEGER    NO-UNDO.

DEFINE VARIABLE lPtoAbr AS LOGICAL    NO-UNDO.
DEFINE VARIABLE cComName AS CHARACTER  NO-UNDO.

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
&Scoped-define FIELDS-IN-QUERY-BROWSE-3 TmpTic.folioTicket TmpTic.NomCli ~
TmpTic.NomEmp 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-3 
&Scoped-define QUERY-STRING-BROWSE-3 FOR EACH TmpTic ~
      WHERE TmpTic.IdCajon = giCajon ~
 AND TmpTic.Fecha = TODAY NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-3 OPEN QUERY BROWSE-3 FOR EACH TmpTic ~
      WHERE TmpTic.IdCajon = giCajon ~
 AND TmpTic.Fecha = TODAY NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-3 TmpTic
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-3 TmpTic


/* Definitions for BROWSE BROWSE-4                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-4 TmpDetTic.BTCJ TmpDetTic.Cantidad ~
TmpDetTic.Arti TmpDetTic.Precio ~
IF (TmpDetTic.Cantidad = 0) THEN (TmpDetTic.BTCJ * TmpDetTic.Precio) ELSE (TmpDetTic.Cantidad * TmpDetTic.Precio) 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-4 
&Scoped-define QUERY-STRING-BROWSE-4 FOR EACH TmpDetTic ~
      WHERE TmpDetTic.IdTicket = TmpTic.IdTicket SHARE-LOCK ~
    BY TmpDetTic.OrdenL INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-4 OPEN QUERY BROWSE-4 FOR EACH TmpDetTic ~
      WHERE TmpDetTic.IdTicket = TmpTic.IdTicket SHARE-LOCK ~
    BY TmpDetTic.OrdenL INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-4 TmpDetTic
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-4 TmpDetTic


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-3}~
    ~{&OPEN-QUERY-BROWSE-4}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BtnNuevo BtnAnte BROWSE-4 Ffecha BROWSE-3 ~
BtnModifica BtnElimina BtnCliente FArti BtnCliente-2 BtnConsPre BtnSalir ~
BtnEmp FEmp FCodigo FVar FCantidad FBtCj FPrecio FBascu1 BUTTON-50 ~
BUTTON-51 BUTTON-52 BtnCEFA BUTTON-47 BUTTON-48 BUTTON-49 BUTTON-71 ~
BUTTON-44 BUTTON-45 BUTTON-46 BtnEntrer BUTTON-53 BUTTON-54 BtnTara-2 ~
BtnListo Ftara Fbrut BntCajon FTotal FEfectivo TOGGLE-1 BtnGuardar RECT-4 ~
RECT-5 RECT-6 RECT-7 RECT-8 RECT-9 
&Scoped-Define DISPLAYED-OBJECTS FCajon Ffecha FArti FEmp FCodigo FVar ~
FCantidad FBtCj FPrecio FBascu1 Ftara Fbrut FCambio FTotal FEfectivo ~
TOGGLE-1 RADIO-SET-1 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME


/* ************************  Function Prototypes ********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION-FORWARD ExtraeDig C-Win 
FUNCTION ExtraeDig RETURN CHARACTER 
( INPUT pcString AS CHARACTER )  FORWARD.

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
DEFINE BUTTON BntCajon 
     LABEL "Cajon" 
     SIZE 15 BY 1.67.

DEFINE BUTTON BtnAnte 
     LABEL "Buscar" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnBoraAnte 
     LABEL "Borrar" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnCEFA 
     LABEL "CE" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE BUTTON BtnCliente 
     LABEL "Cliente" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnCliente-2 
     LABEL "Nvo. Cli." 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnConsPre 
     LABEL "Consulta" 
     SIZE 10 BY 1.91.

DEFINE BUTTON BtnElimina 
     LABEL "Borrar" 
     SIZE 11 BY 1.91.

DEFINE BUTTON BtnEmp 
     LABEL "Cambiar" 
     SIZE 17 BY 1.67.

DEFINE BUTTON BtnEntrer 
     LABEL "Enter" 
     SIZE 13 BY 4.52
     FONT 9.

DEFINE BUTTON BtnGuardar 
     LABEL "Guardar" 
     SIZE 11 BY 2.38.

DEFINE BUTTON BtnLista 
     LABEL "Pedido" 
     SIZE 11 BY 1.14.

DEFINE BUTTON BtnListo 
     LABEL "Listo" 
     SIZE 15 BY 3.1
     FONT 9.

DEFINE BUTTON BtnModifica 
     LABEL "Modifica" 
     SIZE 11 BY 1.91.

DEFINE BUTTON BtnNuevo 
     LABEL "Nuevo" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 11 BY 1.91.

DEFINE BUTTON BtnTara-2 
     LABEL "Tara" 
     SIZE 13 BY 4.52
     FONT 9.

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
     LABEL "<<" 
     SIZE 13 BY 2.62
     FONT 9.

DEFINE VARIABLE FArti AS INTEGER FORMAT "->,>>>,>>9":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 12.6 BY 1
     BGCOLOR 8  NO-UNDO.

DEFINE VARIABLE FBascu1 AS DECIMAL FORMAT "->>,>>9.999":U INITIAL ? 
     VIEW-AS FILL-IN 
     SIZE 13.6 BY 1.67
     BGCOLOR 8 FONT 9 NO-UNDO.

DEFINE VARIABLE Fbrut AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1
     BGCOLOR 8  NO-UNDO.

DEFINE VARIABLE FBtCj AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.19
     BGCOLOR 15 FONT 9 NO-UNDO.

DEFINE VARIABLE FCajon AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 28 BY 1.24
     FONT 9 NO-UNDO.

DEFINE VARIABLE FCambio AS DECIMAL FORMAT "-ZZZ,ZZ9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 23 BY 1.24
     BGCOLOR 8 FONT 9 NO-UNDO.

DEFINE VARIABLE FCantidad AS DECIMAL FORMAT "->>,>>9.999":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.19
     BGCOLOR 15 FONT 9 NO-UNDO.

DEFINE VARIABLE FCodigo AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 36 BY 1.19
     BGCOLOR 15  NO-UNDO.

DEFINE VARIABLE FEfectivo AS DECIMAL FORMAT "-zzz,zz9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 23 BY 1.24
     BGCOLOR 15 FONT 9 NO-UNDO.

DEFINE VARIABLE FEmp AS CHARACTER FORMAT "X(256)":U 
     LABEL "Entrego" 
     VIEW-AS FILL-IN 
     SIZE 55 BY 1.43
     BGCOLOR 8 FONT 9 NO-UNDO.

DEFINE VARIABLE Ffecha AS DATE FORMAT "99/99/99":U 
     VIEW-AS FILL-IN 
     SIZE 16 BY .95
     BGCOLOR 8 FONT 6 NO-UNDO.

DEFINE VARIABLE FPrecio AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 16 BY 1.19
     BGCOLOR 15 FONT 9 NO-UNDO.

DEFINE VARIABLE Ftara AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1
     BGCOLOR 8  NO-UNDO.

DEFINE VARIABLE FTotal AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.43
     BGCOLOR 8 FONT 9 NO-UNDO.

DEFINE VARIABLE FVar AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 39 BY 1.19
     BGCOLOR 8 FONT 9 NO-UNDO.

DEFINE VARIABLE RADIO-SET-1 AS INTEGER 
     VIEW-AS RADIO-SET HORIZONTAL
     RADIO-BUTTONS 
          "0", 1,
"1", 2,
"2", 3
     SIZE 27 BY 1.19 NO-UNDO.

DEFINE RECTANGLE RECT-4
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 16 BY 4.29
     BGCOLOR 8 .

DEFINE RECTANGLE RECT-5
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 176 BY 3.57.

DEFINE RECTANGLE RECT-6
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 176 BY 19.05.

DEFINE RECTANGLE RECT-7
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 91 BY 4.29.

DEFINE RECTANGLE RECT-8
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 62 BY 11.67.

DEFINE RECTANGLE RECT-9
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 150 BY 4.29.

DEFINE VARIABLE TOGGLE-1 AS LOGICAL INITIAL no 
     LABEL "Credito" 
     VIEW-AS TOGGLE-BOX
     SIZE 13.4 BY 1.29
     BGCOLOR 8  NO-UNDO.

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
      TmpTic.folioTicket COLUMN-LABEL "Tic" FORMAT "->,>>>,>>9":U
            WIDTH 9.2
      TmpTic.NomCli FORMAT "X(30)":U WIDTH 40.2
      TmpTic.NomEmp COLUMN-LABEL "Atiende" FORMAT "X(30)":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 82 BY 9.05
         BGCOLOR 15 FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-4 C-Win _STRUCTURED
  QUERY BROWSE-4 SHARE-LOCK NO-WAIT DISPLAY
      TmpDetTic.BTCJ FORMAT "->,>>>,>>9.99":U WIDTH 14.2
      TmpDetTic.Cantidad FORMAT "->,>>>,>>9.999":U WIDTH 16.2
      TmpDetTic.Arti FORMAT "X(50)":U WIDTH 43.2
      TmpDetTic.Precio FORMAT "->>,>>9.99":U WIDTH 20.2
      IF (TmpDetTic.Cantidad = 0) THEN (TmpDetTic.BTCJ * TmpDetTic.Precio) ELSE (TmpDetTic.Cantidad * TmpDetTic.Precio) COLUMN-LABEL "Importe" FORMAT "->>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 120 BY 10
         BGCOLOR 15 FONT 9 ROW-HEIGHT-CHARS 1.4 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     FCajon AT ROW 1.19 COL 14 COLON-ALIGNED NO-LABEL
     BtnNuevo AT ROW 1.71 COL 4
     BtnAnte AT ROW 1.71 COL 99
     BROWSE-4 AT ROW 1.71 COL 111
     Ffecha AT ROW 2 COL 229 COLON-ALIGNED NO-LABEL
     BROWSE-3 AT ROW 2.43 COL 16
     BtnModifica AT ROW 3.38 COL 232
     BtnBoraAnte AT ROW 4.1 COL 99
     BtnElimina AT ROW 5.52 COL 232
     BtnCliente AT ROW 6.71 COL 4
     FArti AT ROW 8.29 COL 230 COLON-ALIGNED NO-LABEL
     BtnCliente-2 AT ROW 9.33 COL 4
     BtnConsPre AT ROW 9.57 COL 99
     BtnSalir AT ROW 10.05 COL 232.4
     BtnEmp AT ROW 11.86 COL 74.4
     FEmp AT ROW 11.95 COL 17 COLON-ALIGNED
     FCodigo AT ROW 12.67 COL 95 COLON-ALIGNED NO-LABEL
     FVar AT ROW 12.67 COL 135 COLON-ALIGNED NO-LABEL
     FCantidad AT ROW 12.86 COL 182 COLON-ALIGNED NO-LABEL NO-TAB-STOP 
     FBtCj AT ROW 12.86 COL 202 COLON-ALIGNED NO-LABEL NO-TAB-STOP 
     FPrecio AT ROW 12.86 COL 222 COLON-ALIGNED NO-LABEL NO-TAB-STOP 
     FBascu1 AT ROW 15.29 COL 180 COLON-ALIGNED NO-LABEL
     BUTTON-50 AT ROW 17.43 COL 183
     BUTTON-51 AT ROW 17.43 COL 198
     BUTTON-52 AT ROW 17.43 COL 213
     BtnCEFA AT ROW 17.43 COL 228.2
     BUTTON-47 AT ROW 20.29 COL 183
     BUTTON-48 AT ROW 20.29 COL 198
     BUTTON-49 AT ROW 20.29 COL 213
     BUTTON-71 AT ROW 20.29 COL 228.2
     BUTTON-44 AT ROW 23.14 COL 183
     BUTTON-45 AT ROW 23.14 COL 198
     BUTTON-46 AT ROW 23.14 COL 213
     BtnEntrer AT ROW 23.14 COL 228.2
     BUTTON-53 AT ROW 26 COL 183
     BUTTON-54 AT ROW 26 COL 213
     BtnTara-2 AT ROW 29.1 COL 183
     BtnListo AT ROW 29.33 COL 228
     Ftara AT ROW 30.05 COL 197 COLON-ALIGNED NO-LABEL
     Fbrut AT ROW 31.95 COL 197 COLON-ALIGNED NO-LABEL
     BntCajon AT ROW 34.1 COL 183
     FCambio AT ROW 34.81 COL 220 COLON-ALIGNED NO-LABEL
     FTotal AT ROW 37.14 COL 192.8 COLON-ALIGNED NO-LABEL
     FEfectivo AT ROW 37.14 COL 219.6 COLON-ALIGNED NO-LABEL
     TOGGLE-1 AT ROW 37.29 COL 167.6
     BtnGuardar AT ROW 37.43 COL 156
     BtnLista AT ROW 38.62 COL 185
     RADIO-SET-1 AT ROW 39.1 COL 212 NO-LABEL
     RECT-4 AT ROW 29.1 COL 198
     RECT-5 AT ROW 13.81 COL 3
     RECT-6 AT ROW 17.43 COL 3
     RECT-7 AT ROW 36.71 COL 155
     RECT-8 AT ROW 17.19 COL 182
     RECT-9 AT ROW 36.71 COL 3
     "Total:" VIEW-AS TEXT
          SIZE 11 BY 1.19 AT ROW 37.38 COL 183.4
          FONT 9
     "Kilos" VIEW-AS TEXT
          SIZE 6 BY .62 AT ROW 12.14 COL 184
          FONT 6
     "Bascula" VIEW-AS TEXT
          SIZE 10 BY .62 AT ROW 14.57 COL 184
          FONT 6
     "Importe" VIEW-AS TEXT
          SIZE 10 BY .62 AT ROW 12.14 COL 204
          FONT 6
     "Precio" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 12.14 COL 224
          FONT 6
     "Código:" VIEW-AS TEXT
          SIZE 9 BY .62 AT ROW 11.95 COL 97
          FONT 6
     "Bruto" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 31.24 COL 199
     "Vaiedad:" VIEW-AS TEXT
          SIZE 11 BY .62 AT ROW 11.95 COL 137
          FONT 6
     "Tara" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 29.33 COL 199
     "Fecha:" VIEW-AS TEXT
          SIZE 10 BY .71 AT ROW 1.24 COL 232
          FONT 6
     "Articulos:" VIEW-AS TEXT
          SIZE 11 BY .62 AT ROW 7.57 COL 233
          FONT 6
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 246.8 BY 41.62
         BGCOLOR 7 FONT 6.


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
         TITLE              = "Ventas"
         COLUMN             = 5.6
         ROW                = 1.76
         HEIGHT             = 36.57
         WIDTH              = 247
         MAX-HEIGHT         = 45.05
         MAX-WIDTH          = 273.2
         VIRTUAL-HEIGHT     = 45.05
         VIRTUAL-WIDTH      = 273.2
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
/* BROWSE-TAB BROWSE-4 BtnAnte DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-3 Ffecha DEFAULT-FRAME */
ASSIGN 
       BtnAnte:HIDDEN IN FRAME DEFAULT-FRAME           = TRUE.

/* SETTINGS FOR BUTTON BtnBoraAnte IN FRAME DEFAULT-FRAME
   NO-ENABLE                                                            */
ASSIGN 
       BtnBoraAnte:HIDDEN IN FRAME DEFAULT-FRAME           = TRUE.

/* SETTINGS FOR BUTTON BtnLista IN FRAME DEFAULT-FRAME
   NO-ENABLE                                                            */
ASSIGN 
       BtnLista:HIDDEN IN FRAME DEFAULT-FRAME           = TRUE.

ASSIGN 
       FArti:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FBascu1:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       Fbrut:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN FCajon IN FRAME DEFAULT-FRAME
   NO-ENABLE                                                            */
ASSIGN 
       FCajon:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN FCambio IN FRAME DEFAULT-FRAME
   NO-ENABLE                                                            */
ASSIGN 
       FCambio:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FEmp:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       Ffecha:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       Ftara:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FTotal:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR RADIO-SET RADIO-SET-1 IN FRAME DEFAULT-FRAME
   NO-ENABLE                                                            */
ASSIGN 
       RADIO-SET-1:HIDDEN IN FRAME DEFAULT-FRAME           = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-3
/* Query rebuild information for BROWSE BROWSE-3
     _TblList          = "base.TmpTic"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _TblOptList       = ","
     _Where[1]         = "TmpTic.IdCajon = giCajon
 AND TmpTic.Fecha = TODAY"
     _FldNameList[1]   > base.TmpTic.folioTicket
"TmpTic.folioTicket" "Tic" ? "integer" ? ? ? ? ? ? no ? no no "9.2" yes no no "U" "" ""
     _FldNameList[2]   > base.TmpTic.NomCli
"TmpTic.NomCli" ? ? "character" ? ? ? ? ? ? no ? no no "40.2" yes no no "U" "" ""
     _FldNameList[3]   > base.TmpTic.NomEmp
"TmpTic.NomEmp" "Atiende" ? "character" ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-3 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-4
/* Query rebuild information for BROWSE BROWSE-4
     _TblList          = "base.TmpDetTic"
     _Options          = "SHARE-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.TmpDetTic.OrdenL|yes"
     _Where[1]         = "base.TmpDetTic.IdTicket = base.TmpTic.IdTicket"
     _FldNameList[1]   > base.TmpDetTic.BTCJ
"TmpDetTic.BTCJ" ? ? "decimal" ? ? ? ? ? ? no ? no no "14.2" yes no no "U" "" ""
     _FldNameList[2]   > base.TmpDetTic.Cantidad
"TmpDetTic.Cantidad" ? ? "decimal" ? ? ? ? ? ? no ? no no "16.2" yes no no "U" "" ""
     _FldNameList[3]   > base.TmpDetTic.Arti
"TmpDetTic.Arti" ? ? "character" ? ? ? ? ? ? no ? no no "43.2" yes no no "U" "" ""
     _FldNameList[4]   > base.TmpDetTic.Precio
"TmpDetTic.Precio" ? ? "decimal" ? ? ? ? ? ? no ? no no "20.2" yes no no "U" "" ""
     _FldNameList[5]   > "_<CALC>"
"IF (TmpDetTic.Cantidad = 0) THEN (TmpDetTic.BTCJ * TmpDetTic.Precio) ELSE (TmpDetTic.Cantidad * TmpDetTic.Precio)" "Importe" "->>,>>9.99" ? ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-4 */
&ANALYZE-RESUME

 


/* **********************  Create OCX Containers  ********************** */

&ANALYZE-SUSPEND _CREATE-DYNAMIC

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN

CREATE CONTROL-FRAME CtrlFrame-2 ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 29.24
       COLUMN          = 215
       HEIGHT          = 1.19
       WIDTH           = 5
       HIDDEN          = yes
       SENSITIVE       = yes.

CREATE CONTROL-FRAME CtrlFrame ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 30.62
       COLUMN          = 215
       HEIGHT          = 1.91
       WIDTH           = 8
       HIDDEN          = yes
       SENSITIVE       = yes.
      CtrlFrame-2:NAME = "CtrlFrame-2":U .
/* CtrlFrame-2 OCXINFO:CREATE-CONTROL from: {F0B88A90-F5DA-11CF-B545-0020AF6ED35A} type: PSTimer */
      CtrlFrame:NAME = "CtrlFrame":U .
/* CtrlFrame OCXINFO:CREATE-CONTROL from: {648A5600-2C6E-101B-82B6-000000000014} type: MSComm1 */
      CtrlFrame-2:MOVE-AFTER(BtnTara-2:HANDLE IN FRAME DEFAULT-FRAME).
      CtrlFrame:MOVE-AFTER(Ftara:HANDLE IN FRAME DEFAULT-FRAME).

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


&Scoped-define SELF-NAME BntCajon
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BntCajon C-Win
ON CHOOSE OF BntCajon IN FRAME DEFAULT-FRAME /* Cajon */
DO:
    OUTPUT TO PRINTER.
    PUT CONTROL  CHR(27) + CHR(112) + CHR(48) + CHR(55) + CHR(121).
    OUTPUT CLOSE.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-3
&Scoped-define SELF-NAME BROWSE-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-3 C-Win
ON MOUSE-SELECT-CLICK OF BROWSE-3 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT TmpTic.
    IF TmpTic.IdCliente <> 1 THEN DO:
        ENABLE TOGGLE-1  WITH FRAME DEFAULT-FRAME.
        DISABLE BtnCliente WITH FRAME DEFAULT-FRAME.
    END.
    ELSE DO:
        DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
        ENABLE BtnCliente WITH FRAME DEFAULT-FRAME.
    END.
    
    IF TmpTic.Credito = 1 THEN DO:
        TOGGLE-1 = YES.
        DISPLAY TOGGLE-1 WITH FRAME {&FRAME-NAME}.
    END.
    ELSE DO:
        TOGGLE-1 = NO.
        DISPLAY TOGGLE-1 WITH FRAME {&FRAME-NAME}.
    END.

    RUN Calc.
    {&OPEN-QUERY-BROWSE-4}
    APPLY "ENTRY" TO FCodigo IN FRAME DEFAULT-FRAME.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-3 C-Win
ON VALUE-CHANGED OF BROWSE-3 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT TmpTic.
    IF TmpTic.IdCliente <> 1 THEN DO:
        ENABLE TOGGLE-1  WITH FRAME DEFAULT-FRAME.
        DISABLE BtnCliente WITH FRAME DEFAULT-FRAME.
    END.
    ELSE DO:
        DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
        ENABLE BtnCliente WITH FRAME DEFAULT-FRAME.
    END.
    
    IF TmpTic.Credito = 1 THEN DO:
        TOGGLE-1 = YES.
        DISPLAY TOGGLE-1 WITH FRAME {&FRAME-NAME}.
    END.
    ELSE DO:
        TOGGLE-1 = NO.
        DISPLAY TOGGLE-1 WITH FRAME {&FRAME-NAME}.
    END.

    RUN Calc.
    {&OPEN-QUERY-BROWSE-4}
    APPLY "ENTRY" TO FCodigo IN FRAME DEFAULT-FRAME.
    RETURN NO-APPLY.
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
    DEFINE VARIABLE iOrden AS INTEGER    NO-UNDO.
    
    trec = RECID(TmpTic).
    iTic = 0.
    RUN DialTic.w.
    IF iTic = 0 THEN DO:
        APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
    ELSE DO:
        FIND FIRST Ticket WHERE Ticket.IdTicket = iTic NO-LOCK NO-ERROR.
        IF AVAILABLE Ticket THEN DO:
            CREATE TmpTic.
            ASSIGN TmpTic.IdTicket = Ticket.IdTicket
                TmpTic.folioTicket = Ticket.folioTicket
                TmpTic.IdCajon = Ticket.IdCajon
                TmpTic.Fecha = Ticket.Fecha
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
            iOrden = 0.
            FOR EACH DetTicket WHERE DetTicket.IdTicket = Ticket.IdTicket NO-LOCK:
                iOrden = iOrden + 1.
                FIND FIRST Inventario WHERE Inventario.IdLote = DetTicket.IdLote NO-LOCK NO-ERROR.
                IF AVAILABLE Inventario THEN DO:
                    FIND FIRST Articulo WHERE Articulo.IdArticulo = Inventario.IdArticulo NO-LOCK.
                    CREATE TmpDetTic.
                    ASSIGN TmpDetTic.Cantidad = DetTicket.Cantidad
                        TmpDetTic.BTCJ = DetTicket.BTCJ
                        TmpDetTic.IdTicket = DetTicket.IdTicket
                        TmpDetTic.Tara = DetTicket.Tara
                        TmpDetTic.Arti = Articulo.Nombre + " " + Inventario.Variedad
                        TmpDetTic.IdArticulo = DetTicket.IdArticulo
                        TmpDetTic.IdLote = DetTicket.IdLote
                        TmpDetTic.OrdenL = iOrden 
                        TmpDetTic.Precio = DetTicket.Precio.
                END.
            END.
            FIND FIRST Cxc WHERE Cxc.Referencia = STRING(Ticket.IdTicket) NO-LOCK NO-ERROR. 
            IF AVAILABLE Cxc THEN DO:
                TOGGLE-1 = TRUE.
                DISPLAY TOGGLE-1 WITH FRAME {&FRAME-NAME}.
            END.
                
        END.
    END.
    {&OPEN-QUERY-BROWSE-3}
    REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
    RELEASE DetTicket.
    RELEASE Ticket.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnBoraAnte
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnBoraAnte C-Win
ON CHOOSE OF BtnBoraAnte IN FRAME DEFAULT-FRAME /* Borrar */
DO:
    FIND CURRENT TmpTic SHARE-LOCK NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        IF TmpTic.modif <> 0 THEN DO:
            MESSAGE "¿Descartar cambion en Ticket: " + STRING(TmpTic.folioTicket) + "?"
                VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
            IF resp THEN DO:
                DELETE TmpTic.

                iAcampo = 1.
                {&OPEN-QUERY-BROWSE-3}
                APPLY "VALUE-CHANGED" TO BROWSE-3 IN FRAME DEFAULT-FRAME.
                {&OPEN-QUERY-BROWSE-4}
            END.
        END.
    END.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCEFA
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCEFA C-Win
ON CHOOSE OF BtnCEFA IN FRAME DEFAULT-FRAME /* CE */
DO:
    cAgreg = "".
    CASE iAcampo:
        WHEN 1 THEN
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME DEFAULT-FRAME. 
        WHEN 2 THEN
            DISPLAY DECIMAL(cAgreg) @ FBtCj WITH FRAME DEFAULT-FRAME.
        WHEN 3 THEN
            DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME DEFAULT-FRAME.
        WHEN 5 THEN
            DISPLAY DECIMAL(cAgreg) @ FEfectivo WITH FRAME DEFAULT-FRAME.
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
            IF Cliente.IdCliente <> 1 THEN DO:
                ENABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
                DISABLE BtnCliente WITH FRAME DEFAULT-FRAME.
            END.
        END.
        {&OPEN-QUERY-BROWSE-3}
        REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
    END.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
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
            IF Cliente.IdCliente <> 1 THEN DO:
                ENABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
                DISABLE BtnCliente WITH FRAME DEFAULT-FRAME.
            END.
        END.
        {&OPEN-QUERY-BROWSE-3}
        REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
    END.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnConsPre
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnConsPre C-Win
ON CHOOSE OF BtnConsPre IN FRAME DEFAULT-FRAME /* Consulta */
DO:
    cConCod = ?.
    RUN DialConsPre.w.
    IF cConCod <> ? THEN DO:
        DISPLAY cConCod @ FCodigo WITH FRAME DEFAULT-FRAME.
        APPLY "RETURN" TO FCodigo IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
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
    END.
    ELSE 
        RETURN NO-APPLY.

    /*RUN Renumera.*/

    {&OPEN-QUERY-BROWSE-4}
    APPLY "END" TO BROWSE-4 IN FRAME DEFAULT-FRAME.
    RUN Calc.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnEmp
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnEmp C-Win
ON CHOOSE OF BtnEmp IN FRAME DEFAULT-FRAME /* Cambiar */
DO:
    DEFINE VARIABLE trec AS RECID      NO-UNDO.
    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        iEmple = 0.
        RUN DialEmp.w.
        FIND FIRST empleado WHERE empleado.IdEmple = iEmple NO-LOCK NO-ERROR.
        IF AVAILABLE empleado THEN DO:
            UPDATE TmpTic.IdEmple = empleado.IdEmple
                TmpTic.NomEmp = empleado.Nombre.
            DISPLAY empleado.Nombre @ FEmp WITH FRAME DEFAULT-FRAME.
        END.
        trec = RECID(TmpTic).

        {&OPEN-QUERY-BROWSE-3}
        REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
        APPLY "VALUE-CHANGED" TO BROWSE-3 IN FRAME DEFAULT-FRAME.
        {&OPEN-QUERY-BROWSE-4}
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
            APPLY "MOUSE-SELECT-CLICK" TO FBtCj IN FRAME DEFAULT-FRAME.
            /*APPLY "ENTRY" TO FBtCj IN FRAME DEFAULT-FRAME.*/
            RETURN NO-APPLY.
        END.
        WHEN 2 THEN DO:
            APPLY "MOUSE-SELECT-CLICK" TO FPrecio IN FRAME DEFAULT-FRAME.
            /*APPLY "ENTRY" TO FPrecio IN FRAME DEFAULT-FRAME.*/
            RETURN NO-APPLY.
        END.
        WHEN 3 THEN DO:
            IF iModif = 1 THEN DO:
                FIND CURRENT TmpDetTic NO-ERROR.
                IF AVAILABLE TmpDetTic THEN DO:
                    trec = RECID(TmpDetTic).
                    IF DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME) <> 0 THEN DO:
                        UPDATE TmpDetTic.Cantidad  = DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME) / DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                            TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
                    END.
                    ELSE DO:
                        UPDATE TmpDetTic.Cantidad  = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                            TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
                    END.
                END.
            
                ilot = 0.
                dTara = 0.
                cAgreg = "".
                DISPLAY "" @ FVar
                    0 @ FCantidad
                    0 @ FBtCj
                    0 @ FPrecio WITH FRAME DEFAULT-FRAME.
                FCantidad:FGCOLOR = 0.
                FBtCj:FGCOLOR = 0.
                FPrecio:FGCOLOR = 0.
                iModif = 0.
                {&OPEN-QUERY-BROWSE-4}
                /*REPOSITION BROWSE-4 TO RECID trec NO-ERROR.*/
                RUN UltRegBrw.
                RUN Calc. 
                APPLY "ENTRY" TO FCodigo IN FRAME DEFAULT-FRAME.
                RETURN NO-APPLY.
            END.
            ELSE DO:
                APPLY "CHOOSE" TO BtnListo IN FRAME DEFAULT-FRAME.
                RETURN NO-APPLY.
            END.
        END.

    END CASE.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    ASSIGN RADIO-SET-1.
    DEFINE VARIABLE hora AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iReg AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iTic AS INTEGER    NO-UNDO.
    DEFINE VARIABLE lPag AS LOGICAL INITIAL FALSE   NO-UNDO.
    DEFINE VARIABLE iPaga AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iCuentTic AS INTEGER    NO-UNDO.

    hora = TIME.
    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO: /* verifica que haya un ticket */ 
        iReg = 0.
        FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket: /* verifica que el ticket tenga registros */
            iReg = iReg + 1.
            IF TmpDetTic.Precio = 0 OR TmpDetTic.Cantidad = 0 THEN DO:
                MESSAGE "Se encontro un artículo sin precio" SKIP "Ajuste el precio antes de guardar."
                    VIEW-AS ALERT-BOX ERROR BUTTONS OK.
                APPLY "CHOOSE" TO BtnModifica IN FRAME DEFAULT-FRAME.
                RETURN NO-APPLY.
            END.
        END.

        RUN Calc.
        IF TmpTic.modif = 0 THEN DO: /* si el ticket es nuevo */
            
            IF iReg = 0 THEN
                RETURN NO-APPLY. /* si el ticket no tiene sale */
            ELSE DO: /* comienza a grabar ticket nuevo */
                RUN ObtenSiguiente.p (INPUT "Ticket", OUTPUT sigue).
                RUN octd.p (INPUT giCajon, OUTPUT SigDia).
                CREATE Ticket.
                ASSIGN Ticket.IdTicket  = sigue
                    Ticket.folioTicket = sigdia + 1
                    Ticket.Fecha = DATE(Ffecha:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                    Ticket.Hora = hora
                    Ticket.IdCliente = TmpTic.IdCliente
                    Ticket.IVA = 0
                    Ticket.IdEmple = TmpTic.IdEmple
                    Ticket.IdEmpresa = 1
                    Ticket.TOTAL = DECIMAL(FTotal:SCREEN-VALUE)
                    Ticket.Efectivo = DECIMAL(FEfectivo:SCREEN-VALUE)
                    Ticket.Copia = 0
                    Ticket.IdCajon = giCajon
                    Ticket.Stat = 1.
                IF LOGICAL(TOGGLE-1:SCREEN-VALUE IN FRAME {&FRAME-NAME}) THEN
                    UPDATE Ticket.Credito = 1.
                ELSE 
                    UPDATE Ticket.Credito = 0.

        
                RUN IncrementaSiguiente.p (INPUT "Ticket").
            
                FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket SHARE-LOCK: /* graba detalle ticket nuevo */
                    CREATE DetTicket.
                    ASSIGN DetTicket.IdTicket = Ticket.IdTicket
                        DetTicket.BTCJ = TmpDetTic.BTCJ
                        DetTicket.IdArticulo = TmpDetTic.IdArticulo
                        DetTicket.IdLote = TmpDetTic.IdLote
                        DetTicket.Cantidad = TmpDetTic.Cantidad
                        DetTicket.Precio = TmpDetTic.Precio
                        DetTicket.Tara = TmpDetTic.Tara.

                    DELETE TmpdetTic.

                    /*RUN AfectaKardex.p (articulo, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
                    RUN AfectaKardex.p (DetTicket.IdLote, DetTicket.Cantidad, TODAY, 50, Ticket.IdCliente, STRING(DetTicket.IdTicket), DetTicket.Precio, 0).

                END.
                
                IF LOGICAL(TOGGLE-1:SCREEN-VALUE IN FRAME DEFAULT-FRAME) THEN DO:
                    /*Run RegistraCxc.p (Cliente, FEleab, FecVenta, Referencia, importe, tipo(cargo 1-Abobo 2)*/ 
                    Run RegistraCxc.p (Ticket.IdCliente, TODAY, Ticket.Fecha, Ticket.IdTicket, Ticket.Total, 1, "Venta").
                    lPag = TRUE.
                    iPaga = Ticket.IdTicket.
                    /*RUN Imprime3 (Ticket.IdTicket).*/
                END.
                ELSE DO:
                    /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
                    RUN InsCaja.p (INPUT Ticket.Total, string(Ticket.IdTicket), Ticket.Fecha, Ticket.Hora, giCajon, 1).
                END.
                
                iTic = Ticket.IdTicket. 
                /*RUN Imprime1 (Ticket.IdTicket).*/
               
            END. /* terminan de Grabar ticket nuevo */
        END. /* if TmpTic.modif */
        ELSE DO: /* comienza a grabar ticket modificado */
            FIND FIRST Ticket WHERE Ticket.IdTicket = TmpTic.IdTicket SHARE-LOCK NO-ERROR.
            IF AVAILABLE Ticket THEN DO:
                UPDATE Ticket.Hora = hora
                    Ticket.IdCliente = TmpTic.IdCliente
                    Ticket.Stat = 1
                    Ticket.TOTAL = DECIMAL(FTotal:SCREEN-VALUE)
                    Ticket.Efectivo = DECIMAL(FEfectivo:SCREEN-VALUE).
                IF LOGICAL(TOGGLE-1:SCREEN-VALUE IN FRAME {&FRAME-NAME}) THEN
                    UPDATE Ticket.Credito = 1.
                ELSE 
                    UPDATE Ticket.Credito = 0.
                
                FOR EACH DetTicket WHERE DetTicket.IdTicket = Ticket.IdTicket SHARE-LOCK: /* borra los registros del tic anterior */
                    DELETE DetTicket.
                END.

                FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket SHARE-LOCK:
                    CREATE DetTicket.
                    ASSIGN DetTicket.IdTicket = Ticket.IdTicket
                        DetTicket.IdArticulo = TmpDetTic.IdArticulo
                        DetTicket.IdLote = TmpDetTic.IdLote
                        DetTicket.Cantidad = TmpDetTic.Cantidad
                        DetTicket.BTCJ = TmpDetTic.BTCJ
                        DetTicket.Precio = TmpDetTic.Precio.
                    DELETE TmpdetTic.
                END.

                IF LOGICAL(TOGGLE-1:SCREEN-VALUE IN FRAME DEFAULT-FRAME) THEN DO:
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
                    Run RegistraCxc.p (Ticket.IdCliente, TODAY, Ticket.Fecha, Ticket.IdTicket, Ticket.Total, 1, "Venta").
                    IF Ticket.Pago <> 0 THEN
                        RUN InsCaja.p (INPUT Ticket.Pago, string(Ticket.IdTicket), Ticket.Fecha, Ticket.Hora, giCajon, 1).
                    lPag = TRUE.
                    iPaga = Ticket.IdTicket.
                    /*RUN Imprime3 (Ticket.IdTicket).*/
                END.
                ELSE DO:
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
            /*RUN Imprime1 (iTic).*/

        END. /* else TmpTic.modif */

        
    END. /* if available TmpTic*/

    /* terminada la transaccion imprime */
    MESSAGE "¿Imprimir el ticket de venta?"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE respu AS LOG.
    IF respu THEN DO:
        IF lPag THEN
            RUN Imprime3 (iPaga).
        RUN Imprime1 (iTic).
        IF RADIO-SET-1 = 2 THEN DO:
            IF lPag THEN
                RUN Imprime3 (iPaga).
            RUN Imprime1 (iTic).
        END.
        IF RADIO-SET-1 = 3 THEN DO:
            IF lPag THEN DO:
                RUN Imprime3 (iPaga).
                RUN Imprime3 (iPaga).
            END.
            RUN Imprime1 (iTic).
            RUN Imprime1 (iTic).
        END.
        /* abre cajon */
        OUTPUT TO PRINTER.
        PUT CONTROL  CHR(27) + CHR(112) + CHR(48) + CHR(55) + CHR(121).
        OUTPUT CLOSE.
    END.
    
    DELETE Tmptic.
    TOGGLE-1 = FALSE.
    RADIO-SET-1 = 1.
    iEmple = 0.
    DISPLAY "" @ FEmp
        0 @ FEfectivo
        0 @ FCambio
        TOGGLE-1 
        RADIO-SET-1 WITH FRAME {&FRAME-NAME}.
    DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.

    RELEASE Inventario.
    DELETE WIDGET-POOL "Variedad" NO-ERROR.
    ilot = 0.
    dTara = 0.
    cAgreg = "".
    DISPLAY "" @ FVar
        0 @ FCantidad
        0 @ FBtCj
        TODAY @ Ffecha
        0 @ FPrecio WITH FRAME DEFAULT-FRAME.
    FCantidad:FGCOLOR = 0.
    FBtCj:FGCOLOR = 0.
    FPrecio:FGCOLOR = 0.
    FEfectivo:FGCOLOR = 0.
    {&OPEN-QUERY-BROWSE-3}
    {&OPEN-QUERY-BROWSE-4}

    iCuentTic = 0.
    FOR EACH tmptic WHERE TmpTic.IdCajon = giCajon NO-LOCK:
        iCuentTic = iCuentTic + 1.
    END.
    IF iCuentTic = 0 THEN
        APPLY "CHOOSE" TO BtnNuevo IN FRAME DEFAULT-FRAME.

    RUN calc.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnLista
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnLista C-Win
ON CHOOSE OF BtnLista IN FRAME DEFAULT-FRAME /* Pedido */
DO:
    DEFINE VARIABLE hora AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iReg AS INTEGER    NO-UNDO.

    hora = TIME.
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
                Ticket.Hora = hora
                Ticket.IdCajon = giCajon
                Ticket.IdEmpresa = 1
                Ticket.IdCliente = TmpTic.IdCliente
                Ticket.IVA = 0
                Ticket.TOTAL = DECIMAL(FTotal:SCREEN-VALUE)
                Ticket.Copia = 0
                Ticket.Stat = 1.
    
            RUN IncrementaSiguiente.p (INPUT "Ticket").
            
            FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket SHARE-LOCK: /* graba detalle ticket nuevo */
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
                TmpTic.folioTicket = Ticket.folioTicket
                TmpTic.Fecha = Ticket.Fecha
                TmpTic.NomCli =  TmpTic.NomCli + " Pedido"
                TmpTic.modif = 1.
            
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
    DEFINE VARIABLE dResulta AS DECIMAL    NO-UNDO.
    DEFINE VARIABLE iOrden AS INTEGER    NO-UNDO.

    IF iModif = 1 THEN DO:
        FIND CURRENT TmpDetTic NO-ERROR.
        IF AVAILABLE TmpDetTic THEN DO:
            trec = RECID(TmpDetTic).
            IF DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME) <> 0 THEN DO:
                UPDATE TmpDetTic.Cantidad  = DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME) / DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                    TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                    TmpDetTic.BTCJ  = 0
                    TmpDetTic.IdLote = Inventario.IdLote.
            END.
            ELSE DO:
                UPDATE TmpDetTic.Cantidad  = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                    TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                    TmpDetTic.BTCJ  = 0
                    TmpDetTic.IdLote = Inventario.IdLote.
            END.
            /*UPDATE TmpDetTic.Cantidad  = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                TmpDetTic.BTCJ  = 0
                /*= DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME)*/
                TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                TmpDetTic.IdLote = Inventario.IdLote.*/
        END.
    
        ilot = 0.
        dTara = 0.
        cAgreg = "".
        DISPLAY "" @ FVar
            0 @ FCantidad
            0 @ FBtCj
            0 @ FPrecio WITH FRAME DEFAULT-FRAME.
        iModif = 0.
        FCantidad:FGCOLOR = 0.
        FBtCj:FGCOLOR = 0.
        FPrecio:FGCOLOR = 0.
        {&OPEN-QUERY-BROWSE-4}
        REPOSITION BROWSE-4 TO RECID trec NO-ERROR.
        RUN Calc. 
        APPLY "ENTRY" TO FCodigo IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
    END.
    ELSE DO:
        /* Busca el último en orden */
        iOrden = INTEGER(FArti:SCREEN-VALUE) + 1.

        IF DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME) = 0 THEN DO:
            /*DISPLAY Inventario.PrecioCB @ FPrecio WITH FRAME {&FRAME-NAME}.*/
        END.
        FIND FIRST Inventario WHERE Inventario.IdLote = ilot NO-LOCK NO-ERROR.
        IF AVAILABLE Inventario THEN DO:
            FIND FIRST Articulo WHERE Articulo.IdArticulo = Inventario.IdArticulo NO-LOCK.
            CREATE TmpDetTic.
            ASSIGN TmpDetTic.IdTicket = TmpTic.IdTicket
                TmpDetTic.Arti = Articulo.Nombre + " " + Inventario.Variedad
                TmpDetTic.IdArticulo = Inventario.IdArticulo
                TmpDetTic.Tara = dTara
                TmpDetTic.IdLote = ilot
                TmpDetTic.OrdenL = iOrden.
            IF iCamPre = 1 THEN DO:
                IF DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME) <> 0 THEN DO:
                    UPDATE TmpDetTic.Cantidad = DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME) / DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                        TmpDetTic.BTCJ = 0
                        TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
                END.
                ELSE DO:
                    UPDATE TmpDetTic.Cantidad = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                        TmpDetTic.BTCJ = 0
                        TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME).

                END.
                iCamPre = 0.
            END.
            ELSE DO:
                IF DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME) <> 0 THEN DO:
                    UPDATE TmpDetTic.Cantidad = DECIMAL(FBtCj:SCREEN-VALUE IN FRAME DEFAULT-FRAME) / DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                        TmpDetTic.BTCJ = 0
                        TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME).
                END.
                ELSE DO:
                    UPDATE TmpDetTic.Cantidad = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                        TmpDetTic.BTCJ = 0
                        TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME DEFAULT-FRAME).

                END.
            END.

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
            0 @ FCantidad
            0 @ FBtCj
            0 @ FPrecio WITH FRAME DEFAULT-FRAME.
        FCantidad:FGCOLOR = 0.
        FBtCj:FGCOLOR = 0.
        FPrecio:FGCOLOR = 0.
        {&OPEN-QUERY-BROWSE-4}
        BROWSE-4:MOVE-TO-BOTTOM() IN FRAME DEFAULT-FRAME.
        /*REPOSITION BROWSE-4 TO RECID trec NO-ERROR.*/
        RUN UltRegBrw.
        RUN Calc.
        APPLY "ENTRY" TO FCodigo IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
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
            /*TmpDetTic.BTCJ @ FBtCj*/
            TmpDetTic.Cantidad @ FCantidad
            TmpDetTic.Precio @ FPrecio WITH FRAME DEFAULT-FRAME.
        iAcampo = 1.
        iModif = 1.

        FIND FIRST inventario WHERE Inventario.IdLote = TmpDetTic.IdLote NO-LOCK NO-ERROR.
        

        DELETE WIDGET-POOL "Variedad" NO-ERROR.
        ilot = 0.
        dTara = 0.
        cAgreg = "".

        APPLY "ENTRY" TO FCantidad IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
    END.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNuevo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNuevo C-Win
ON CHOOSE OF BtnNuevo IN FRAME DEFAULT-FRAME /* Nuevo */
DO:
    DEFINE VARIABLE trec AS RECID      NO-UNDO.
    DEFINE VARIABLE sigTmp AS INTEGER    NO-UNDO.

    /* busca el siguiente folio del cajón */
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

    /* guarda el ticket en la tabla temporal */
    RUN ObtenSiguiente.p (INPUT "TmpTic", OUTPUT sigTmp).
    CREATE TmpTic.
    ASSIGN TmpTic.IdTicket = sigTmp + 1
        TmpTic.folioTicket = sigtic
        TmpTic.IdCajon = giCajon
        TmpTic.Fecha = date(Ffecha:SCREEN-VALUE)
        TmpTic.IdCliente = 1.
    RUN IncrementaSiguiente.p (INPUT "TmpTic").

    trec = RECID(TmpTic).
    FIND FIRST Cliente WHERE Cliente.IdCliente = 1 NO-LOCK.
    UPDATE TmpTic.NomCli = Cliente.Nombre.

    /* prepara los valores de captura */
    iAcampo = 1.
    {&OPEN-QUERY-BROWSE-3}
    REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
    APPLY "VALUE-CHANGED" TO BROWSE-3 IN FRAME DEFAULT-FRAME.
    {&OPEN-QUERY-BROWSE-4}
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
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
        WHEN 1 THEN
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME DEFAULT-FRAME.
        WHEN 2 THEN
            DISPLAY DECIMAL(cAgreg) @ FBtCj WITH FRAME DEFAULT-FRAME.
        WHEN 3 THEN
            DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME DEFAULT-FRAME.
        WHEN 5 THEN
            DISPLAY DECIMAL(cAgreg) @ FEfectivo WITH FRAME DEFAULT-FRAME.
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
    DEFINE VAR vd-capturapeso AS CHAR FORMAT "X(50)" NO-UNDO. 
    DEFINE VARIABLE dPeso AS DECIMAL FORMAT ">,>>9.999"    NO-UNDO.

    /*inicia la bandera de error*/
    ERROR-STATUS:ERROR = FALSE.

    /* abre el puerto de comunicación */
    IF NOT chCtrlFrame:MSComm1:PortOpen THEN 
        ASSIGN chCtrlFrame:MSComm1:PortOpen = TRUE NO-ERROR.

    IF ERROR-STATUS:ERROR THEN 
        RETURN NO-APPLY.              
    
    /* envia los parametros */
    ASSIGN chCtrlFrame:MSComm1:OUTPUT = "P" 
        vd-capturapeso = chCtrlFrame:MSComm1:INPUT NO-ERROR. 

    IF ERROR-STATUS:ERROR THEN 
        RETURN NO-APPLY.
    ELSE
        dPeso = decimal(ExtraeDig(vd-capturapeso)).

    DISPLAY dPeso @ FBascu1 WITH FRAME {&FRAME-NAME}.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FBascu1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FBascu1 C-Win
ON MOUSE-SELECT-CLICK OF FBascu1 IN FRAME DEFAULT-FRAME
DO:
    DISPLAY SELF:SCREEN-VALUE @ FCantidad WITH FRAME DEFAULT-FRAME.  
    APPLY "MOUSE-SELECT-CLICK" TO FCantidad IN FRAME DEFAULT-FRAME.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FBtCj
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FBtCj C-Win
ON MOUSE-SELECT-CLICK OF FBtCj IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 2.
    FCantidad:FGCOLOR = 0.
    FBtCj:FGCOLOR = 9.
    FPrecio:FGCOLOR = 0.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FCantidad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCantidad C-Win
ON MOUSE-SELECT-CLICK OF FCantidad IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 1.
    FCantidad:FGCOLOR = 9.
    FBtCj:FGCOLOR = 0.
    FPrecio:FGCOLOR = 0.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FCodigo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCodigo C-Win
ON RETURN OF FCodigo IN FRAME DEFAULT-FRAME
DO:
    DEFINE VARIABLE iCant AS INTEGER    NO-UNDO.
    DEFINE VARIABLE HModArt AS HANDLE     NO-UNDO.
    DEFINE VARIABLE iOrden AS INTEGER    NO-UNDO.

    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:

        iOrden = INTEGER(FArti:SCREEN-VALUE) + 1.

        FIND FIRST Articulo WHERE Articulo.CodBar = SELF:SCREEN-VALUE NO-LOCK NO-ERROR.
        IF AVAILABLE Articulo THEN DO:
            FIND FIRST Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo NO-LOCK NO-ERROR.
            IF AVAILABLE Inventario THEN DO:

                IF DECIMAL(FCantidad:SCREEN-VALUE) = 0 THEN
                    iCant = 1.
                ELSE
                    iCant = INTEGER(FCantidad:SCREEN-VALUE).
    
                FIND FIRST TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket AND TmpDetTic.IdLote = Inventario.IdLote SHARE-LOCK NO-ERROR.
                IF NOT AVAILABLE TmpDetTic THEN DO:
                    CREATE TmpDetTic.
                    ASSIGN TmpDetTic.IdTicket = TmpTic.IdTicket
                        TmpDetTic.Arti = Articulo.Nombre + " " + Inventario.Variedad
                        TmpDetTic.IdArticulo = Inventario.IdArticulo
                        TmpDetTic.Tara = 0
                        TmpDetTic.IdLote = Inventario.IdLote
                        TmpDetTic.Cantidad = iCant
                        TmpDetTic.BTCJ = 0
                        TmpDetTic.Precio = Inventario.PrecioLista
                        TmpDetTic.OrdenL = iOrden.
                END.
                ELSE DO:
                    UPDATE TmpDetTic.Cantidad = TmpDetTic.Cantidad + iCant.
                END.
                {&OPEN-QUERY-BROWSE-4}
                /*REPOSITION BROWSE-4 TO RECID trec NO-ERROR.*/
                /*RUN UltRegBrw.*/
                APPLY "END" TO BROWSE-4 IN FRAME DEFAULT-FRAME.
            END.
        END.
        ELSE DO:
            MESSAGE "No existe el artículo." SKIP "¿Desea Capturarlo?"
                VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE rspu AS LOG.
            IF rspu THEN DO:
                IF NOT VALID-HANDLE(HModArt) THEN
                    RUN CArticulos.w PERSISTEN SET HModArt.
                RUN CargaCod IN HModArt (SELF:SCREEN-VALUE).
            
                WAIT-FOR CLOSE OF HModArt.
                
            END.
        END.
    END.
    
    ilot = 0.
    dTara = 0.
    cAgreg = "".
    DISPLAY "" @ FVar "" @ FCodigo
        0 @ FCantidad 0 @ FBtCj
        0 @ FPrecio WITH FRAME DEFAULT-FRAME.
    iModif = 0.
    FCantidad:FGCOLOR = 0.
    FBtCj:FGCOLOR = 0.
    FPrecio:FGCOLOR = 0.
    RUN Calc. 
    APPLY "ENTRY" TO FCodigo IN FRAME DEFAULT-FRAME.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FEfectivo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FEfectivo C-Win
ON MOUSE-SELECT-CLICK OF FEfectivo IN FRAME DEFAULT-FRAME
DO:
    cAgreg = "".
    iAcampo = 5.
    FCantidad:FGCOLOR = 0.
    FBtCj:FGCOLOR = 0.
    FPrecio:FGCOLOR = 0.
    FEfectivo:FGCOLOR = 9.
    APPLY "ENTRY" TO BROWSE-4 IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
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
        /*DISPLAY -(dCambio) @ FPago WITH FRAME {&FRAME-NAME}.*/
    END.
    ELSE DO:
        /*DISPLAY 0 @ FPago WITH FRAME {&FRAME-NAME}.*/
        DISPLAY dCambio @ FCambio WITH FRAME {&FRAME-NAME}.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FPrecio
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPrecio C-Win
ON MOUSE-SELECT-CLICK OF FPrecio IN FRAME DEFAULT-FRAME
DO:
    IF DECIMAL(FCantidad:SCREEN-VALUE IN FRAME DEFAULT-FRAME) = 0 THEN DO:
        FIND FIRST Inventario WHERE Inventario.IdLote = TmpDetTic.IdLote NO-LOCK NO-ERROR.
        IF AVAILABLE Inventario THEN DO:
            DISPLAY Inventario.PrecioCB @ FPrecio WITH FRAME {&FRAME-NAME}.
        END.
    END.
    cAgreg = "".
    iAcampo = 3.
    FCantidad:FGCOLOR = 0.
    FBtCj:FGCOLOR = 0.
    FPrecio:FGCOLOR = 9.
    APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPrecio C-Win
ON VALUE-CHANGED OF FPrecio IN FRAME DEFAULT-FRAME
DO:
    iCamPre = 1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME TOGGLE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL TOGGLE-1 C-Win
ON VALUE-CHANGED OF TOGGLE-1 IN FRAME DEFAULT-FRAME /* Credito */
DO:
    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        IF LOGICAL(TOGGLE-1:SCREEN-VALUE) THEN
            UPDATE TmpTic.Credito = 1.
        ELSE
            UPDATE TmpTic.Credito = 0.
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

  cComName = OS-GETENV("COMPUTERNAME").

  /*CENTRANDO LA VENTANA*/
   ASSIGN {&WINDOW-NAME}:X = (SESSION:WIDTH-PIXELS - {&WINDOW-NAME}:WIDTH-PIXELS) / 2    
          {&WINDOW-NAME}:Y = ((SESSION:HEIGHT-PIXELS - {&WINDOW-NAME}:HEIGHT-PIXELS) - 50)  / 2. 

  FIND FIRST Cajon WHERE Cajon.IdCajon = giCajon NO-LOCK NO-ERROR.
  IF AVAILABLE cajon THEN DO:
      DISPLAY Cajon.Detalles @ FCajon WITH FRAME DEFAULT-FRAME.
  END.

  /* puerto bascula */
  FIND FIRST Configura WHERE Configura.Nombre = "Puerto Bascula" AND Configura.CPUNom = cComName NO-LOCK NO-ERROR.
  IF AVAILABLE Configura THEN DO:
      ASSIGN chCtrlFrame:MSComm1:CommPort = Configura.ParamInt NO-ERROR.
  END.

  FOR EACH TmpTic WHERE TmpTic.Fecha = TODAY AND TmpTic.IdCajon = giCajon BY base.TmpTic.folioTicket:
      iHayTick = iHayTick + 1.
      sigtic = TmpTic.folioTicket.
  END.
  
  {&OPEN-QUERY-BROWSE-3}

  RUN CargaCate.
  DISPLAY TODAY @ Ffecha
      0 @ FBascu1 WITH FRAME DEFAULT-FRAME.
  DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
  APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.

  /*ON ANY-PRINTABLE OF {&WINDOW-NAME} ANYWHERE DO:
      RUN EscribeNum (CHR(LASTKEY)).
  END.

  ON RETURN OF {&WINDOW-NAME} ANYWHERE DO:
      APPLY "CHOOSE" TO BtnEntrer IN FRAME DEFAULT-FRAME.
      RETURN NO-APPLY.
  END.

  ON "F5" OF {&WINDOW-NAME} ANYWHERE DO:
      APPLY "CHOOSE" TO BtnGuardar IN FRAME DEFAULT-FRAME.
      RETURN NO-APPLY.
  END.  */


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
      iCamPre = 0.
      cAgreg = "".
      FCantidad:FGCOLOR IN FRAME {&FRAME-NAME} = 9.
      FBtCj:FGCOLOR IN FRAME {&FRAME-NAME} = 0.
      FPrecio:FGCOLOR IN FRAME {&FRAME-NAME} = 0.
      FEfectivo:FGCOLOR IN FRAME {&FRAME-NAME} = 0.
      /*IMAGE-3:LOAD-IMAGE("PEDIDOS.JPG").*/
      DISPLAY STRING(Articulo.Nombre + " " + Inventario.Variedad) @ FVar 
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
  DEFINE VARIABLE iCuenta AS INTEGER    NO-UNDO.

  FIND CURRENT TmpTic NO-ERROR.
  IF AVAILABLE TmpTic THEN DO:
      dTot = 0.
      iCuenta = 0.
      FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket NO-LOCK:
          IF TmpDetTic.Cantidad = 0 THEN
              dTot = dTot + (TmpDetTic.BTCJ * TmpDetTic.Precio).
          ELSE 
              dTot = dTot + (TmpDetTic.Cantidad * TmpDetTic.Precio).
          iCuenta = iCuenta + 1.
      END.
    
      FIND FIRST empleado WHERE empleado.IdEmple = TmpTic.IdEmple NO-LOCK NO-ERROR.
      IF AVAILABLE empleado THEN
          DISPLAY empleado.Nombre @ FEmp WITH FRAME DEFAULT-FRAME.
      ELSE 
          DISPLAY "" @ FEmp WITH FRAME DEFAULT-FRAME.
      DISPLAY dTot @ FTotal 
          iCuenta @ FArti WITH FRAME DEFAULT-FRAME.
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

  iRow = 18.
  iCol = 6.
  
  DELETE WIDGET-POOL "Articulos" NO-ERROR.
  CREATE WIDGET-POOL "Articulos" PERSISTENT NO-ERROR.
  DELETE WIDGET-POOL "Variedad" NO-ERROR.
  CREATE WIDGET-POOL "Variedad" PERSISTENT NO-ERROR.
  
  FOR EACH Articulo WHERE Articulo.IdCategoria = INTEGER(SELF:NAME) AND Articulo.Stat > 0 AND Articulo.CodBar = "" NO-LOCK BY base.Articulo.Orden:
      iCuentaInv = 0.
      FOR EACH Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo NO-LOCK:
          IF Inventario.Stat = 1 THEN
              iCuentaInv = iCuentaInv + 1.
      END.
      IF iCuentaInv <> 0 THEN DO:

          IF Articulo.Imagen <> "" THEN DO:
              FILE-INFO:FILE-NAME = Articulo.Imagen.
              IF FILE-INFO:FULL-PATHNAME EQ ? THEN DO:
                  /* no existe el archivo crea el botón */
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
                      TAB-STOP = FALSE
                      TRIGGERS:
                        ON CHOOSE PERSISTEN RUN CargaVar IN THIS-PROCEDURE.
                      END.
                  iCol = iCol + 20.
                  IF iCol > 150 THEN DO:
                      iCol = 6.
                      iRow = iRow + 3.5.
                  END.
                  RUN Multiline.p (INPUT wh, ",").
                  ibutton = ibutton + 1.
              END.
              ELSE DO:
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
                  IF iCol > 150 THEN DO:
                      iCol = 6.
                      iRow = iRow + 3.5.
                  END.
                  wh:LOAD-IMAGE(Articulo.Imagen).
                  ibutton = ibutton + 1.
              END.
          END.
          ELSE DO:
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
                  TAB-STOP = FALSE
                  TRIGGERS:
                    ON CHOOSE PERSISTEN RUN CargaVar IN THIS-PROCEDURE.
                  END.
              iCol = iCol + 20.
              IF iCol > 150 THEN DO:
                  iCol = 6.
                  iRow = iRow + 3.5.
              END.
              /*wh:LOAD-IMAGE(Articulo.Imagen).*/
              RUN Multiline.p (INPUT wh, ",").
              ibutton = ibutton + 1.
          END.
          
      END.
  END.
  APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
  RETURN NO-APPLY.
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
  iCol = 6.
  
  DELETE WIDGET-POOL "Categoria" NO-ERROR.
  CREATE WIDGET-POOL "Categoria" PERSISTENT NO-ERROR.

  FOR EACH Categoria WHERE Categoria.Stat > 0 NO-LOCK BY Categoria.Orden:
      CREATE BUTTON wh IN WIDGET-POOL "Categoria"
          ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
          ROW = iRow
          COLUMN = iCol
          WIDTH = 18
          HEIGHT = 3
          LABEL = Categoria.Descripcion
          NAME = STRING(Categoria.IdCategoria)
          SENSITIVE = TRUE
          VISIBLE = TRUE
          TAB-STOP = FALSE
          TRIGGERS:
              ON CHOOSE PERSISTEN RUN CargaArt IN THIS-PROCEDURE.
          END.
      iCol = iCol + 20.
      IF iCol > 150 THEN DO:
          iCol = 6.
          iRow = iRow + 3.5.
      END.
      /*wh:LOAD-IMAGE(Articulo.Imagen).*/
      RUN Multiline.p (INPUT wh, ",")
      ibutton = ibutton + 1.
  END.

  APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
  RETURN NO-APPLY.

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
  DEFINE VARIABLE iCol AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE iBoton AS INTEGER    NO-UNDO.

  iRow = 37.1.
  iCol = 6.
  DELETE WIDGET-POOL "Variedad" NO-ERROR.
  CREATE WIDGET-POOL "Variedad" PERSISTENT NO-ERROR.

  FIND FIRST Articulo WHERE Articulo.IdArticulo = INTEGER(SELF:NAME) NO-LOCK NO-ERROR.
  IF AVAILABLE Articulo THEN DO:
      iBoton = 0.
      FOR EACH Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo AND Inventario.Stat = 1 NO-LOCK:
          CREATE BUTTON wh2 IN WIDGET-POOL "Variedad"
              ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
              ROW = iRow
              COLUMN = iCol
              WIDTH = 18
              HEIGHT = 3
              LABEL = Inventario.Variedad
              NAME = STRING(Inventario.IdLote)
              SENSITIVE = TRUE
              VISIBLE = TRUE
              TAB-STOP = FALSE
              TRIGGERS:
                ON CHOOSE PERSISTEN RUN AgregaArt IN THIS-PROCEDURE.
              END.
              RUN Multiline.p (INPUT wh2, ",").
          iCol = iCol + 20.
          IF iCol > 115 THEN DO:
              iCol = 6.
              iRow = iRow + 4.
          END.
          iBoton = iBoton + 1.
      END.
  END.
  IF iboton = 1 THEN DO:
     FIND FIRST Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo AND Inventario.Stat = 1 NO-LOCK NO-ERROR.
     IF AVAILABLE Inventario THEN DO:
        ilot = Inventario.IdLote.
        iACampo = 1.
        iCamPre = 0.
        cAgreg = "".
        FCantidad:FGCOLOR = 9.
        FBtCj:FGCOLOR = 0.
        FPrecio:FGCOLOR = 0.
        FEfectivo:FGCOLOR = 0.
        DISPLAY STRING(Articulo.Nombre + " " + Inventario.Variedad) @ FVar 
            Inventario.PrecioLista @ FPrecio WITH FRAME DEFAULT-FRAME.
     END. 
  END.
  ELSE DO:
      DISPLAY "" @ FVar 
             0 @ FPrecio WITH FRAME DEFAULT-FRAME.  
  END.
  APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
  RETURN NO-APPLY.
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

OCXFile = SEARCH( "Venta2W.wrx":U ).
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
ELSE MESSAGE "Venta2W.wrx":U SKIP(1)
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
  DISPLAY FCajon Ffecha FArti FEmp FCodigo FVar FCantidad FBtCj FPrecio FBascu1 
          Ftara Fbrut FCambio FTotal FEfectivo TOGGLE-1 RADIO-SET-1 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE BtnNuevo BtnAnte BROWSE-4 Ffecha BROWSE-3 BtnModifica BtnElimina 
         BtnCliente FArti BtnCliente-2 BtnConsPre BtnSalir BtnEmp FEmp FCodigo 
         FVar FCantidad FBtCj FPrecio FBascu1 BUTTON-50 BUTTON-51 BUTTON-52 
         BtnCEFA BUTTON-47 BUTTON-48 BUTTON-49 BUTTON-71 BUTTON-44 BUTTON-45 
         BUTTON-46 BtnEntrer BUTTON-53 BUTTON-54 BtnTara-2 BtnListo Ftara Fbrut 
         BntCajon FTotal FEfectivo TOGGLE-1 BtnGuardar RECT-4 RECT-5 RECT-6 
         RECT-7 RECT-8 RECT-9 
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
    END.
    WHEN 2 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FBtCj WITH FRAME DEFAULT-FRAME.
    END.
    WHEN 3 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME DEFAULT-FRAME.
        APPLY "VALUE-CHANGED" TO FPrecio IN FRAME {&FRAME-NAME}.
    END.
    WHEN 5 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FEfectivo WITH FRAME DEFAULT-FRAME.
        APPLY "VALUE-CHANGED" TO FEfectivo IN FRAME {&FRAME-NAME}.
    END.
END CASE.

APPLY "ENTRY" TO FCodigo IN FRAME {&FRAME-NAME}.
RETURN NO-APPLY.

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

  FIND FIRST Ticket WHERE Ticket.IdTicket = ipTick NO-LOCK.
  
  CId = STRING(Ticket.IdTicket).
  
  RUN  aderb\_printrb(
    "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
    "Ticket",                    /* RB-REPORT-NAME */
    cParam,                           /* RB-DB-CONNECTION */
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

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Renumera C-Win 
PROCEDURE Renumera :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE iRegis AS INTEGER    NO-UNDO.

    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        iRegis = 1.
        FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket SHARE-LOCK:
            UPDATE TmpDetTic.OrdenL = iRegis.
            iRegis = iRegis + 1.
        END.
    END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE UltRegBrw C-Win 
PROCEDURE UltRegBrw :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE lFin AS LOGICAL    NO-UNDO.

    lFin = TRUE.
    REPEAT WHILE lFin = TRUE:
        lFin = BROWSE-4:SELECT-NEXT-ROW() IN FRAME DEFAULT-FRAME.
    END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

/* ************************  Function Implementations ***************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION ExtraeDig C-Win 
FUNCTION ExtraeDig RETURN CHARACTER 
( INPUT pcString AS CHARACTER ) :
/*------------------------------------------------------------------------------
  Purpose:  
    Notes:  
------------------------------------------------------------------------------*/

    DEFINE VARIABLE iChar AS INTEGER NO-UNDO.
    DEFINE VARIABLE iAsc AS INTEGER NO-UNDO.

    DEFINE VARIABLE cTemp AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cChar AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cPunt AS LOGICAL INITIAL FALSE   NO-UNDO.

    DO iChar = 1 TO LENGTH(pcString):
        ASSIGN cChar = SUBSTRING(pcString,iChar,1)
                        iAsc = ASC(cChar).

        IF iAsc GT 47 AND
             iAsc LT 58 THEN
           cTemp = cTemp + cChar.
        IF iAsc EQ 46 AND NOT cPunt THEN DO:
            cTemp = cTemp + cChar.
            cPunt = TRUE.
        END.
    END.

    IF (cTemp GT "") EQ TRUE THEN
        RETURN cTemp.

END FUNCTION.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

