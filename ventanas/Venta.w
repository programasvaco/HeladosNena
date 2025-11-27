&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpDetTic NO-UNDO LIKE DetTicket
       FIELD Arti AS CHARACTER FORMAT "X(50)".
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

DEFINE VARIABLE ilot AS INTEGER    NO-UNDO.
DEFINE VARIABLE iMcampo AS INTEGER    NO-UNDO.
DEFINE VARIABLE iAcampo AS INTEGER    NO-UNDO.
DEFINE VARIABLE cModif AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cAgreg AS CHARACTER  NO-UNDO.
DEFINE VARIABLE iStatFA AS INTEGER    NO-UNDO.
DEFINE VARIABLE dTara AS DECIMAL    NO-UNDO.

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
&Scoped-Define ENABLED-OBJECTS Ffecha BtnNuevo BROWSE-3 BROWSE-4 BtnAgregar ~
BtnAnte BtnCliente BtnModifica BtnCliente-2 FEmp BtnEmp BtnElimina FTotal ~
Ftara TOGGLE-1 Fbrut BtnGuardar BtnLista BtnSalir RECT-1 RECT-4 
&Scoped-Define DISPLAYED-OBJECTS Ffecha FEmp FTotal Ftara TOGGLE-1 Fbrut 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnAgregar 
     LABEL "Agregar" 
     SIZE 11 BY 1.91.

DEFINE BUTTON BtnAnte 
     LABEL "Buscar" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnCliente 
     LABEL "Cliente" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnCliente-2 
     LABEL "Nvo. Cli." 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnElimina 
     LABEL "Borrar" 
     SIZE 11 BY 1.91.

DEFINE BUTTON BtnEmp 
     LABEL "Cambiar" 
     SIZE 17 BY 1.67.

DEFINE BUTTON BtnGuardar 
     LABEL "Guardar" 
     SIZE 11 BY 2.38.

DEFINE BUTTON BtnLista 
     LABEL "Pedido" 
     SIZE 11 BY 2.38.

DEFINE BUTTON BtnModifica 
     LABEL "Modifica" 
     SIZE 11 BY 1.91.

DEFINE BUTTON BtnNuevo 
     LABEL "Nuevo" 
     SIZE 10 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 11 BY 1.91.

DEFINE VARIABLE Fbrut AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1 NO-UNDO.

DEFINE VARIABLE FEmp AS CHARACTER FORMAT "X(256)":U 
     LABEL "Entrego" 
     VIEW-AS FILL-IN 
     SIZE 55 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE Ffecha AS DATE FORMAT "99/99/99":U 
     VIEW-AS FILL-IN 
     SIZE 19 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE Ftara AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1 NO-UNDO.

DEFINE VARIABLE FTotal AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.43
     FONT 9 NO-UNDO.

DEFINE RECTANGLE RECT-1
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 60 BY 8.57
     BGCOLOR 7 .

DEFINE RECTANGLE RECT-4
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 16 BY 4.29.

DEFINE VARIABLE TOGGLE-1 AS LOGICAL INITIAL no 
     LABEL "Credito" 
     VIEW-AS TOGGLE-BOX
     SIZE 13.4 BY 1.29 NO-UNDO.

DEFINE BUTTON BtnCEFA 
     LABEL "CE" 
     SIZE 10 BY 2.14
     FONT 6.

DEFINE BUTTON BtnEntrer 
     LABEL "Enter" 
     SIZE 10 BY 4.52
     FONT 6.

DEFINE BUTTON BtnListo 
     LABEL "Listo" 
     SIZE 15 BY 3.1.

DEFINE BUTTON BtnTara-2 
     LABEL "Tara" 
     SIZE 10 BY 4.52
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

DEFINE VARIABLE FBtCj AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FCantidad AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FPrecio AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 16 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FVar AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 28 BY 1.19
     FONT 9 NO-UNDO.

DEFINE IMAGE IMAGE-3
     FILENAME "adeicon/blank":U
     SIZE 38 BY 5.

DEFINE RECTANGLE RECT-2
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 109 BY 10.71.

DEFINE RECTANGLE RECT-3
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 109 BY 10.

DEFINE BUTTON BtnEntrer-2 
     LABEL "Enter" 
     SIZE 10 BY 4.52
     FONT 6.

DEFINE BUTTON BtnGraba 
     LABEL "Grabar" 
     SIZE 10 BY 4.29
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

