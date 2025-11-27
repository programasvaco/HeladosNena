&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpPla NO-UNDO LIKE Plasticos
       FIELD Acum AS INTEGER
       FIELD DesMov AS CHARACTER
       FIELD Iden   AS INTEGER.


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
DEFINE VARIABLE iCliente AS INTEGER    NO-UNDO.
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE dCantidad AS DECIMAL    NO-UNDO.
DEFINE VARIABLE lvisible AS LOGICAL    NO-UNDO.
/* Parameters Definitions ---                                           */
DEFINE VARIABLE HBr AS HANDLE     NO-UNDO.
DEFINE VARIABLE letra AS CHARACTER  NO-UNDO.
DEFINE VARIABLE Fecha1 AS DATE       NO-UNDO.
DEFINE VARIABLE CtrlF AS COM-HANDLE     NO-UNDO.
DEFINE VARIABLE calend1 AS COM-HANDLE     NO-UNDO.
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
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
&Scoped-define INTERNAL-TABLES Cliente Importes TmpPla

/* Definitions for BROWSE BROWSE-14                                     */
&Scoped-define FIELDS-IN-QUERY-BROWSE-14 Cliente.Nombre Cliente.SaldoCajas 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-14 
&Scoped-define QUERY-STRING-BROWSE-14 FOR EACH Cliente ~
      WHERE Cliente.Stat > 0 NO-LOCK ~
    BY Cliente.SaldoCajas DESCENDING ~
       BY Cliente.Nombre INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-14 OPEN QUERY BROWSE-14 FOR EACH Cliente ~
      WHERE Cliente.Stat > 0 NO-LOCK ~
    BY Cliente.SaldoCajas DESCENDING ~
       BY Cliente.Nombre INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-14 Cliente
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-14 Cliente


/* Definitions for BROWSE BROWSE-21                                     */
&Scoped-define FIELDS-IN-QUERY-BROWSE-21 Importes.IdImporte Importes.Fecha ~
Importes.Cantidad Importes.Importe 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-21 
&Scoped-define QUERY-STRING-BROWSE-21 FOR EACH Importes ~
      WHERE Importes.IdCli = iCliente NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-21 OPEN QUERY BROWSE-21 FOR EACH Importes ~
      WHERE Importes.IdCli = iCliente NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-21 Importes
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-21 Importes


/* Definitions for BROWSE BROWSE-23                                     */
&Scoped-define FIELDS-IN-QUERY-BROWSE-23 TmpPla.Fecha TmpPla.DesMov ~
TmpPla.Cantidad TmpPla.Acum 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-23 
&Scoped-define QUERY-STRING-BROWSE-23 FOR EACH TmpPla NO-LOCK ~
    BY TmpPla.IdPla DESCENDING INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-23 OPEN QUERY BROWSE-23 FOR EACH TmpPla NO-LOCK ~
    BY TmpPla.IdPla DESCENDING INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-23 TmpPla
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-23 TmpPla


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-14}~
    ~{&OPEN-QUERY-BROWSE-23}

/* Definitions for FRAME FRAME-A                                        */
&Scoped-define OPEN-BROWSERS-IN-QUERY-FRAME-A ~
    ~{&OPEN-QUERY-BROWSE-21}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BROWSE-23 BtnElimina BtnImprime BtnImportes ~
BUTTON-11 BROWSE-14 FCantidad BtnLLevo BUTTON-12 BtnRegreso BUTTON-13 ~
BUTTON-14 BtmSalir BUTTON-15 BUTTON-16 BUTTON-17 BUTTON-18 BUTTON-19 ~
BUTTON-20 BUTTON-21 BUTTON-22 BUTTON-87 
&Scoped-Define DISPLAYED-OBJECTS FCantidad 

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
DEFINE BUTTON BtmSalir 
     LABEL "Salir" 
     SIZE 15 BY 1.14.

DEFINE BUTTON BtnElimina 
     LABEL "Elimina" 
     SIZE 15 BY 1.14.

DEFINE BUTTON BtnImportes 
     LABEL "Importes" 
     SIZE 19 BY 1.67
     FONT 6.

DEFINE BUTTON BtnImprime 
     LABEL "Imprimir" 
     SIZE 15 BY 1.14.

DEFINE BUTTON BtnLLevo 
     LABEL "Llevo" 
     SIZE 20 BY 1.67
     FONT 6.

DEFINE BUTTON BtnRegreso 
     LABEL "Regreso" 
     SIZE 20 BY 1.67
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

