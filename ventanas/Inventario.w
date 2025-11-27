&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE Arti NO-UNDO LIKE Articulo
       FIELD Exis AS DECIMAL FORMAT "->,>>>,>>9.9".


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
DEFINE VARIABLE punto AS LOGICAL    NO-UNDO.
DEFINE VARIABLE cCant AS CHARACTER  NO-UNDO.
DEFINE VARIABLE dCant AS DECIMAL    NO-UNDO.
DEFINE VARIABLE iDecimal AS INTEGER    NO-UNDO.
/* Local Variable Definitions ---                                       */

DEFINE VARIABLE iCamPre AS INTEGER    NO-UNDO.
DEFINE VARIABLE iPre AS INTEGER    NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-1

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Arti Inventario

/* Definitions for BROWSE BROWSE-1                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-1 Arti.Nombre Arti.Exis 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-1 
&Scoped-define QUERY-STRING-BROWSE-1 FOR EACH Arti NO-LOCK ~
    BY Arti.orden INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-1 OPEN QUERY BROWSE-1 FOR EACH Arti NO-LOCK ~
    BY Arti.orden INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-1 Arti
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-1 Arti


/* Definitions for BROWSE BROWSE-2                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-2 Inventario.Variedad ~
Inventario.Existencia Inventario.PrecioLista Inventario.PrecioMin 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-2 
&Scoped-define QUERY-STRING-BROWSE-2 FOR EACH Inventario ~
      WHERE Inventario.IdArticulo = Arti.IdArticulo ~
 AND Inventario.Stat = 1 NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-2 OPEN QUERY BROWSE-2 FOR EACH Inventario ~
      WHERE Inventario.IdArticulo = Arti.IdArticulo ~
 AND Inventario.Stat = 1 NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-2 Inventario
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-2 Inventario


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-1}~
    ~{&OPEN-QUERY-BROWSE-2}
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH Arti SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH Arti SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME Arti
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME Arti


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BtnModificar-2 BROWSE-1 BROWSE-2 BtnPrecio ~
BtnModificar BtnTerminar BtnSalir 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnModificar 
     LABEL "Modificar" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnModificar-2 
     LABEL "Modificar" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnPrecio 
     LABEL "Precios" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnTerminar 
     LABEL "Terminado" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn0 
     LABEL "0" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn1 
     LABEL "1" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn2 
     LABEL "2" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn3 
     LABEL "3" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn4 
     LABEL "4" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn5 
     LABEL "5" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn6 
     LABEL "6" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn7 
     LABEL "7" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn8 
     LABEL "8" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btn9 
     LABEL "9" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btnborra 
     LABEL "CE" 
     SIZE 11 BY 2.14.

DEFINE BUTTON Btnpunto 
     LABEL "." 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnRetro 
     LABEL "<<" 
     SIZE 11 BY 2.14.

DEFINE VARIABLE Farticulo AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 44 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE Flista AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 21 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FMin AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 21 BY 1.43
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-1 FOR 
      Arti SCROLLING.

DEFINE QUERY BROWSE-2 FOR 
      Inventario SCROLLING.

DEFINE QUERY DEFAULT-FRAME FOR 
      Arti SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-1 C-Win _STRUCTURED
  QUERY BROWSE-1 NO-LOCK DISPLAY
      Arti.Nombre FORMAT "X(50)":U WIDTH 38.2
      Arti.Exis COLUMN-LABEL "Existencia"
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 66 BY 26.43
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-2 C-Win _STRUCTURED
  QUERY BROWSE-2 NO-LOCK DISPLAY
      Inventario.Variedad FORMAT "X(50)":U WIDTH 34.2
      Inventario.Existencia FORMAT "->,>>>,>>9.99":U WIDTH 20.2
      Inventario.PrecioLista COLUMN-LABEL "Mayoreo" FORMAT "->,>>>,>>9.99":U
            WIDTH 16.2
      Inventario.PrecioMin COLUMN-LABEL "Menudeo" FORMAT "->>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 96 BY 26.43
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BtnModificar-2 AT ROW 1.71 COL 3
     BROWSE-1 AT ROW 1.95 COL 15
     BROWSE-2 AT ROW 1.95 COL 82
     BtnPrecio AT ROW 2.43 COL 180
     BtnModificar AT ROW 5.05 COL 180
     BtnTerminar AT ROW 13.14 COL 180
     BtnSalir AT ROW 26.95 COL 180
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 191.4 BY 29.

DEFINE FRAME FRAME-B
     Farticulo AT ROW 1.48 COL 22 COLON-ALIGNED NO-LABEL
     Btn7 AT ROW 3.62 COL 28
     Btn8 AT ROW 3.62 COL 40
     Btn9 AT ROW 3.62 COL 52
     Flista AT ROW 5.05 COL 2 COLON-ALIGNED NO-LABEL
     Btnborra AT ROW 5.05 COL 64
     Btn4 AT ROW 6 COL 28
     Btn5 AT ROW 6 COL 40
     Btn6 AT ROW 6 COL 52
     FMin AT ROW 8.38 COL 2 COLON-ALIGNED NO-LABEL
     Btn1 AT ROW 8.38 COL 28
     Btn2 AT ROW 8.38 COL 40
     Btn3 AT ROW 8.38 COL 52
     BtnRetro AT ROW 9.57 COL 64
     Btn0 AT ROW 10.76 COL 28
     Btnpunto AT ROW 10.76 COL 52
     "Mayoreo" VIEW-AS TEXT
          SIZE 18 BY .95 AT ROW 3.86 COL 4
          FONT 9
     "Menudeo" VIEW-AS TEXT
          SIZE 18 BY .95 AT ROW 7.43 COL 4
          FONT 9
     "Producto:" VIEW-AS TEXT
          SIZE 19 BY .95 AT ROW 1.71 COL 5
          FONT 9
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 96 ROW 6.95
         SIZE 77 BY 13.81
         TITLE "Cambiar Precios".


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: Arti T "?" NO-UNDO base Articulo
      ADDITIONAL-FIELDS:
          FIELD Exis AS DECIMAL FORMAT "->,>>>,>>9.9"
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Inventario"
         COLUMN             = 26.2
         ROW                = 4.71
         HEIGHT             = 29
         WIDTH              = 191.4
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
ASSIGN FRAME FRAME-B:FRAME = FRAME DEFAULT-FRAME:HANDLE.

/* SETTINGS FOR FRAME DEFAULT-FRAME
                                                                        */