DEFINE VARIABLE FDescripcion AS CHARACTER FORMAT "X(50)":U INITIAL "0" 
     VIEW-AS FILL-IN 
     SIZE 54 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FMBtCj AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 19 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FMCant AS DECIMAL FORMAT "->,>>,>>9.99":U INITIAL ? 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FMPrecio AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 19 BY 1.43
     FONT 9 NO-UNDO.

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
      TmpTic.NomCli COLUMN-LABEL "Cliente"
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 82 BY 10.95
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-4 C-Win _STRUCTURED
  QUERY BROWSE-4 NO-LOCK DISPLAY
      TmpDetTic.BTCJ FORMAT "->,>>>,>>9.99":U WIDTH 16.2
      TmpDetTic.Cantidad FORMAT "->,>>>,>>9.99":U WIDTH 18.2
      TmpDetTic.Arti COLUMN-LABEL "Articulo" WIDTH 58.2
      TmpDetTic.Precio FORMAT "->>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 121 BY 23.1
         FONT 9 ROW-HEIGHT-CHARS 1.52 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Ffecha AT ROW 1.24 COL 156 COLON-ALIGNED NO-LABEL
     BtnNuevo AT ROW 3.14 COL 4
     BROWSE-3 AT ROW 3.14 COL 16
     BROWSE-4 AT ROW 3.14 COL 99
     BtnAgregar AT ROW 3.14 COL 221
     BtnAnte AT ROW 5.52 COL 4
     BtnCliente AT ROW 9.1 COL 4
     BtnModifica AT ROW 9.33 COL 221
     BtnCliente-2 AT ROW 11.71 COL 4
     FEmp AT ROW 14.33 COL 17 COLON-ALIGNED
     BtnEmp AT ROW 14.33 COL 75
     BtnElimina AT ROW 15.29 COL 221
     FTotal AT ROW 17.91 COL 60 COLON-ALIGNED NO-LABEL
     Ftara AT ROW 19.1 COL 220 COLON-ALIGNED NO-LABEL
     TOGGLE-1 AT ROW 19.81 COL 62
     Fbrut AT ROW 21 COL 220 COLON-ALIGNED NO-LABEL
     BtnGuardar AT ROW 21.95 COL 35
     BtnLista AT ROW 21.95 COL 69
     BtnSalir AT ROW 23.86 COL 221
     RECT-1 AT ROW 16.71 COL 29
     RECT-4 AT ROW 18.14 COL 221
     "Total:" VIEW-AS TEXT
          SIZE 11 BY 1.19 AT ROW 18.14 COL 35
          FONT 9
     "Bruto" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 20.29 COL 222
     "Tara" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 18.38 COL 222
     "Fecha:" VIEW-AS TEXT
          SIZE 14 BY 1.19 AT ROW 1.24 COL 144
          FONT 9
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 239 BY 28.33
         FONT 6.

DEFINE FRAME FRAME-C
     FDescripcion AT ROW 1.71 COL 15 NO-LABEL
     FMCant AT ROW 3.86 COL 6 COLON-ALIGNED NO-LABEL
     FMPrecio AT ROW 3.86 COL 27 COLON-ALIGNED NO-LABEL
     FMBtCj AT ROW 3.86 COL 47 COLON-ALIGNED NO-LABEL
     BUTTON-74 AT ROW 5.76 COL 18
     BUTTON-75 AT ROW 5.76 COL 29
     BUTTON-76 AT ROW 5.76 COL 40
     BUTTON-77 AT ROW 5.76 COL 51
     BUTTON-78 AT ROW 8.14 COL 18
     BUTTON-79 AT ROW 8.14 COL 29
     BUTTON-80 AT ROW 8.14 COL 40
     BUTTON-84 AT ROW 8.14 COL 51
     BtnGraba AT ROW 8.14 COL 66
     BUTTON-81 AT ROW 10.52 COL 18
     BUTTON-82 AT ROW 10.52 COL 29
     BUTTON-83 AT ROW 10.52 COL 40
     BtnEntrer-2 AT ROW 10.52 COL 51
     BUTTON-85 AT ROW 12.91 COL 18
     BUTTON-86 AT ROW 12.91 COL 40
     "Precio" VIEW-AS TEXT
          SIZE 9 BY .62 AT ROW 3.14 COL 29
          FONT 6
     "Bt/Cj" VIEW-AS TEXT
          SIZE 6 BY .62 AT ROW 3.14 COL 49
          FONT 6
     "Cantidad" VIEW-AS TEXT
          SIZE 11 BY .62 AT ROW 3.14 COL 8
          FONT 6
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 128 ROW 8.38
         SIZE 84 BY 17.38
         TITLE "Modifica Datos".

