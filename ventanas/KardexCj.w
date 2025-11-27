&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpKarCJ NO-UNDO LIKE KardexCJ
       FIELD Acum AS INTEGER.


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
DEFINE VARIABLE iStatFI AS INTEGER    NO-UNDO.
DEFINE VARIABLE cModif AS CHARACTER  NO-UNDO.
DEFINE NEW SHARED VARIABLE cTexto AS CHARACTER  NO-UNDO.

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
&Scoped-define INTERNAL-TABLES TmpKarCJ Cliente

/* Definitions for BROWSE BROWSE-2                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-2 TmpKarCJ.IdKardex TmpKarCJ.Fecha ~
Cliente.Nombre TmpKarCJ.Descripcion TmpKarCJ.TipoMov ~
IF (TmpKarCJ.TipoMov = 1) THEN ('Entrada') ELSE ('Salida') ~
TmpKarCJ.Cantidad TmpKarCJ.Acum 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-2 
&Scoped-define QUERY-STRING-BROWSE-2 FOR EACH TmpKarCJ NO-LOCK, ~
      EACH Cliente OF TmpKarCJ OUTER-JOIN NO-LOCK ~
    BY TmpKarCJ.IdKardex DESCENDING INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-2 OPEN QUERY BROWSE-2 FOR EACH TmpKarCJ NO-LOCK, ~
      EACH Cliente OF TmpKarCJ OUTER-JOIN NO-LOCK ~
    BY TmpKarCJ.IdKardex DESCENDING INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-2 TmpKarCJ Cliente
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-2 TmpKarCJ
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-2 Cliente


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-2}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BtnIns BtnSalir FExis BROWSE-2 
&Scoped-Define DISPLAYED-OBJECTS FExis 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnIns 
     LABEL "Ins Mov." 
     SIZE 13 BY 2.62
     FONT 6.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 13 BY 2.62
     FONT 6.

DEFINE VARIABLE FExis AS INTEGER FORMAT "-z,zzz,zz9":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 27 BY 1.43
     FONT 9 NO-UNDO.

DEFINE BUTTON BtnGraba 
     LABEL "Grabar" 
     SIZE 10 BY 4.52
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

DEFINE VARIABLE Fdescrip AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 46 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FMCant AS DECIMAL FORMAT "->,>>,>>9.99":U INITIAL ? 
     VIEW-AS FILL-IN 
     SIZE 22 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE RADIO-SET-2 AS INTEGER 
     VIEW-AS RADIO-SET HORIZONTAL
     RADIO-BUTTONS 
          "Entra", 1,
"Sale", 2
     SIZE 43 BY 1.43
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-2 FOR 
      TmpKarCJ, 
      Cliente SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-2 C-Win _STRUCTURED
  QUERY BROWSE-2 NO-LOCK DISPLAY
      TmpKarCJ.IdKardex COLUMN-LABEL "Id." WIDTH 7.2
      TmpKarCJ.Fecha FORMAT "99/99/99":U WIDTH 12.2
      Cliente.Nombre COLUMN-LABEL "Cliente" FORMAT "X(80)":U WIDTH 32.2
      TmpKarCJ.Descripcion FORMAT "X(50)":U WIDTH 29.2
      TmpKarCJ.TipoMov FORMAT "->,>>>,>>9":U WIDTH 8.2
      IF (TmpKarCJ.TipoMov = 1) THEN ('Entrada') ELSE ('Salida') COLUMN-LABEL "Tipo" FORMAT "X(20)":U
            WIDTH 21.4
      TmpKarCJ.Cantidad FORMAT "->,>>>,>>9":U WIDTH 14.2
      TmpKarCJ.Acum COLUMN-LABEL "Acumulado"
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 151 BY 19.76 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BtnIns AT ROW 5.05 COL 160
     BtnSalir AT ROW 20.52 COL 160
     FExis AT ROW 2.1 COL 109.2 COLON-ALIGNED NO-LABEL
     BROWSE-2 AT ROW 4.1 COL 6
     "Existencia Cajas:" VIEW-AS TEXT
          SIZE 33 BY .95 AT ROW 2.19 COL 78
          FONT 9
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 176.2 BY 23.76.

DEFINE FRAME FRAME-D
     RADIO-SET-2 AT ROW 1.71 COL 8 NO-LABEL
     Fdescrip AT ROW 5.29 COL 5 COLON-ALIGNED NO-LABEL
     FMCant AT ROW 8.14 COL 28 COLON-ALIGNED NO-LABEL
     BUTTON-74 AT ROW 9.81 COL 10
     BUTTON-75 AT ROW 9.81 COL 21
     BUTTON-76 AT ROW 9.81 COL 32
     BUTTON-77 AT ROW 9.81 COL 43
     BUTTON-78 AT ROW 12.19 COL 10
     BUTTON-79 AT ROW 12.19 COL 21
     BUTTON-80 AT ROW 12.19 COL 32
     BUTTON-84 AT ROW 12.19 COL 43
     BUTTON-81 AT ROW 14.57 COL 10
     BUTTON-82 AT ROW 14.57 COL 21
     BUTTON-83 AT ROW 14.57 COL 32
     BtnGraba AT ROW 14.57 COL 43
     BUTTON-85 AT ROW 16.95 COL 10
     BUTTON-86 AT ROW 16.95 COL 32
     "Cantidad" VIEW-AS TEXT
          SIZE 11 BY .62 AT ROW 7.43 COL 36
          FONT 6
     "Concepto" VIEW-AS TEXT
          SIZE 11 BY .62 AT ROW 4.57 COL 7
          FONT 6
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 54 ROW 2.91
         SIZE 59 BY 21.43
         TITLE "Movimiento Caja".


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpKarCJ T "?" NO-UNDO base KardexCJ
      ADDITIONAL-FIELDS:
          FIELD Acum AS INTEGER
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Kardex de Cajas"
         HEIGHT             = 23.76
         WIDTH              = 176.2
         MAX-HEIGHT         = 23.76
         MAX-WIDTH          = 176.2
         VIRTUAL-HEIGHT     = 23.76
         VIRTUAL-WIDTH      = 176.2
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
ASSIGN FRAME FRAME-D:FRAME = FRAME DEFAULT-FRAME:HANDLE.

/* SETTINGS FOR FRAME DEFAULT-FRAME
   Custom                                                               */