DEFINE VARIABLE XXTABVALXX AS LOGICAL NO-UNDO.

ASSIGN XXTABVALXX = FRAME FRAME-B:MOVE-AFTER-TAB-ITEM (BtnModificar:HANDLE IN FRAME DEFAULT-FRAME)
       XXTABVALXX = FRAME FRAME-B:MOVE-BEFORE-TAB-ITEM (BtnTerminar:HANDLE IN FRAME DEFAULT-FRAME)
/* END-ASSIGN-TABS */.

/* BROWSE-TAB BROWSE-1 BtnModificar-2 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-2 BROWSE-1 DEFAULT-FRAME */
/* SETTINGS FOR FRAME FRAME-B
                                                                        */
ASSIGN 
       Farticulo:READ-ONLY IN FRAME FRAME-B        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-1
/* Query rebuild information for BROWSE BROWSE-1
     _TblList          = "Temp-Tables.Arti"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "Temp-Tables.Arti.orden|yes"
     _FldNameList[1]   > Temp-Tables.Arti.Nombre
"Arti.Nombre" ? ? "character" ? ? ? ? ? ? no ? no no "38.2" yes no no "U" "" ""
     _FldNameList[2]   > "_<CALC>"
"Arti.Exis" "Existencia" ? ? ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-1 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-2
/* Query rebuild information for BROWSE BROWSE-2
     _TblList          = "base.Inventario"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "base.Inventario.IdArticulo = Arti.IdArticulo
 AND base.Inventario.Stat = 1"
     _FldNameList[1]   > base.Inventario.Variedad
"Inventario.Variedad" ? ? "character" ? ? ? ? ? ? no ? no no "34.2" yes no no "U" "" ""
     _FldNameList[2]   > base.Inventario.Existencia
"Inventario.Existencia" ? ? "decimal" ? ? ? ? ? ? no ? no no "20.2" yes no no "U" "" ""
     _FldNameList[3]   > base.Inventario.PrecioLista
"Inventario.PrecioLista" "Mayoreo" ? "decimal" ? ? ? ? ? ? no ? no no "16.2" yes no no "U" "" ""
     _FldNameList[4]   > base.Inventario.PrecioMin
"Inventario.PrecioMin" "Menudeo" ? "decimal" ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-2 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "Temp-Tables.Arti"
     _Query            is OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Inventario */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Inventario */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-1
&Scoped-define SELF-NAME BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-1 C-Win
ON MOUSE-SELECT-CLICK OF BROWSE-1 IN FRAME DEFAULT-FRAME
DO:
    {&OPEN-QUERY-BROWSE-2}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-1 C-Win