DEFINE FRAME FRAME-A
     BtnListo AT ROW 2.19 COL 159
     FVar AT ROW 8.86 COL 114 COLON-ALIGNED NO-LABEL
     FCantidad AT ROW 11.48 COL 114 COLON-ALIGNED NO-LABEL
     FPrecio AT ROW 11.48 COL 136 COLON-ALIGNED NO-LABEL
     FBtCj AT ROW 11.48 COL 153 COLON-ALIGNED NO-LABEL
     BUTTON-50 AT ROW 12.91 COL 119
     BUTTON-51 AT ROW 12.91 COL 130
     BUTTON-52 AT ROW 12.91 COL 141
     BtnTara-2 AT ROW 12.91 COL 153
     BtnCEFA AT ROW 12.91 COL 164
     BUTTON-47 AT ROW 15.29 COL 119
     BUTTON-48 AT ROW 15.29 COL 130
     BUTTON-49 AT ROW 15.29 COL 141
     BUTTON-71 AT ROW 15.29 COL 164
     BUTTON-44 AT ROW 17.67 COL 119
     BUTTON-45 AT ROW 17.67 COL 130
     BUTTON-46 AT ROW 17.67 COL 141
     BtnEntrer AT ROW 17.67 COL 164
     BUTTON-53 AT ROW 20.05 COL 119
     BUTTON-54 AT ROW 20.05 COL 141
     IMAGE-3 AT ROW 1.95 COL 117
     RECT-2 AT ROW 1.95 COL 5
     RECT-3 AT ROW 12.67 COL 5
     "Variedad" VIEW-AS TEXT
          SIZE 11 BY .62 AT ROW 8.14 COL 117
          FONT 6
     "Precio" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 10.76 COL 138
          FONT 6
     "Kilos" VIEW-AS TEXT
          SIZE 6 BY .62 AT ROW 10.76 COL 117
          FONT 6
     "Bt / Cj" VIEW-AS TEXT
          SIZE 10 BY .62 AT ROW 10.76 COL 155
          FONT 6
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 42 ROW 3.14
         SIZE 178 BY 23.57
         TITLE "Agrega Articulo".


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
         COLUMN             = 12.6
         ROW                = 4.29
         HEIGHT             = 28.33
         WIDTH              = 239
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
/* REPARENT FRAME */
ASSIGN FRAME FRAME-A:FRAME = FRAME DEFAULT-FRAME:HANDLE
       FRAME FRAME-C:FRAME = FRAME DEFAULT-FRAME:HANDLE.

/* SETTINGS FOR FRAME DEFAULT-FRAME
                                                                        */
/* BROWSE-TAB BROWSE-3 BtnNuevo DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-4 FRAME-A DEFAULT-FRAME */
ASSIGN 
       Fbrut:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FEmp:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       Ffecha:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       Ftara:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FRAME FRAME-A
                                                                        */
/* SETTINGS FOR FRAME FRAME-C
                                                                        */
/* SETTINGS FOR FILL-IN FDescripcion IN FRAME FRAME-C
   ALIGN-L                                                              */
ASSIGN 
       FDescripcion:READ-ONLY IN FRAME FRAME-C        = TRUE.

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
"TmpTic.folioTicket" "Ticket" ? "integer" ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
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
"TmpDetTic.BTCJ" ? ? "decimal" ? ? ? ? ? ? no ? no no "16.2" yes no no "U" "" ""
     _FldNameList[2]   > Temp-Tables.TmpDetTic.Cantidad
"TmpDetTic.Cantidad" ? ? "decimal" ? ? ? ? ? ? no ? no no "18.2" yes no no "U" "" ""
     _FldNameList[3]   > "_<CALC>"
"TmpDetTic.Arti" "Articulo" ? ? ? ? ? ? ? ? no ? no no "58.2" yes no no "U" "" ""
     _FldNameList[4]   = Temp-Tables.TmpDetTic.Precio
     _Query            is OPENED
*/  /* BROWSE BROWSE-4 */
&ANALYZE-RESUME

 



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
    IF TmpTic.IdCliente <> 1 THEN
        ENABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
    ELSE
        DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
    RUN Calc.
    {&OPEN-QUERY-BROWSE-4}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-3 C-Win
ON VALUE-CHANGED OF BROWSE-3 IN FRAME DEFAULT-FRAME
DO:
    IF TmpTic.IdCliente <> 1 THEN
        ENABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
    ELSE
        DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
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