DEFINE VARIABLE FCantidad AS INTEGER FORMAT "->,>>>,>>9":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 27 BY 1.43
     BGCOLOR 15 FONT 9 NO-UNDO.

DEFINE BUTTON BtnDescontar 
     LABEL "Descontar" 
     SIZE 12 BY 2.38.

DEFINE BUTTON BtnImpoImprime 
     LABEL "Imprimir" 
     SIZE 12 BY 2.38.

DEFINE BUTTON BtnImpoInserta 
     LABEL "Agrega" 
     SIZE 12 BY 2.38.

DEFINE BUTTON BtnPagar 
     LABEL "Pagado" 
     SIZE 12 BY 2.38.

DEFINE VARIABLE FImpoCantCj AS INTEGER FORMAT "-z,zzz,zz9":U INITIAL 0 
     LABEL "Cajas" 
     VIEW-AS FILL-IN 
     SIZE 16 BY 1 NO-UNDO.

DEFINE VARIABLE FImpoCobro AS DECIMAL FORMAT "-zz,zz9.99":U INITIAL ? 
     LABEL "Importe Total:" 
     VIEW-AS FILL-IN 
     SIZE 16 BY 1 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-14 FOR 
      Cliente SCROLLING.

DEFINE QUERY BROWSE-21 FOR 
      Importes SCROLLING.

DEFINE QUERY BROWSE-23 FOR 
      TmpPla SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-14
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-14 C-Win _STRUCTURED
  QUERY BROWSE-14 NO-LOCK DISPLAY
      Cliente.Nombre FORMAT "X(80)":U WIDTH 44.2
      Cliente.SaldoCajas FORMAT "->,>>>,>>9":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 73 BY 25
         BGCOLOR 15 FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-21
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-21 C-Win _STRUCTURED
  QUERY BROWSE-21 NO-LOCK DISPLAY
      Importes.IdImporte COLUMN-LABEL "Folio" FORMAT "->,>>>,>>9":U
            WIDTH 22.2
      Importes.Fecha FORMAT "99/99/99":U WIDTH 18.2
      Importes.Cantidad COLUMN-LABEL "Cant" FORMAT "->,>>>,>>9":U
            WIDTH 20.2
      Importes.Importe FORMAT "->,>>>,>>9":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 89 BY 15.48
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-23
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-23 C-Win _STRUCTURED
  QUERY BROWSE-23 NO-LOCK DISPLAY
      TmpPla.Fecha FORMAT "99/99/99":U WIDTH 19.2
      TmpPla.DesMov COLUMN-LABEL "Movimiento" WIDTH 21.4
      TmpPla.Cantidad FORMAT "->,>>>,>>9":U WIDTH 19.2
      TmpPla.Acum COLUMN-LABEL "Acumulado"
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 90 BY 16.19
         BGCOLOR 15 FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BROWSE-23 AT ROW 10.52 COL 91
     BtnElimina AT ROW 9.1 COL 101.4
     BtnImprime AT ROW 9.1 COL 130
     BtnImportes AT ROW 3.38 COL 156
     BUTTON-11 AT ROW 1.71 COL 3
     BROWSE-14 AT ROW 1.71 COL 16
     FCantidad AT ROW 3.38 COL 96 COLON-ALIGNED NO-LABEL
     BtnLLevo AT ROW 3.38 COL 130
     BUTTON-12 AT ROW 3.62 COL 3
     BtnRegreso AT ROW 5.29 COL 130
     BUTTON-13 AT ROW 5.52 COL 3
     BUTTON-14 AT ROW 7.43 COL 3
     BtmSalir AT ROW 9.1 COL 165
     BUTTON-15 AT ROW 9.57 COL 3
     BUTTON-16 AT ROW 11.48 COL 3
     BUTTON-17 AT ROW 13.38 COL 3
     BUTTON-18 AT ROW 15.29 COL 3
     BUTTON-19 AT ROW 17.19 COL 3
     BUTTON-20 AT ROW 19.1 COL 3
     BUTTON-21 AT ROW 21 COL 3
     BUTTON-22 AT ROW 23.14 COL 3
     BUTTON-87 AT ROW 25.05 COL 3
     "Cantidad" VIEW-AS TEXT
          SIZE 17 BY .95 AT ROW 2.43 COL 99
          FONT 9
     "Fecha" VIEW-AS TEXT
          SIZE 12 BY .95 AT ROW 5.76 COL 99
          FONT 9
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 188 BY 26.33
         BGCOLOR 7 .