ON VALUE-CHANGED OF BROWSE-1 IN FRAME DEFAULT-FRAME
DO:
    {&OPEN-QUERY-BROWSE-2}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-B
&Scoped-define SELF-NAME Btn0
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn0 C-Win
ON CHOOSE OF Btn0 IN FRAME FRAME-B /* 0 */
DO:
     RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn1 C-Win
ON CHOOSE OF Btn1 IN FRAME FRAME-B /* 1 */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn2 C-Win
ON CHOOSE OF Btn2 IN FRAME FRAME-B /* 2 */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn3 C-Win
ON CHOOSE OF Btn3 IN FRAME FRAME-B /* 3 */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn4 C-Win
ON CHOOSE OF Btn4 IN FRAME FRAME-B /* 4 */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn5 C-Win
ON CHOOSE OF Btn5 IN FRAME FRAME-B /* 5 */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn6 C-Win
ON CHOOSE OF Btn6 IN FRAME FRAME-B /* 6 */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn7
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn7 C-Win
ON CHOOSE OF Btn7 IN FRAME FRAME-B /* 7 */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn8
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn8 C-Win
ON CHOOSE OF Btn8 IN FRAME FRAME-B /* 8 */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn9
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn9 C-Win
ON CHOOSE OF Btn9 IN FRAME FRAME-B /* 9 */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btnborra
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btnborra C-Win
ON CHOOSE OF Btnborra IN FRAME FRAME-B /* CE */
DO:
    punto = FALSE.
    dCant = 0.
    cCant = "".
    CASE iCamPre:
        WHEN 1 THEN
            DISPLAY dCant @ Flista WITH FRAME FRAME-B.
        WHEN 2 THEN
            DISPLAY dCant @ FMin WITH FRAME FRAME-B.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnModificar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnModificar C-Win
ON CHOOSE OF BtnModificar IN FRAME DEFAULT-FRAME /* Modificar */
DO:
    DEFINE VARIABLE HModInv AS HANDLE     NO-UNDO.
    
    FIND CURRENT Inventario NO-LOCK NO-ERROR.
    IF AVAILABLE Inventario THEN DO:
        IF NOT VALID-HANDLE(HModInv) THEN
            RUN Entrada.w PERSISTEN SET HModInv.
        RUN CargaEnt IN HModInv (base.Inventario.IdLote).
    
        WAIT-FOR CLOSE OF HModInv.
    
    END.

    {&OPEN-QUERY-BROWSE-2}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnModificar-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnModificar-2 C-Win
ON CHOOSE OF BtnModificar-2 IN FRAME DEFAULT-FRAME /* Modificar */
DO:
    DEFINE VARIABLE HModArt AS HANDLE     NO-UNDO.
    
    FIND CURRENT Arti NO-LOCK NO-ERROR.
    IF AVAILABLE Arti THEN DO:
        IF NOT VALID-HANDLE(HModArt) THEN
            RUN CArticulos.w PERSISTEN SET HModArt.
        RUN CargaArt IN HModArt (Arti.IdArticulo).
    
        WAIT-FOR CLOSE OF HModArt.
        RUN CargaArti.
    END.
    ELSE DO:
        MESSAGE "No se selecciono articulo"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        RETURN NO-APPLY.
    END.
    
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnPrecio
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnPrecio C-Win
ON CHOOSE OF BtnPrecio IN FRAME DEFAULT-FRAME /* Precios */
DO:
    FIND CURRENT Inventario SHARE-LOCK NO-ERROR.
    IF AVAILABLE Inventario THEN DO:
        FIND FIRST Articulo WHERE Articulo.IdArticulo = Inventario.IdArticulo NO-LOCK.
        CASE iPre:
            WHEN 0 THEN DO:
                DISPLAY (Articulo.Nombre + " " + Inventario.Variedad) @ Farticulo 
                    Inventario.PrecioLista @ Flista
                    Inventario.PrecioMin @ FMin WITH FRAME FRAME-B.
                FRAME FRAME-B:HIDDEN = FALSE.
                APPLY "MOUSE-SELECT-CLICK" TO Flista IN FRAME FRAME-B.
                iPre= 1.
            END.
            WHEN 1 THEN DO:
                UPDATE Inventario.PrecioLista = DECIMAL(Flista:SCREEN-VALUE IN FRAME FRAME-B)
                    Inventario.PrecioMin = DECIMAL(FMin:SCREEN-VALUE IN FRAME FRAME-B).
                FRAME FRAME-B:HIDDEN = TRUE.
                {&OPEN-QUERY-BROWSE-2}
                iPre= 0.
            END.
        END CASE.
        

    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-B