&Scoped-define SELF-NAME BtnAgregar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAgregar C-Win
ON CHOOSE OF BtnAgregar IN FRAME DEFAULT-FRAME /* Agregar */
DO:
    CASE iStatFA:
        WHEN 0 THEN DO:
            FIND CURRENT TmpTic NO-ERROR.
            IF AVAILABLE TmpTic THEN DO:
                FRAME FRAME-A:HIDDEN = FALSE.
                
                RUN CargaArt.
                iAcampo = 1.
                iStatFA = 1.
                APPLY "ENTRY" TO FCantidad IN FRAME FRAME-A.
                RETURN NO-APPLY.
            END.
        END.
        WHEN 1 THEN DO:
            RELEASE Inventario.
            DELETE WIDGET-POOL "Variedad" NO-ERROR.
            ilot = 0.
            dTara = 0.
            cAgreg = "".
            DISPLAY "" @ FVar
                0 @ FCantidad
                0 @ FBtCj
                0 @ FPrecio WITH FRAME FRAME-A.
            FRAME FRAME-A:HIDDEN = TRUE.
            iStatFA = 0.
        END.
    END CASE.
    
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
                    TmpDetTic.BTCJ = DetTicket.BTCJ
                    TmpDetTic.IdTicket = DetTicket.IdTicket
                    TmpDetTic.Tara = DetTicket.Tara
                    TmpDetTic.Arti = Articulo.Nombre + " " + Inventario.Variedad
                    TmpDetTic.IdArticulo = DetTicket.IdArticulo
                    TmpDetTic.IdLote = DetTicket.IdLote
                    TmpDetTic.Precio = DetTicket.Precio.
            END.
        END.
        FIND FIRST Cxc WHERE Cxc.Referencia = STRING(Ticket.IdTicket) NO-LOCK NO-ERROR. 
        IF AVAILABLE Cxc THEN DO:
            TOGGLE-1 = TRUE.
            DISPLAY TOGGLE-1 WITH FRAME {&FRAME-NAME}.
        END.
            
    END.
    {&OPEN-QUERY-BROWSE-3}
    REPOSITION BROWSE-3 TO RECID trec NO-ERROR.
    RELEASE DetTicket.
    RELEASE Ticket.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME BtnCEFA
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCEFA C-Win
ON CHOOSE OF BtnCEFA IN FRAME FRAME-A /* CE */
DO:
    cAgreg = "".
    CASE iAcampo:
        WHEN 1 THEN
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME FRAME-A. 
        WHEN 2 THEN
            DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME FRAME-A.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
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


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME BtnEntrer
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnEntrer C-Win
ON CHOOSE OF BtnEntrer IN FRAME FRAME-A /* Enter */
DO:
    DEFINE VARIABLE dResulta AS DECIMAL    NO-UNDO.

    CASE iAcampo:
        WHEN 1 THEN DO:
            IF dTara <> 0 THEN DO:
                dResulta = dTara - DECIMA(FCantidad:SCREEN-VALUE IN FRAME FRAME-A).
                DISPLAY dResulta @ FCantidad WITH FRAME FRAME-A.
            END.
            APPLY "MOUSE-SELECT-CLICK" TO FPrecio IN FRAME FRAME-A.
            APPLY "ENTRY" TO FPrecio IN FRAME FRAME-A.
            RETURN NO-APPLY.
        END.
        WHEN 2 THEN DO:
            APPLY "MOUSE-SELECT-CLICK" TO FBtCj IN FRAME FRAME-A.
            APPLY "ENTRY" TO FBtCj IN FRAME FRAME-A.
            RETURN NO-APPLY.
        END.
        WHEN 3 THEN DO:
            APPLY "CHOOSE" TO BtnListo IN FRAME FRAME-A.
            RETURN NO-APPLY.
        END.

    END CASE.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-C