DEFINE VARIABLE XXTABVALXX AS LOGICAL NO-UNDO.

ASSIGN XXTABVALXX = FRAME FRAME-D:MOVE-AFTER-TAB-ITEM (FExis:HANDLE IN FRAME DEFAULT-FRAME)
       XXTABVALXX = FRAME FRAME-D:MOVE-BEFORE-TAB-ITEM (BROWSE-2:HANDLE IN FRAME DEFAULT-FRAME)
/* END-ASSIGN-TABS */.

/* BROWSE-TAB BROWSE-2 FRAME-D DEFAULT-FRAME */
ASSIGN 
       FExis:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FRAME FRAME-D
                                                                        */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-2
/* Query rebuild information for BROWSE BROWSE-2
     _TblList          = "Temp-Tables.TmpKarCJ,base.Cliente OF Temp-Tables.TmpKarCJ"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _TblOptList       = ", OUTER"
     _OrdList          = "Temp-Tables.TmpKarCJ.IdKardex|no"
     _FldNameList[1]   > Temp-Tables.TmpKarCJ.IdKardex
"TmpKarCJ.IdKardex" "Id." ? "integer" ? ? ? ? ? ? no ? no no "7.2" yes no no "U" "" ""
     _FldNameList[2]   > Temp-Tables.TmpKarCJ.Fecha
"TmpKarCJ.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "12.2" yes no no "U" "" ""
     _FldNameList[3]   > base.Cliente.Nombre
"Cliente.Nombre" "Cliente" ? "character" ? ? ? ? ? ? no ? no no "32.2" yes no no "U" "" ""
     _FldNameList[4]   > Temp-Tables.TmpKarCJ.Descripcion
"TmpKarCJ.Descripcion" ? ? "character" ? ? ? ? ? ? no ? no no "29.2" yes no no "U" "" ""
     _FldNameList[5]   > Temp-Tables.TmpKarCJ.TipoMov
"TmpKarCJ.TipoMov" ? ? "integer" ? ? ? ? ? ? no ? no no "8.2" yes no no "U" "" ""
     _FldNameList[6]   > "_<CALC>"
"IF (TmpKarCJ.TipoMov = 1) THEN ('Entrada') ELSE ('Salida')" "Tipo" "X(20)" ? ? ? ? ? ? ? no ? no no "21.4" yes no no "U" "" ""
     _FldNameList[7]   > Temp-Tables.TmpKarCJ.Cantidad
"TmpKarCJ.Cantidad" ? ? "integer" ? ? ? ? ? ? no ? no no "14.2" yes no no "U" "" ""
     _FldNameList[8]   > "_<CALC>"
"TmpKarCJ.Acum" "Acumulado" ? ? ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-2 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _Options          = "SHARE-LOCK KEEP-EMPTY"
     _Query            is NOT OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Kardex de Cajas */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Kardex de Cajas */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-D