&Scoped-define SELF-NAME Btnpunto
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btnpunto C-Win
ON CHOOSE OF Btnpunto IN FRAME FRAME-B /* . */
DO:
    RUN EscribeCant (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnRetro
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnRetro C-Win
ON CHOOSE OF BtnRetro IN FRAME FRAME-B /* << */
DO:
    IF punto = TRUE THEN DO:
        IF iDecimal <> 0 THEN 
            iDecimal = iDecimal - 1.
        cCant = SUBSTRING(cCant, 1 ,LENGTH(cCant) - 1,"CHARACTER").
        IF iDecimal = 0 THEN DO:
             punto = FALSE. 
             cCant = SUBSTRING(cCant, 1 ,LENGTH(cCant) - 1,"CHARACTER").
        END.
    END.
    ELSE 
        cCant = SUBSTRING(cCant, 1 ,LENGTH(cCant) - 1,"CHARACTER").
    
    dCant = DECIMAL(cCant).

    CASE iCamPre:
        WHEN 1 THEN
            DISPLAY dCant @ Flista WITH FRAME FRAME-B.
        WHEN 2 THEN
            DISPLAY dCant @ FMin WITH FRAME FRAME-B.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir C-Win
ON CHOOSE OF BtnSalir IN FRAME DEFAULT-FRAME /* Salir */
DO:
    APPLY "CLOSE":U TO THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnTerminar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnTerminar C-Win
ON CHOOSE OF BtnTerminar IN FRAME DEFAULT-FRAME /* Terminado */
DO:
    FIND CURRENT Inventario SHARE-LOCK NO-ERROR.
    IF AVAILABLE Inventario THEN DO:
        MESSAGE "¿Dar el lote por terminado?"
            VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
        IF resp THEN DO:
            UPDATE Inventario.Stat = 2.
            {&OPEN-QUERY-BROWSE-2}
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-B
&Scoped-define SELF-NAME Flista
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Flista C-Win
ON MOUSE-SELECT-CLICK OF Flista IN FRAME FRAME-B
DO:
    punto = FALSE.
    dCant = 0.
    cCant = "".
    iCamPre = 1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FMin
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FMin C-Win
ON MOUSE-SELECT-CLICK OF FMin IN FRAME FRAME-B
DO:
    punto = FALSE.
    dCant = 0.
    cCant = "".
    iCamPre = 2.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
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

  FRAME FRAME-B:HIDDEN = TRUE.
  RUN CargaArti.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaArti C-Win 
PROCEDURE CargaArti :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/

EMPTY TEMP-TABLE Arti.

FOR EACH Articulo WHERE Articulo.Stat > 0 NO-LOCK BY Articulo.orden:
    CREATE Arti.
    ASSIGN Arti.IdArticulo = Articulo.IdArticulo
        Arti.Nombre = Articulo.Nombre
        Arti.Stat = Articulo.Stat
        Arti.Unidad = Articulo.Unidad.
    FOR EACH Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo AND Inventario.Stat = 1 NO-LOCK:
        Arti.Exis = Arti.Exis + Inventario.Existencia.
    END.

    {&OPEN-QUERY-BROWSE-1}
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

  {&OPEN-QUERY-DEFAULT-FRAME}
  GET FIRST DEFAULT-FRAME.
  ENABLE BtnModificar-2 BROWSE-1 BROWSE-2 BtnPrecio BtnModificar BtnTerminar 
         BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  DISPLAY Farticulo Flista FMin 
      WITH FRAME FRAME-B IN WINDOW C-Win.
  ENABLE Farticulo Btn7 Btn8 Btn9 Flista Btnborra Btn4 Btn5 Btn6 FMin Btn1 Btn2 
         Btn3 BtnRetro Btn0 Btnpunto 
      WITH FRAME FRAME-B IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-B}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE EscribeCant C-Win 
PROCEDURE EscribeCant :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER IpNum AS CHARACTER  NO-UNDO.

IF punto = FALSE THEN DO:
    IF IpNum = "." THEN 
        punto = TRUE.
    cCant = cCant + IpNum.
END.
ELSE DO:
    IF IpNum <> "." THEN DO:
        cCant = cCant + IpNum.
        iDecimal = iDecimal + 1.
    END.
END.

dCant = DECIMAL(cCant).

CASE iCamPre:
    WHEN 1 THEN
        DISPLAY dCant @ Flista WITH FRAME FRAME-B.
    WHEN 2 THEN
        DISPLAY dCant @ FMin WITH FRAME FRAME-B.
END CASE.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