&Scoped-define SELF-NAME BtnEntrer-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnEntrer-2 C-Win
ON CHOOSE OF BtnEntrer-2 IN FRAME FRAME-C /* Enter */
DO:
    DEFINE VARIABLE dResulta AS DECIMAL    NO-UNDO.

    CASE iMcampo:
        WHEN 1 THEN DO:
            APPLY "MOUSE-SELECT-CLICK" TO FMPrecio IN FRAME FRAME-C.
            APPLY "ENTRY" TO FMPrecio IN FRAME FRAME-C.
            RETURN NO-APPLY.
        END.
        WHEN 2 THEN DO:
            APPLY "MOUSE-SELECT-CLICK" TO FMBtCj IN FRAME FRAME-C.
            APPLY "ENTRY" TO FMBtCj IN FRAME FRAME-C.
            RETURN NO-APPLY.
        END.
        WHEN 3 THEN DO:
            APPLY "CHOOSE" TO BtnGraba IN FRAME FRAME-C.
            RETURN NO-APPLY.
        END.

    END CASE.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGraba
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGraba C-Win
ON CHOOSE OF BtnGraba IN FRAME FRAME-C /* Grabar */
DO:
    DEFINE VARIABLE trec AS RECID      NO-UNDO.
    
    FIND CURRENT TmpDetTic NO-ERROR.
    IF AVAILABLE TmpDetTic THEN DO:
        trec = RECID(TmpDetTic).
        UPDATE TmpDetTic.Cantidad  = DECIMAL(FMCant:SCREEN-VALUE IN FRAME FRAME-C)
            TmpDetTic.BTCJ  = DECIMAL(FMBtCj:SCREEN-VALUE IN FRAME FRAME-C)
            TmpDetTic.Precio = DECIMAL(FMPrecio:SCREEN-VALUE IN FRAME FRAME-C).
    END.

    FRAME FRAME-C:HIDDEN = TRUE.

    {&OPEN-QUERY-BROWSE-4}
    REPOSITION BROWSE-4 TO RECID trec NO-ERROR.
    RUN Calc.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE iReg AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iTic AS INTEGER    NO-UNDO.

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
                RUN octd.p (OUTPUT sigdia).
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
                    Ticket.Stat = 1.
        
                RUN IncrementaSiguiente.p (INPUT "Ticket").
            
                FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket NO-LOCK: /* graba detalle ticket nuevo */
                    CREATE DetTicket.
                    ASSIGN DetTicket.IdTicket = Ticket.IdTicket
                        DetTicket.BTCJ = TmpDetTic.BTCJ
                        DetTicket.IdArticulo = TmpDetTic.IdArticulo
                        DetTicket.IdLote = TmpDetTic.IdLote
                        DetTicket.Cantidad = TmpDetTic.Cantidad
                        DetTicket.Precio = TmpDetTic.Precio.
                    DELETE TmpdetTic.

                    /*RUN AfectaKardex.p (articulo, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
                    RUN AfectaKardex.p (DetTicket.IdLote, DetTicket.Cantidad, TODAY, 50, Ticket.IdCliente, STRING(DetTicket.IdTicket), DetTicket.Precio, 0).

                END.
                
                IF LOGICAL(TOGGLE-1:SCREEN-VALUE IN FRAME DEFAULT-FRAME) THEN DO:
                    /*Run RegistraCxc.p (Cliente, FEleab, FecVenta, Referencia, importe, tipo(cargo 1-Abobo 2)*/ 
                    Run RegistraCxc.p (Ticket.IdCliente, TODAY, Ticket.Fecha, Ticket.IdTicket, Ticket.Total, 1).
                    RUN Imprime3 (Ticket.IdTicket).
                END.
                ELSE DO:
                    /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
                    RUN InsCaja.p (INPUT Ticket.Total, string(Ticket.IdTicket), Ticket.Fecha, Ticket.Hora, 1, 1).
                END.
                
                RUN Imprime1 (Ticket.IdTicket).
        
                DELETE Tmptic.
                TOGGLE-1 = FALSE.
                DISPLAY TOGGLE-1 WITH FRAME {&FRAME-NAME}.
                DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.
                {&OPEN-QUERY-BROWSE-3}
                {&OPEN-QUERY-BROWSE-4}
                RUN calc.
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
                END.

                /*IF LOGICAL(TOGGLE-1:SCREEN-VALUE IN FRAME DEFAULT-FRAME) THEN DO:
                    /*Run RegistraCxc.p (Cliente, FEleab, FecVenta, Referencia, importe, tipo(cargo 1-Abobo 2)*/ 
                    Run RegistraCxc.p (Ticket.IdCliente, TODAY, Ticket.Fecha, Ticket.IdTicket, Ticket.Total, 1).
                END.
                ELSE DO:
                    /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
                    RUN InsCaja.p (INPUT Ticket.Total, string(Ticket.IdTicket), Ticket.Fecha, Ticket.Hora, 1, 1).
                END.*/
                iTic = Ticket.IdTicket.
            END. /* termina de guardar ticket modificado */

            RELEASE Ticket.
            RUN Imprime1 (iTic).
        
            DELETE Tmptic.
    
            {&OPEN-QUERY-BROWSE-3}
            {&OPEN-QUERY-BROWSE-4}
            RUN calc.
        END. /* else TmpTic.modif */
    END. /* if available TmpTic*/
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
            RUN octd.p (OUTPUT sigdia).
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


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME BtnListo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnListo C-Win
ON CHOOSE OF BtnListo IN FRAME FRAME-A /* Listo */
DO:
    DEFINE VARIABLE trec AS RECID      NO-UNDO.
    FIND FIRST Inventario WHERE Inventario.IdLote = ilot NO-LOCK NO-ERROR.
    IF AVAILABLE Inventario THEN DO:
        FIND FIRST Articulo WHERE Articulo.IdArticulo = Inventario.IdArticulo NO-LOCK.
        CREATE TmpDetTic.
        ASSIGN TmpDetTic.Cantidad = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME FRAME-A)
            TmpDetTic.BTCJ = DECIMAL(FBtCj:SCREEN-VALUE IN FRAME FRAME-A)
            TmpDetTic.IdTicket = TmpTic.IdTicket
            TmpDetTic.Arti = Articulo.Nombre + " " + Inventario.Variedad
            TmpDetTic.IdArticulo = Inventario.IdArticulo
            TmpDetTic.IdLote = ilot
            TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE IN FRAME FRAME-A).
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
        0 @ FPrecio WITH FRAME FRAME-A.

    FRAME FRAME-A:HIDDEN = TRUE.
    iStatFA = 0.
    
    {&OPEN-QUERY-BROWSE-4}
    REPOSITION BROWSE-4 TO RECID trec NO-ERROR.
    RUN Calc.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnModifica
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnModifica C-Win
ON CHOOSE OF BtnModifica IN FRAME DEFAULT-FRAME /* Modifica */
DO:
    FIND CURRENT TmpDetTic NO-ERROR.
    IF AVAILABLE TmpDetTic THEN DO:
        FRAME FRAME-C:HIDDEN = FALSE.

        DISPLAY TmpDetTic.Arti @ FDescripcion
            TmpDetTic.BTCJ @ FMBtCj
            TmpDetTic.Cantidad @ FMCant
            TmpDetTic.Precio @ FMPrecio WITH FRAME FRAME-C.
        iMCampo = 1.
        cModif = "".
        APPLY "ENTRY" TO FMCant IN FRAME FRAME-C.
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
        RUN octd.p (OUTPUT SigDia).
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
        APPLY "CLOSE":U TO THIS-PROCEDURE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME BtnTara-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnTara-2 C-Win