DEFINE FRAME FRAME-A
     BtnImpoInserta AT ROW 1.95 COL 35
     BtnImpoImprime AT ROW 1.95 COL 49
     BtnPagar AT ROW 1.95 COL 64
     BtnDescontar AT ROW 1.95 COL 78
     FImpoCantCj AT ROW 2.14 COL 14 COLON-ALIGNED
     FImpoCobro AT ROW 3.38 COL 14 COLON-ALIGNED
     BROWSE-21 AT ROW 5.38 COL 3
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 90 ROW 5.05
         SIZE 94 BY 21.43
         TITLE "Importes".


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpPla T "?" NO-UNDO base Plasticos
      ADDITIONAL-FIELDS:
          FIELD Acum AS INTEGER
          FIELD DesMov AS CHARACTER
          FIELD Iden   AS INTEGER
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Control de plasticos"
         HEIGHT             = 26.33
         WIDTH              = 188
         MAX-HEIGHT         = 28.33
         MAX-WIDTH          = 194.6
         VIRTUAL-HEIGHT     = 28.33
         VIRTUAL-WIDTH      = 194.6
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
ASSIGN FRAME FRAME-A:FRAME = FRAME DEFAULT-FRAME:HANDLE.

/* SETTINGS FOR FRAME DEFAULT-FRAME
   Custom                                                               */
/* BROWSE-TAB BROWSE-23 1 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-14 BUTTON-11 DEFAULT-FRAME */
/* SETTINGS FOR FRAME FRAME-A
                                                                        */
/* BROWSE-TAB BROWSE-21 FImpoCobro FRAME-A */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-14
/* Query rebuild information for BROWSE BROWSE-14
     _TblList          = "base.Cliente"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.Cliente.SaldoCajas|no,base.Cliente.Nombre|yes"
     _Where[1]         = "Cliente.Stat > 0"
     _FldNameList[1]   > base.Cliente.Nombre
"Cliente.Nombre" ? ? "character" ? ? ? ? ? ? no ? no no "44.2" yes no no "U" "" ""
     _FldNameList[2]   = base.Cliente.SaldoCajas
     _Query            is OPENED
*/  /* BROWSE BROWSE-14 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-21
/* Query rebuild information for BROWSE BROWSE-21
     _TblList          = "base.Importes"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "Importes.IdCli = iCliente"
     _FldNameList[1]   > base.Importes.IdImporte
"Importes.IdImporte" "Folio" ? "integer" ? ? ? ? ? ? no ? no no "22.2" yes no no "U" "" ""
     _FldNameList[2]   > base.Importes.Fecha
"Importes.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "18.2" yes no no "U" "" ""
     _FldNameList[3]   > base.Importes.Cantidad
"Importes.Cantidad" "Cant" ? "integer" ? ? ? ? ? ? no ? no no "20.2" yes no no "U" "" ""
     _FldNameList[4]   = base.Importes.Importe
     _Query            is OPENED
*/  /* BROWSE BROWSE-21 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-23
/* Query rebuild information for BROWSE BROWSE-23
     _TblList          = "Temp-Tables.TmpPla"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "Temp-Tables.TmpPla.IdPla|no"
     _FldNameList[1]   > Temp-Tables.TmpPla.Fecha
"TmpPla.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "19.2" yes no no "U" "" ""
     _FldNameList[2]   > "_<CALC>"
"TmpPla.DesMov" "Movimiento" ? ? ? ? ? ? ? ? no ? no no "21.4" yes no no "U" "" ""
     _FldNameList[3]   > Temp-Tables.TmpPla.Cantidad
"TmpPla.Cantidad" ? ? "integer" ? ? ? ? ? ? no ? no no "19.2" yes no no "U" "" ""
     _FldNameList[4]   > "_<CALC>"
"TmpPla.Acum" "Acumulado" ? ? ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-23 */
&ANALYZE-RESUME

 


/* **********************  Create OCX Containers  ********************** */

&ANALYZE-SUSPEND _CREATE-DYNAMIC

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN

CREATE CONTROL-FRAME Dt1 ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 6.95
       COLUMN          = 98
       HEIGHT          = 1.43
       WIDTH           = 27
       HIDDEN          = no
       SENSITIVE       = yes.
      Dt1:NAME = "Dt1":U .
/* Dt1 OCXINFO:CREATE-CONTROL from: {20DD1B9E-87C4-11D1-8BE3-0000F8754DA1} type: DTPicker */
      Dt1:MOVE-AFTER(BUTTON-13:HANDLE IN FRAME DEFAULT-FRAME).