&Scoped-define SELF-NAME BtnGraba
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGraba C-Win
ON CHOOSE OF BtnGraba IN FRAME FRAME-D /* Grabar */
DO:
    DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.
    ASSIGN RADIO-SET-2 .

    IF DECIMAL(FMCant:SCREEN-VALUE) <> 0 THEN DO:
        hora = STRING(TIME,"HH:MM").
        
        RUN AfeKardexCj.p (INPUT Fdescrip:SCREEN-VALUE, TODAY, INTEGER(FMCant:SCREEN-VALUE), 0, 0, 0, RADIO-SET-2).

        FRAME FRAME-D:HIDDEN = TRUE.
        iStatFI = 0.
        RUN CargaTabla.
        {&OPEN-QUERY-BROWSE-2}
    END.
    ELSE DO:
        MESSAGE "Escriba una Cantidad"
            VIEW-AS ALERT-BOX ERROR BUTTONS OK.
        RETURN NO-APPLY.
    END.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnIns
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnIns C-Win
ON CHOOSE OF BtnIns IN FRAME DEFAULT-FRAME /* Ins Mov. */
DO:
    IF iStatFI = 0 THEN DO:
        FRAME FRAME-D:HIDDEN = FALSE.
        
        RADIO-SET-2 = 2.
        cModif = "".
        iStatFI = 1.
        DISPLAY RADIO-SET-2
            0 @ FMCant WITH FRAME FRAME-D.
        APPLY "ENTRY" TO FMCant IN FRAME FRAME-D.
        RETURN NO-APPLY.
    END.
    ELSE DO:
        FRAME FRAME-D:HIDDEN = TRUE.
        iStatFI = 0.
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