ON CHOOSE OF BtnTara-2 IN FRAME FRAME-A /* Tara */
DO:
    IF DECIMAL(FCantidad:SCREEN-VALUE IN FRAME FRAME-A) <> 0 THEN DO:
        Dtara = DECIMAL(FCantidad:SCREEN-VALUE IN FRAME FRAME-A).
        iAcampo = 1.
        cAgreg = "".
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-44
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-44 C-Win
ON CHOOSE OF BUTTON-44 IN FRAME FRAME-A /* 1 */
DO:
    RUN EscribeNum ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-45
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-45 C-Win
ON CHOOSE OF BUTTON-45 IN FRAME FRAME-A /* 2 */
DO:
    RUN EscribeNum ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-46
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-46 C-Win
ON CHOOSE OF BUTTON-46 IN FRAME FRAME-A /* 3 */
DO:
    RUN EscribeNum ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-47
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-47 C-Win
ON CHOOSE OF BUTTON-47 IN FRAME FRAME-A /* 4 */
DO:
    RUN EscribeNum ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-48
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-48 C-Win
ON CHOOSE OF BUTTON-48 IN FRAME FRAME-A /* 5 */
DO:
    RUN EscribeNum ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-49
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-49 C-Win
ON CHOOSE OF BUTTON-49 IN FRAME FRAME-A /* 6 */
DO:
    RUN EscribeNum ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-50
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-50 C-Win
ON CHOOSE OF BUTTON-50 IN FRAME FRAME-A /* 7 */
DO:
    RUN EscribeNum ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-51
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-51 C-Win
ON CHOOSE OF BUTTON-51 IN FRAME FRAME-A /* 8 */
DO:
    RUN EscribeNum ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-52
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-52 C-Win
ON CHOOSE OF BUTTON-52 IN FRAME FRAME-A /* 9 */
DO:
    RUN EscribeNum ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-53
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-53 C-Win
ON CHOOSE OF BUTTON-53 IN FRAME FRAME-A /* 0 */
DO:
    RUN EscribeNum ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-54
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-54 C-Win
ON CHOOSE OF BUTTON-54 IN FRAME FRAME-A /* . */
DO:
    RUN EscribeNum (".").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-71
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-71 C-Win
ON CHOOSE OF BUTTON-71 IN FRAME FRAME-A /* << */
DO:
    cAgreg = SUBSTRING(cAgreg, 1 ,LENGTH(cAgreg) - 1,"CHARACTER").
    CASE iAcampo:
        WHEN 1 THEN
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME FRAME-A.
        WHEN 2 THEN
            DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME FRAME-A.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-C