&ENDIF

&ANALYZE-RESUME /* End of _CREATE-DYNAMIC */


/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Control de plasticos */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Control de plasticos */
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
    FIND CURRENT Cliente NO-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        iCliente = Cliente.IdCli.
        RUN CargaDeta.
        {&OPEN-QUERY-BROWSE-21}
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-14 C-Win
ON VALUE-CHANGED OF BROWSE-14 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT Cliente NO-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        iCliente = base.Cliente.IdCli.
        RUN CargaDeta.
        {&OPEN-QUERY-BROWSE-21}
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtmSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtmSalir C-Win
ON CHOOSE OF BtmSalir IN FRAME DEFAULT-FRAME /* Salir */
DO:
    APPLY "CLOSE":U TO THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME BtnDescontar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnDescontar C-Win
ON CHOOSE OF BtnDescontar IN FRAME FRAME-A /* Descontar */
DO:
    DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE tRec AS RECID      NO-UNDO.
    DEFINE VARIABLE dImpoDev AS DECIMAL    NO-UNDO.

    FIND CURRENT Importes SHARE-LOCK NO-ERROR.
    IF AVAILABLE Importes THEN DO:
        hora = STRING(TIME,"HH:MM").

        RUN DialNum.w.
        IF dCantidad <> 0 THEN DO:
            DISPLAY dCantidad @ FImpoCantCj WITH FRAME FRAME-A.

            dImpoDev = (Importes.Importe / Importes.Cantidad) * dCantidad.
            /* Registra en Caja */
            RUN InsCaja.p (INPUT dImpoDev, "Devolucion Parcial de Importe " + STRING(Importes.IdImporte), TODAY, hora, giCajon, 2).
    
            /* afecta kardex */
            RUN AfeKardexCj.p (INPUT "Devolucion Parcial de Importe " + STRING(Importes.IdImporte), TODAY, dCantidad, Importes.IdCli, Importes.IdImporte, 0, 1). 
    
            IF base.Importes.IdTicket <> 0 THEN DO:
                FIND FIRST Cliente WHERE Cliente.IdCli = Importes.IdCli SHARE-LOCK NO-ERROR.
                IF AVAILABLE Cliente THEN DO :
                    Fecha1 = calend1:VALUE.
                    RUN ObtenSiguiente.p (INPUT "Plasticos", OUTPUT sigue).
                    CREATE Plasticos.
                    ASSIGN Plasticos.Cantidad = dCantidad
                        Plasticos.Fecha = Fecha1 
                        Plasticos.IdCli = Cliente.IdCli
                        Plasticos.IdPla = sigue + 1
                        Plasticos.TipoMov = 2.
                    RUN IncrementaSiguiente.p (INPUT "Plasticos").
                    UPDATE Cliente.SaldoCajas = Cliente.SaldoCajas - dCantidad.
                    trec  = RECID(Cliente).
                END.
            END.
            UPDATE Importes.Cantidad = Importes.Cantidad - dCantidad
                Importes.Importe = Importes.Importe - dImpoDev.

            RUN ImprimeImpo (INPUT Importes.IdImporte).
    
            {&OPEN-QUERY-BROWSE-14}
            REPOSITION BROWSE-14 TO RECID trec NO-ERROR.
            APPLY "VALUE-CHANGED" TO BROWSE-14 IN FRAME DEFAULT-FRAME.
            {&OPEN-QUERY-BROWSE-21}
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnElimina
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnElimina C-Win
ON CHOOSE OF BtnElimina IN FRAME DEFAULT-FRAME /* Elimina */
DO:
    DEFINE VARIABLE MovKar AS INTEGER    NO-UNDO.
    DEFINE VARIABLE tRow AS ROWID      NO-UNDO.

    FIND CURRENT TmpPla NO-LOCK NO-ERROR.
    IF AVAILABLE TmpPla THEN DO:
        FIND FIRST Plasticos WHERE Plasticos.IdPla = TmpPla.Iden SHARE-LOCK NO-ERROR.
        IF AVAILABLE Plasticos THEN DO:
            /* Elimina el movimiente y guarda el Kardex */
            
            FIND FIRST Cliente WHERE Cliente.IdCliente = Plasticos.IdCliente SHARE-LOCK NO-ERROR.
            IF AVAILABLE Cliente THEN DO :
                IF Plasticos.TipoMov = 1 THEN DO:
                    UPDATE Cliente.SaldoCajas = Cliente.SaldoCajas - Plasticos.Cantidad.
                    MovKar = 1.
                END.
                IF Plasticos.TipoMov = 2 THEN DO:
                    UPDATE Cliente.SaldoCajas = Cliente.SaldoCajas + Plasticos.Cantidad.
                    MovKar = 2.
                END.
            END.
            RELEASE Cliente.
        
            /*RUN AfeKardexCj.p (INPUT descripcion, Fecha, canidad, cliente, importe, ticket, tipo(1-entrad 2-salida)). */
            RUN AfeKardexCj.p (INPUT "Canc. Mov. " + STRING(Plasticos.IdPla), TODAY, Plasticos.Cantidad, Plasticos.IdCliente, 0,0, MovKar). 
            
            DELETE Plasticos.

            MESSAGE "Movimiento Eliminado"
                VIEW-AS ALERT-BOX INFO BUTTONS OK.
            dCantidad = 0.
            DISPLAY dcantidad @ FCantidad WITH FRAME DEFAULT-FRAME.
            {&OPEN-QUERY-BROWSE-14}
            REPOSITION BROWSE-14 TO ROWID tRow NO-ERROR.
            APPLY "VALUE-CHANGED" TO BROWSE-14 IN FRAME DEFAULT-FRAME.

        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME BtnImpoImprime
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImpoImprime C-Win
ON CHOOSE OF BtnImpoImprime IN FRAME FRAME-A /* Imprimir */
DO:
    FIND CURRENT Importes NO-LOCK NO-ERROR.
    IF AVAILABLE Importes THEN
        RUN ImprimeImpo (INPUT Importes.IdImporte).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnImpoInserta
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImpoInserta C-Win
ON CHOOSE OF BtnImpoInserta IN FRAME FRAME-A /* Agrega */
DO:
    ASSIGN FImpoCantCj FImpoCobro.
    DEFINE VARIABLE trow AS ROWID      NO-UNDO.
    IF FImpoCantCj <> 0 AND FImpoCobro <> 0 THEN DO:
        FIND FIRST Cliente WHERE Cliente.IdCli = iCliente SHARE-LOCK NO-ERROR.
        IF AVAILABLE Cliente THEN DO:
            
            RUN RegImporte.p (INPUT Cliente.IdCli, TODAY, FImpoCantCj, FImpoCobro, 1).
        
            /*RUN RegCaja.p (INPUT Cantidad, Tipo(1-Aumenta, 2-Disminuye), Cliente, Fecha).*/
            RUN RegCaja.p (INPUT FImpoCantCj, 1, Cliente.IdCli, TODAY, YES, 0).

            FIND LAST Importes NO-LOCK.
            RUN ImprimeImpo (INPUT Importes.IdImporte).
            DISPLAY 0 @ FImpoCantCj  
                0 @ FImpoCobro WITH FRAME FRAME-A.
            trow = ROWID(Cliente).
        END.
        {&OPEN-QUERY-BROWSE-14}
        REPOSITION BROWSE-14 TO ROWID trow NO-ERROR.
        APPLY "VALUE-CHANGED" TO BROWSE-14 IN FRAME DEFAULT-FRAME.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnImportes
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImportes C-Win
ON CHOOSE OF BtnImportes IN FRAME DEFAULT-FRAME /* Importes */
DO:
    CASE lvisible:
        WHEN YES THEN DO:
            FRAME FRAME-A:HIDDEN = TRUE.
            DISPLAY 0 @ FImpoCantCj 
                0 @ FImpoCobro WITH FRAME FRAME-A.
            lvisible = NO.
        END.
        WHEN NO THEN DO:
            FRAME FRAME-A:HIDDEN = FALSE.
            DISPLAY 0 @ FImpoCantCj 
                0 @ FImpoCobro WITH FRAME FRAME-A.
            lvisible = YES.
        END.
    END CASE.
    {&OPEN-QUERY-BROWSE-21}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnImprime
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImprime C-Win
ON CHOOSE OF BtnImprime IN FRAME DEFAULT-FRAME /* Imprimir */
DO:
    FIND CURRENT TmpPla NO-LOCK NO-ERROR.
    IF AVAILABLE TmpPla THEN DO:
        RUN ImprimeCaja (INPUT TmpPla.Iden).
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnLLevo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnLLevo C-Win
ON CHOOSE OF BtnLLevo IN FRAME DEFAULT-FRAME /* Llevo */
DO:
    DEFINE VARIABLE tRow AS ROWID      NO-UNDO.
    IF dCantidad = 0 THEN 
        RETURN NO-APPLY.
    FIND CURRENT Cliente NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        iCliente = Cliente.IdCli.
        tRow = ROWID(Cliente).
        RUN CreaMov (INPUT 1).
        dCantidad = 0.
        DISPLAY dcantidad @ FCantidad WITH FRAME DEFAULT-FRAME.
        {&OPEN-QUERY-BROWSE-14}
        REPOSITION BROWSE-14 TO ROWID tRow NO-ERROR.
        APPLY "VALUE-CHANGED" TO BROWSE-14 IN FRAME DEFAULT-FRAME.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME BtnPagar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnPagar C-Win