&Scoped-define FRAME-NAME FRAME-D
&Scoped-define SELF-NAME BUTTON-74
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-74 C-Win
ON CHOOSE OF BUTTON-74 IN FRAME FRAME-D /* 7 */
DO:
    RUN EscribeMod ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-75
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-75 C-Win
ON CHOOSE OF BUTTON-75 IN FRAME FRAME-D /* 8 */
DO:
    RUN EscribeMod ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-76
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-76 C-Win
ON CHOOSE OF BUTTON-76 IN FRAME FRAME-D /* 9 */
DO:
    RUN EscribeMod ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-77
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-77 C-Win
ON CHOOSE OF BUTTON-77 IN FRAME FRAME-D /* CE */
DO:
    cModif = "".
    DISPLAY DECIMAL(cModif) @ FMCant WITH FRAME FRAME-D. 
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-78
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-78 C-Win
ON CHOOSE OF BUTTON-78 IN FRAME FRAME-D /* 4 */
DO:
    RUN EscribeMod ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-79
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-79 C-Win
ON CHOOSE OF BUTTON-79 IN FRAME FRAME-D /* 5 */
DO:
    RUN EscribeMod ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-80
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-80 C-Win
ON CHOOSE OF BUTTON-80 IN FRAME FRAME-D /* 6 */
DO:
    RUN EscribeMod ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-81
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-81 C-Win
ON CHOOSE OF BUTTON-81 IN FRAME FRAME-D /* 1 */
DO:
    RUN EscribeMod ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-82
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-82 C-Win
ON CHOOSE OF BUTTON-82 IN FRAME FRAME-D /* 2 */
DO:
    RUN EscribeMod ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-83
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-83 C-Win
ON CHOOSE OF BUTTON-83 IN FRAME FRAME-D /* 3 */
DO:
    RUN EscribeMod ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-84
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-84 C-Win
ON CHOOSE OF BUTTON-84 IN FRAME FRAME-D /* << */
DO:
    cModif = SUBSTRING(cModif, 1 ,LENGTH(cModif) - 1,"CHARACTER").
    DISPLAY DECIMAL(cModif) @ FMCant WITH FRAME FRAME-D.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-85
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-85 C-Win
ON CHOOSE OF BUTTON-85 IN FRAME FRAME-D /* 0 */
DO:
    RUN EscribeMod ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-86
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-86 C-Win
ON CHOOSE OF BUTTON-86 IN FRAME FRAME-D /* . */
DO:
    RUN EscribeMod (".").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Fdescrip
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Fdescrip C-Win
ON MOUSE-SELECT-CLICK OF Fdescrip IN FRAME FRAME-D
DO:
    cTexto = Fdescrip:SCREEN-VALUE.

    RUN DialTeclado.w.

    DISPLAY cTexto @ Fdescrip WITH FRAME FRAME-D.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FMCant
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FMCant C-Win
ON MOUSE-SELECT-CLICK OF FMCant IN FRAME FRAME-D
DO:
    cModif = "".
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-2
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

  FRAME FRAME-D:HIDDEN = TRUE.
  iStatFI = 0.
  RUN CargaTabla.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaTabla C-Win 
PROCEDURE CargaTabla :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE VARIABLE dAcum AS INTEGER    NO-UNDO.
DEFINE VARIABLE cDesc AS CHARACTER FORMAT "X(50)"  NO-UNDO.

EMPTY TEMP-TABLE TmpKarCJ.
dAcum = 0.

FOR EACH KardexCJ:
    CREATE TmpKarCJ.
    ASSIGN TmpKarCJ.Cantidad = KardexCJ.Cantidad
        TmpKarCJ.Fecha = KardexCJ.Fecha
        TmpKarCJ.Descripcion = KardexCJ.Descripcion
        TmpKarCJ.IdCliente = KardexCJ.IdCliente
        TmpKarCJ.IdImporte = KardexCJ.IdImporte 
        TmpKarCJ.IdKardex = KardexCJ.IdKardex 
        TmpKarCJ.IdTicket = KardexCJ.IdTicket
        TmpKarCJ.TipoMov =  KardexCJ.TipoMov.
    IF KardexCJ.TipoMov = 1 THEN DO:
        dAcum = dAcum + KardexCJ.Cantidad.
        UPDATE TmpKarCJ.Acum = dAcum.
    END.
    IF KardexCJ.TipoMov = 2 THEN DO:
        dAcum = dAcum - KardexCJ.Cantidad.
        UPDATE TmpKarCJ.Acum = dAcum.
    END.
    
END.

FIND FIRST ExaCj NO-LOCK NO-ERROR.
IF AVAILABLE ExaCj THEN 
    DISPLAY ExaCj.ExistenciaCj @ FExis WITH FRAME DEFAULT-FRAME.
        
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
  DISPLAY FExis 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE BtnIns BtnSalir FExis BROWSE-2 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  DISPLAY RADIO-SET-2 Fdescrip FMCant 
      WITH FRAME FRAME-D IN WINDOW C-Win.
  ENABLE RADIO-SET-2 Fdescrip FMCant BUTTON-74 BUTTON-75 BUTTON-76 BUTTON-77 
         BUTTON-78 BUTTON-79 BUTTON-80 BUTTON-84 BUTTON-81 BUTTON-82 BUTTON-83 
         BtnGraba BUTTON-85 BUTTON-86 
      WITH FRAME FRAME-D IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-D}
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
  DISPLAY DECIMAL(cModif) @ FMCant WITH FRAME FRAME-D.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