&Scoped-define SELF-NAME BUTTON-74
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-74 C-Win
ON CHOOSE OF BUTTON-74 IN FRAME FRAME-C /* 7 */
DO:
    RUN EscribeMod ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-75
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-75 C-Win
ON CHOOSE OF BUTTON-75 IN FRAME FRAME-C /* 8 */
DO:
    RUN EscribeMod ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-76
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-76 C-Win
ON CHOOSE OF BUTTON-76 IN FRAME FRAME-C /* 9 */
DO:
    RUN EscribeMod ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-77
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-77 C-Win
ON CHOOSE OF BUTTON-77 IN FRAME FRAME-C /* CE */
DO:
    cModif = "".
    CASE iMcampo:
        WHEN 1 THEN
            DISPLAY DECIMAL(cModif) @ FMCant WITH FRAME FRAME-C. 
        WHEN 2 THEN
            DISPLAY DECIMAL(cModif) @ FMPrecio WITH FRAME FRAME-C.
    END CASE.  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-78
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-78 C-Win
ON CHOOSE OF BUTTON-78 IN FRAME FRAME-C /* 4 */
DO:
    RUN EscribeMod ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-79
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-79 C-Win
ON CHOOSE OF BUTTON-79 IN FRAME FRAME-C /* 5 */
DO:
    RUN EscribeMod ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-80
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-80 C-Win
ON CHOOSE OF BUTTON-80 IN FRAME FRAME-C /* 6 */
DO:
    RUN EscribeMod ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-81
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-81 C-Win
ON CHOOSE OF BUTTON-81 IN FRAME FRAME-C /* 1 */
DO:
    RUN EscribeMod ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-82
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-82 C-Win
ON CHOOSE OF BUTTON-82 IN FRAME FRAME-C /* 2 */
DO:
    RUN EscribeMod ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-83
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-83 C-Win
ON CHOOSE OF BUTTON-83 IN FRAME FRAME-C /* 3 */
DO:
    RUN EscribeMod ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-84
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-84 C-Win
ON CHOOSE OF BUTTON-84 IN FRAME FRAME-C /* << */
DO:
    cModif = SUBSTRING(cModif, 1 ,LENGTH(cModif) - 1,"CHARACTER").
    CASE iMCampo:
        WHEN 1 THEN
            DISPLAY DECIMAL(cModif) @ FMCant WITH FRAME FRAME-C.
        WHEN 2 THEN
            DISPLAY DECIMAL(cModif) @ FMPrecio WITH FRAME FRAME-C.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-85
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-85 C-Win
ON CHOOSE OF BUTTON-85 IN FRAME FRAME-C /* 0 */
DO:
    RUN EscribeMod ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-86
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-86 C-Win
ON CHOOSE OF BUTTON-86 IN FRAME FRAME-C /* . */
DO:
    RUN EscribeMod (".").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME FBtCj
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FBtCj C-Win
ON MOUSE-SELECT-CLICK OF FBtCj IN FRAME FRAME-A
DO:
    cAgreg = "".
    iAcampo = 3.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FCantidad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCantidad C-Win
ON MOUSE-SELECT-CLICK OF FCantidad IN FRAME FRAME-A
DO:
    cAgreg = "".
    iAcampo = 1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-C