ON CHOOSE OF BtnPagar IN FRAME FRAME-A /* Pagado */
DO:
    DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE tRec AS RECID      NO-UNDO.

    FIND CURRENT Importes SHARE-LOCK NO-ERROR.
    IF AVAILABLE Importes THEN DO:
        hora = STRING(TIME,"HH:MM").
        
        /* Registra en Caja */
        RUN InsCaja.p (INPUT Importes.Importe, "Devolucion de Importe " + STRING(Importes.IdImporte), TODAY, hora, giCajon, 2).

        /* afecta kardex */
        RUN AfeKardexCj.p (INPUT "Dev. Importe " + STRING(Importes.IdImporte), TODAY, Importes.Cantidad, Importes.IdCli, Importes.IdImporte, 0, 1). 

        IF base.Importes.IdTicket <> 0 THEN DO:
            FIND FIRST Cliente WHERE Cliente.IdCli = Importes.IdCli SHARE-LOCK NO-ERROR.
            IF AVAILABLE Cliente THEN DO :
                Fecha1 = calend1:VALUE.
                RUN ObtenSiguiente.p (INPUT "Plasticos", OUTPUT sigue).
                CREATE Plasticos.
                ASSIGN Plasticos.Cantidad = Importes.Cantidad
                    Plasticos.Fecha = Fecha1 
                    Plasticos.IdCli = Cliente.IdCli
                    Plasticos.IdPla = sigue + 1
                    Plasticos.TipoMov = 2.
                RUN IncrementaSiguiente.p (INPUT "Plasticos").
                UPDATE Cliente.SaldoCajas = Cliente.SaldoCajas - Plasticos.Cantidad.
    
                trec  = RECID(Cliente).
            END.
        END.

        DELETE Importes.
        {&OPEN-QUERY-BROWSE-14}
        REPOSITION BROWSE-14 TO RECID trec NO-ERROR.
        APPLY "VALUE-CHANGED" TO BROWSE-14 IN FRAME DEFAULT-FRAME.
        {&OPEN-QUERY-BROWSE-21}
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnRegreso
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnRegreso C-Win
ON CHOOSE OF BtnRegreso IN FRAME DEFAULT-FRAME /* Regreso */
DO:
    DEFINE VARIABLE tRow AS ROWID      NO-UNDO.
    IF dCantidad = 0 THEN 
        RETURN NO-APPLY.
    FIND CURRENT Cliente NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        iCliente = Cliente.IdCli.
        tRow = ROWID(Cliente).
        RUN CreaMov (INPUT 2).
        dCantidad = 0.
        DISPLAY dcantidad @ FCantidad WITH FRAME DEFAULT-FRAME.
        {&OPEN-QUERY-BROWSE-14}
        REPOSITION BROWSE-14 TO ROWID tRow NO-ERROR.
        APPLY "VALUE-CHANGED" TO BROWSE-14 IN FRAME DEFAULT-FRAME.
    END.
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre ").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "A" THEN DO:
        letra  = "B".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre ").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE base.Cliente.Stat > 0 AND Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre ").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "C" THEN DO:
        letra  = "D".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre ").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre ").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "E" THEN DO:
        letra  = "F".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre ").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre ").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "G" THEN DO:
        letra  = "H".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "I" THEN DO:
        letra  = "J".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "K" THEN DO:
        letra  = "L".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "M" THEN DO:
        letra  = "N".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "O" THEN DO:
        letra  = "P".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "Q" THEN DO:
        letra  = "R".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "S" THEN DO:
        letra  = "T".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "U" THEN DO:
        letra  = "V".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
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
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
        HBr:QUERY-OPEN().
        RETURN NO-APPLY.
    END.
    IF letra = "Y" THEN DO:
        letra  = "Z".
        HBr = QUERY BROWSE-14:HANDLE.
        HBr:QUERY-PREPARE("FOR EACH Cliente WHERE Cliente.Nombre BEGINS " + STRING(QUOTER(letra)) + " NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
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
    HBr:QUERY-PREPARE("FOR EACH Cliente NO-LOCK BY Cliente.SaldoCajas DESCENDING BY Cliente.Nombre").
    HBr:QUERY-OPEN().
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FCantidad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCantidad C-Win
ON MOUSE-SELECT-CLICK OF FCantidad IN FRAME DEFAULT-FRAME
DO:
    RUN DialNum.w.
    DISPLAY dCantidad @ FCantidad WITH FRAME DEFAULT-FRAME.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-A
&Scoped-define SELF-NAME FImpoCantCj
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FImpoCantCj C-Win
ON MOUSE-SELECT-CLICK OF FImpoCantCj IN FRAME FRAME-A /* Cajas */
DO:
    dCantidad = 0.
    RUN DialNum.w.
    DISPLAY dCantidad @ FImpoCantCj WITH FRAME FRAME-A.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FImpoCobro
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FImpoCobro C-Win
ON MOUSE-SELECT-CLICK OF FImpoCobro IN FRAME FRAME-A /* Importe Total: */
DO:
    dCantidad = 0.
    RUN DialNum.w.
    DISPLAY dCantidad @ FImpoCobro WITH FRAME FRAME-A.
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

  CtrlF = dt1:COM-HANDLE.
  calend1 = CtrlF:controls:ITEM(1).
  calend1:VALUE = TODAY.

  FRAME FRAME-A:HIDDEN = TRUE.
  lvisible = NO.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaDeta C-Win 
PROCEDURE CargaDeta :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  EMPTY TEMP-TABLE TmpPla.
  DEFINE VARIABLE dAcum AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE iIden AS INTEGER    NO-UNDO.

  dAcum = 0.
  iIden = 0.
  FOR EACH Plasticos WHERE Plasticos.IdCli = iCliente NO-LOCK BY Plasticos.Fecha:
      iIden = iIden + 1.
      CREATE TmpPla.
      ASSIGN TmpPla.Iden = Plasticos.IdPla
          TmpPla.Cantidad = Plasticos.Cantidad
          TmpPla.Fecha = Plasticos.Fecha
          TmpPla.IdCli = Plasticos.IdCli
          TmpPla.IdPla = iIden
          TmpPla.IdTicket = Plasticos.IdTicket
          TmpPla.Importe = Plasticos.Importe
          TmpPla.TipoMov = Plasticos.TipoMov.
      IF Plasticos.TipoMov = 1 THEN DO:
          dAcum = dAcum + Plasticos.Cantidad.
          UPDATE TmpPla.Acum = dAcum
              TmpPla.DesMov = "Llevo".
      END.
      IF Plasticos.TipoMov = 2 THEN DO:
          dAcum = dAcum - Plasticos.Cantidad.
          UPDATE TmpPla.Acum = dAcum
              TmpPla.DesMov = "Entrega".
      END.
  END.

  {&OPEN-QUERY-BROWSE-23}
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

OCXFile = SEARCH( "Plasticos.wrx":U ).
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
ELSE MESSAGE "Plasticos.wrx":U SKIP(1)
             "The binary control file could not be found. The controls cannot be loaded."
             VIEW-AS ALERT-BOX TITLE "Controls Not Loaded".

&ENDIF

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CreaMov C-Win 
PROCEDURE CreaMov :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipTipo AS INTEGER    NO-UNDO.
DEFINE VARIABLE MovKar AS INTEGER    NO-UNDO.

    Fecha1 = calend1:VALUE.
    RUN ObtenSiguiente.p (INPUT "Plasticos", OUTPUT sigue).
    CREATE Plasticos.
    ASSIGN Plasticos.Cantidad = INTEGER(FCantidad:SCREEN-VALUE IN FRAME {&FRAME-NAME})
        Plasticos.Fecha = Fecha1 
        Plasticos.IdCli = iCliente
        Plasticos.IdPla = sigue + 1
        Plasticos.TipoMov = ipTipo.
    RUN IncrementaSiguiente.p (INPUT "Plasticos").
    FIND FIRST Cliente WHERE Cliente.IdCli = iCliente SHARE-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO :
        IF ipTipo = 1 THEN DO:
            UPDATE Cliente.SaldoCajas = Cliente.SaldoCajas + Plasticos.Cantidad.
            MovKar = 2.
        END.
        IF ipTipo = 2 THEN DO:
            UPDATE Cliente.SaldoCajas = Cliente.SaldoCajas - Plasticos.Cantidad.
            MovKar = 1.
        END.
    END.
    RELEASE Cliente.

    RUN AfeKardexCj.p (INPUT "Mov. Cliente" + STRING(Plasticos.IdPla), Plasticos.Fecha, Plasticos.Cantidad, Plasticos.IdCli, 0, 0, MovKar). 

    RUN ImprimeCaja (INPUT Plasticos.IdPla).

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
  DISPLAY FCantidad 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE BROWSE-23 BtnElimina BtnImprime BtnImportes BUTTON-11 BROWSE-14 
         FCantidad BtnLLevo BUTTON-12 BtnRegreso BUTTON-13 BUTTON-14 BtmSalir 
         BUTTON-15 BUTTON-16 BUTTON-17 BUTTON-18 BUTTON-19 BUTTON-20 BUTTON-21 
         BUTTON-22 BUTTON-87 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  DISPLAY FImpoCantCj FImpoCobro 
      WITH FRAME FRAME-A IN WINDOW C-Win.
  ENABLE BtnImpoInserta BtnImpoImprime BtnPagar BtnDescontar FImpoCantCj 
         FImpoCobro BROWSE-21 
      WITH FRAME FRAME-A IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-A}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE ImprimeCaja C-Win 