&Scoped-define SELF-NAME FMBtCj
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FMBtCj C-Win
ON MOUSE-SELECT-CLICK OF FMBtCj IN FRAME FRAME-C
DO:
    cModif = "".
    iMCampo = 3.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FMCant
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FMCant C-Win
ON MOUSE-SELECT-CLICK OF FMCant IN FRAME FRAME-C
DO:
    cModif = "".
    iMCampo = 1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FMPrecio
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FMPrecio C-Win
ON MOUSE-SELECT-CLICK OF FMPrecio IN FRAME FRAME-C
DO:
    cModif = "".
    iMCampo = 2.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME FPrecio
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPrecio C-Win
ON MOUSE-SELECT-CLICK OF FPrecio IN FRAME FRAME-A
DO:
    cAgreg = "".
    iAcampo = 2.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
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

  DISPLAY TODAY @ Ffecha WITH FRAME DEFAULT-FRAME.
  FRAME FRAME-A:HIDDEN = TRUE.
  FRAME FRAME-C:HIDDEN = TRUE.
  DISABLE TOGGLE-1 WITH FRAME DEFAULT-FRAME.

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
      /*IMAGE-3:LOAD-IMAGE("PEDIDOS.JPG").*/
      DISPLAY Inventario.Variedad @ FVar 
          Inventario.PrecioLista @ FPrecio WITH FRAME FRAME-A.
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

  FIND CURRENT TmpTic NO-ERROR.
  IF AVAILABLE TmpTic THEN DO:
      dTot = 0.
      FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket NO-LOCK:
          dTot = dTot + (TmpDetTic.Cantidad * TmpDetTic.Precio).
      END.
    
      FIND FIRST empleado WHERE empleado.IdEmple = TmpTic.IdEmple NO-LOCK NO-ERROR.
      IF AVAILABLE empleado THEN
          DISPLAY empleado.Nombre @ FEmp WITH FRAME DEFAULT-FRAME.
      ELSE 
          DISPLAY "" @ FEmp WITH FRAME DEFAULT-FRAME.
      DISPLAY dTot @ FTotal WITH FRAME DEFAULT-FRAME.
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
  DEFINE VARIABLE iRow AS INTEGER    NO-UNDO.
  DEFINE VARIABLE iCol AS INTEGER    NO-UNDO.
  DEFINE VARIABLE iButton AS INTEGER INITIAL 1   NO-UNDO.
  DEFINE VARIABLE iCuentaInv AS INTEGER    NO-UNDO.

  iRow = 3.
  iCol = 7.
  
  DELETE WIDGET-POOL "Articulos" NO-ERROR.
  CREATE WIDGET-POOL "Articulos" PERSISTENT NO-ERROR.
  
  FOR EACH Articulo WHERE Articulo.Stat > 0 NO-LOCK BY base.Articulo.Orden:
      iCuentaInv = 0.
      FOR EACH Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo NO-LOCK:
          IF Inventario.Stat = 1 THEN
              iCuentaInv = iCuentaInv + 1.
      END.
      IF iCuentaInv <> 0 THEN DO:
          CREATE BUTTON wh IN WIDGET-POOL "Articulos"
              ASSIGN FRAME = FRAME FRAME-A:HANDLE
              ROW = iRow
              COLUMN = iCol
              WIDTH = 15
              HEIGHT = 2.62
              LABEL = Articulo.Nombre
              NAME = STRING(Articulo.IdArticulo)
              SENSITIVE = TRUE
              VISIBLE = TRUE
              TRIGGERS:
                ON CHOOSE PERSISTEN RUN CargaVar IN THIS-PROCEDURE.
              END.
          iCol = iCol + 18.
          IF iCol = 115 THEN DO:
              iCol = 7.
              iRow = iRow + 3.
          END.
          ibutton = ibutton + 1.
      END.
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
  DEFINE VARIABLE iRow AS INTEGER    NO-UNDO.
  DEFINE VARIABLE iCol AS INTEGER    NO-UNDO.

  iRow = 13.
  iCol = 7.
  DELETE WIDGET-POOL "Variedad" NO-ERROR.
  CREATE WIDGET-POOL "Variedad" PERSISTENT NO-ERROR.

  FIND FIRST Articulo WHERE Articulo.IdArticulo = INTEGER(SELF:NAME) NO-LOCK NO-ERROR.
  IF AVAILABLE Articulo THEN DO:
      FOR EACH Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo AND Inventario.Stat = 1 NO-LOCK:
          CREATE BUTTON wh2 IN WIDGET-POOL "Variedad"
              ASSIGN FRAME = FRAME FRAME-A:HANDLE
              ROW = iRow
              COLUMN = iCol
              WIDTH = 15
              HEIGHT = 2.62
              LABEL = Inventario.Variedad
              NAME = STRING(Inventario.IdLote)
              SENSITIVE = TRUE
              VISIBLE = TRUE
              TRIGGERS:
                ON CHOOSE PERSISTEN RUN AgregaArt IN THIS-PROCEDURE.
              END.
          iCol = iCol + 18.
          IF iCol = 115 THEN DO:
              iCol = 7.
              iRow = iRow + 3.
          END.
      END.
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
  DISPLAY Ffecha FEmp FTotal Ftara TOGGLE-1 Fbrut 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE Ffecha BtnNuevo BROWSE-3 BROWSE-4 BtnAgregar BtnAnte BtnCliente 
         BtnModifica BtnCliente-2 FEmp BtnEmp BtnElimina FTotal Ftara TOGGLE-1 
         Fbrut BtnGuardar BtnLista BtnSalir RECT-1 RECT-4 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  DISPLAY FVar FCantidad FPrecio FBtCj 
      WITH FRAME FRAME-A IN WINDOW C-Win.
  ENABLE BtnListo FVar FCantidad FPrecio FBtCj BUTTON-50 BUTTON-51 BUTTON-52 
         BtnTara-2 BtnCEFA BUTTON-47 BUTTON-48 BUTTON-49 BUTTON-71 BUTTON-44 
         BUTTON-45 BUTTON-46 BtnEntrer BUTTON-53 BUTTON-54 IMAGE-3 RECT-2 
         RECT-3 
      WITH FRAME FRAME-A IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-A}
  DISPLAY FDescripcion FMCant FMPrecio FMBtCj 
      WITH FRAME FRAME-C IN WINDOW C-Win.
  ENABLE FDescripcion FMCant FMPrecio FMBtCj BUTTON-74 BUTTON-75 BUTTON-76 
         BUTTON-77 BUTTON-78 BUTTON-79 BUTTON-80 BUTTON-84 BtnGraba BUTTON-81 
         BUTTON-82 BUTTON-83 BtnEntrer-2 BUTTON-85 BUTTON-86 
      WITH FRAME FRAME-C IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-C}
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

CASE iMCampo:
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
        DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME FRAME-A.
    END.
    WHEN 2 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME FRAME-A.
    END.
    WHEN 3 THEN DO:
        cAgreg = cAgreg + ipNum.
        DISPLAY DECIMAL(cAgreg) @ FBtCj WITH FRAME FRAME-A.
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

  FIND FIRST Ticket WHERE Ticket.IdTicket = ipTick NO-LOCK.
  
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