PROCEDURE ImprimeCaja :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE CId AS CHARACTER  NO-UNDO.
  DEFINE INPUT  PARAMETER ipPla  AS INTEGER    NO-UNDO.

  FIND FIRST Plasticos WHERE Plasticos.IdPla = ipPla NO-LOCK.

  CId = STRING(Plasticos.IdPla).
  
  RUN  aderb\_printrb(
    "C:\Pos\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
    "Plasticos",                    /* RB-REPORT-NAME */
    "",                           /* RB-DB-CONNECTION */
    "O",                          /* RB-INCLUDE-RECORDS */
    "Plasticos.IdPla = " + CId,    /* RB-FILTER */
    "",                           /* RB-MEMO-FILE */
    "",                           /* RB-PRINT-DESTINATION */
    "",                          /* RB-PRINTER-NAME */
    "",                           /* RB-PRINTER-PORT */
    "",                           /* RB-OUTPUT-FILE */
    0,                            /* RB-NUMBER-COPIES  - zero */ 
    0,                            /* RB-BEGIN-PAGE - zero */
    0,                            /* RB-END-PAGE - zero */
    no,                           /* RB-TEST-PATTERN */
    "Plasticos",                    /* RB-WINDOW-TITLE */
    yes,                          /* RB-DISPLAY-ERRORS */
    yes,                          /* RB-DISPLAY-STATUS */
    no,                           /* RB-NO-WAIT */
    "").                        /* RB-OTHER-PARAMETERS */
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE ImprimeImpo C-Win 
PROCEDURE ImprimeImpo :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE CId AS CHARACTER  NO-UNDO.
  DEFINE INPUT  PARAMETER ipImpo  AS INTEGER    NO-UNDO.

  FIND FIRST Importes WHERE Importes.IdImporte = ipImpo NO-LOCK.

  CId = STRING(Importes.IdImporte).
  
  RUN  aderb\_printrb(
    "C:\Pos\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
    "ImpCajas",                    /* RB-REPORT-NAME */
    "",                           /* RB-DB-CONNECTION */
    "O",                          /* RB-INCLUDE-RECORDS */
    "Importes.IdImporte = " + CId,    /* RB-FILTER */
    "",                           /* RB-MEMO-FILE */
    "",                           /* RB-PRINT-DESTINATION */
    "",                          /* RB-PRINTER-NAME */
    "",                           /* RB-PRINTER-PORT */
    "",                           /* RB-OUTPUT-FILE */
    0,                            /* RB-NUMBER-COPIES  - zero */ 
    0,                            /* RB-BEGIN-PAGE - zero */
    0,                            /* RB-END-PAGE - zero */
    no,                           /* RB-TEST-PATTERN */
    "Importe",                    /* RB-WINDOW-TITLE */
    yes,                          /* RB-DISPLAY-ERRORS */
    yes,                          /* RB-DISPLAY-STATUS */
    no,                           /* RB-NO-WAIT */
    "").                        /* RB-OTHER-PARAMETERS */
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

