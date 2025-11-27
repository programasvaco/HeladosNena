&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpCaja NO-UNDO LIKE Caja
       FIELD Mov AS CHARACTER FORMAT "X(15)"
       FIELD Tic AS INTEGER
       FIELD Cte AS CHARACTER FORMAT "X(15)".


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
DEFINE SHARED VARIABLE iUsuario AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE cTexto AS CHARACTER  NO-UNDO.
DEFINE NEW SHARED VARIABLE fecha AS DATE       NO-UNDO.
DEFINE VARIABLE HBr AS HANDLE     NO-UNDO.
/* Parameters Definitions ---                                           */


/* Local Variable Definitions ---                                       */

DEFINE VARIABLE fecha1 AS DATE       NO-UNDO.
DEFINE VARIABLE cModif AS CHARACTER  NO-UNDO.
DEFINE VARIABLE iStatFI AS INTEGER    NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-6

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES TmpCaja

/* Definitions for BROWSE BROWSE-6                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-6 TmpCaja.Fecha ~
STRING (integer(TmpCaja.Hora),"HH:MM AM") TmpCaja.Mov TmpCaja.Tic ~
TmpCaja.Cte TmpCaja.Referencia TmpCaja.Cantidad 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-6 
&Scoped-define QUERY-STRING-BROWSE-6 FOR EACH TmpCaja NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-6 OPEN QUERY BROWSE-6 FOR EACH TmpCaja NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-6 TmpCaja
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-6 TmpCaja


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-6}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BROWSE-6 BtnIns BtnSalir FSaldo BtnCorte ~
BtnCorte-2 
&Scoped-Define DISPLAYED-OBJECTS FSaldo 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnCorte 
     LABEL "Corte" 
     SIZE 13 BY 2.62
     FONT 6.

DEFINE BUTTON BtnCorte-2 
     LABEL "Corte x Día" 
     SIZE 13 BY 2.62
     FONT 6.

DEFINE BUTTON BtnIns 
     LABEL "Ins Mov." 
     SIZE 13 BY 2.62
     FONT 6.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 13 BY 2.62
     FONT 6.

DEFINE VARIABLE FSaldo AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 25 BY 1.19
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
DEFINE QUERY BROWSE-6 FOR 
      TmpCaja SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-6 C-Win _STRUCTURED
  QUERY BROWSE-6 NO-LOCK DISPLAY
      TmpCaja.Fecha FORMAT "99/99/99":U
      STRING (integer(TmpCaja.Hora),"HH:MM AM") COLUMN-LABEL "Hora" FORMAT "X(8)":U
            WIDTH 15.6
      TmpCaja.Mov COLUMN-LABEL "Movimiento" FORMAT "X(15)":U WIDTH 11.8
      TmpCaja.Tic COLUMN-LABEL "Ticket" FORMAT "->>,>>9":U WIDTH 8.2
      TmpCaja.Cte COLUMN-LABEL "Cliente" FORMAT "X(50)":U WIDTH 29.2
      TmpCaja.Referencia FORMAT "X(80)":U WIDTH 22.6
      TmpCaja.Cantidad FORMAT "->,>>>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 124.4 BY 24.05 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BROWSE-6 AT ROW 3.1 COL 8.6
     BtnIns AT ROW 3.29 COL 134
     BtnSalir AT ROW 23.52 COL 135
     FSaldo AT ROW 1.48 COL 93 COLON-ALIGNED NO-LABEL
     BtnCorte AT ROW 10.05 COL 134
     BtnCorte-2 AT ROW 13.38 COL 134
     "Saldo:" VIEW-AS TEXT
          SIZE 12 BY .95 AT ROW 1.71 COL 82
          FONT 9
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 149.8 BY 28.1.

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
         AT COL 50 ROW 6.24
         SIZE 59 BY 21.43
         TITLE "Movimiento Caja".


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpCaja T "?" NO-UNDO base Caja
      ADDITIONAL-FIELDS:
          FIELD Mov AS CHARACTER FORMAT "X(15)"
          FIELD Tic AS INTEGER
          FIELD Cte AS CHARACTER FORMAT "X(15)"
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Reporte de Caja"
         HEIGHT             = 28.1
         WIDTH              = 149.8
         MAX-HEIGHT         = 28.1
         MAX-WIDTH          = 157.8
         VIRTUAL-HEIGHT     = 28.1
         VIRTUAL-WIDTH      = 157.8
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

ASSIGN XXTABVALXX = FRAME FRAME-D:MOVE-AFTER-TAB-ITEM (BtnIns:HANDLE IN FRAME DEFAULT-FRAME)
       XXTABVALXX = FRAME FRAME-D:MOVE-BEFORE-TAB-ITEM (BtnSalir:HANDLE IN FRAME DEFAULT-FRAME)
/* END-ASSIGN-TABS */.

/* BROWSE-TAB BROWSE-6 1 DEFAULT-FRAME */
ASSIGN 
       FSaldo:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FRAME FRAME-D
                                                                        */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-6
/* Query rebuild information for BROWSE BROWSE-6
     _TblList          = "Temp-Tables.TmpCaja"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   = Temp-Tables.TmpCaja.Fecha
     _FldNameList[2]   > "_<CALC>"
"STRING (integer(TmpCaja.Hora),""HH:MM AM"")" "Hora" "X(8)" ? ? ? ? ? ? ? no ? no no "15.6" yes no no "U" "" ""
     _FldNameList[3]   > "_<CALC>"
"TmpCaja.Mov" "Movimiento" "X(15)" ? ? ? ? ? ? ? no ? no no "11.8" yes no no "U" "" ""
     _FldNameList[4]   > "_<CALC>"
"TmpCaja.Tic" "Ticket" "->>,>>9" ? ? ? ? ? ? ? no ? no no "8.2" yes no no "U" "" ""
     _FldNameList[5]   > "_<CALC>"
"TmpCaja.Cte" "Cliente" "X(50)" ? ? ? ? ? ? ? no ? no no "29.2" yes no no "U" "" ""
     _FldNameList[6]   > Temp-Tables.TmpCaja.Referencia
"Referencia" ? ? "character" ? ? ? ? ? ? no ? no no "22.6" yes no no "U" "" ""
     _FldNameList[7]   = Temp-Tables.TmpCaja.Cantidad
     _Query            is OPENED
*/  /* BROWSE BROWSE-6 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Reporte de Caja */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Reporte de Caja */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCorte
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCorte C-Win
ON CHOOSE OF BtnCorte IN FRAME DEFAULT-FRAME /* Corte */
DO:
    DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

    MESSAGE "Realizar corte a caja"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp THEN DO:
        RUN ObtenSiguiente.p (INPUT "Corte", OUTPUT sigue).
        CREATE Corte.
        ASSIGN Corte.FechaCorte = TODAY
            Corte.IdCajon = giCajon
            Corte.IdCorte = sigue + 1 
            Corte.Saldo = DECIMAL(FSaldo:SCREEN-VALUE)
            Corte.Stat = 1.
        
        RUN IncrementaSiguiente.p (INPUT "Corte").
        FOR EACH Caja WHERE Caja.IdCorte = 0 AND Caja.IdCajon = giCajon SHARE-LOCK:
            IF Caja.Tipo = 1 THEN DO:
                UPDATE Caja.IdCorte = Corte.IdCorte.
                FIND FIRST Ticket WHERE Ticket.IdTicket = integer(Caja.Referencia) NO-LOCK NO-ERROR.
                IF NOT AVAILABLE Ticket THEN DO:
                    CREATE DetCorte.
                    ASSIGN DetCorte.IdCorte = Corte.IdCorte
                        DetCorte.IdArticulo = 0
                        DetCorte.IdCategoria = 0
                        DetCorte.Referencia = Caja.Referencia
                        DetCorte.TotalVta = Caja.Cantidad.
                END.
                ELSE DO:
                    FOR EACH DetTicket WHERE DetTicket.IdTicket = integer(Caja.Referencia):
                        FIND FIRST DetCorte WHERE DetCorte.IdCorte = Corte.IdCorte AND DetCorte.IdArticulo = DetTicket.IdArticulo SHARE-LOCK NO-ERROR.
                        IF AVAILABLE DetCorte THEN DO:
                            UPDATE DetCorte.TotalVta = DetCorte.TotalVta + (DetTicket.Cantidad * DetTicket.Precio).
                        END.
                        ELSE DO:
                            FIND FIRST Articulo WHERE Articulo.IdArticulo = DetTicket.IdArticulo NO-LOCK.
                            CREATE DetCorte.
                            ASSIGN DetCorte.IdCorte = Corte.IdCorte
                                DetCorte.IdArticulo = DetTicket.IdArticulo
                                DetCorte.IdCategoria = Articulo.IdCategoria
                                DetCorte.TotalVta = (DetTicket.Cantidad * DetTicket.Precio).
                        END.
                    END.
                END.
            END.
            ELSE DO:
                UPDATE Caja.IdCorte = Corte.IdCorte.
                CREATE DetCorte.
                ASSIGN DetCorte.IdCorte = Corte.IdCorte
                    DetCorte.IdArticulo = 0
                    DetCorte.IdCategoria = 0
                    DetCorte.Referencia = Caja.Referencia
                    DetCorte.TotalVta = Caja.Cantidad.
            END.
        END.
        FIND FIRST Cajon WHERE Cajon.IdCajon = giCajon SHARE-LOCK.
        UPDATE Cajon.Saldo = 0.
        MESSAGE "Corte Realizado" SKIP "Se retiro " + STRING(Corte.Saldo)
            VIEW-AS ALERT-BOX INFO BUTTONS OK.

        {&OPEN-QUERY-{&BROWSE-NAME}}
        RUN CalcSaldo.

        RELEASE DetCorte.
        RELEASE Corte.

        MESSAGE "¿Imprime el corte?"
            VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE rsp AS LOG.
        IF rsp THEN
            RUN Imprime (INPUT string(sigue + 1)).

    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCorte-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCorte-2 C-Win
ON CHOOSE OF BtnCorte-2 IN FRAME DEFAULT-FRAME /* Corte x Día */
DO:
    DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

    RUN Dfecha.w.

    IF fecha <> ? THEN DO:
        RUN utilcaja.p (INPUT giCajon, fecha).
    END.
    
    RUN CargaCaja.
    RUN CalcSaldo.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-D
&Scoped-define SELF-NAME BtnGraba
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGraba C-Win
ON CHOOSE OF BtnGraba IN FRAME FRAME-D /* Grabar */
DO:
    DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.

    IF DECIMAL(FMCant:SCREEN-VALUE) <> 0 THEN DO:
        hora = STRING(TIME,"HH:MM").
        /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
        RUN InsCaja.p (INPUT DECIMAL(FMCant:SCREEN-VALUE), Fdescrip:SCREEN-VALUE, TODAY, hora, giCajon, INTEGER(RADIO-SET-2:SCREEN-VALUE)).

        FRAME FRAME-D:HIDDEN = TRUE.
        iStatFI = 0.
        RUN CalcSaldo.
        RUN CargaCaja.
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
&Scoped-define BROWSE-NAME BROWSE-6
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

  RUN AjsBtn.
  
  FRAME FRAME-D:HIDDEN = TRUE.
  RUN Permisos.
  
  FIND FIRST Cajon WHERE Cajon.IdCajon = giCajon NO-LOCK.
  RUN CargaCaja.
  DISPLAY Cajon.Saldo @ FSaldo WITH FRAME {&FRAME-NAME}.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE AjsBtn C-Win 
PROCEDURE AjsBtn :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE HBtn AS HANDLE     NO-UNDO.

  ASSIGN HBtn = BtnCorte-2:HANDLE IN FRAME DEFAULT-FRAME.

  RUN Multiline.p (INPUT HBtn, "'").

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CalcSaldo C-Win 
PROCEDURE CalcSaldo :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE dSal AS DECIMAL    NO-UNDO.

  dSal = 0.
  FOR EACH Caja WHERE Caja.Stat > 0 AND Caja.IdCorte = 0 AND base.Caja.IdCajon = giCajon NO-LOCK:
      IF Caja.Tipo = 1 THEN 
          dSal = dSal + base.Caja.Cantidad.
      ELSE 
          dSal = dSal - base.Caja.Cantidad.
   END.

   DISPLAY dSal @ FSaldo WITH FRAME {&FRAME-NAME}.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCaja C-Win 
PROCEDURE CargaCaja :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  EMPTY TEMP-TABLE TmpCaja.
  
  FOR EACH Caja WHERE Caja.Stat > 0 AND Caja.IdCorte = 0 AND Caja.IdCajon = giCajon NO-LOCK:
      CREATE TmpCaja.
      UPDATE TmpCaja.Cantidad = Caja.Cantidad
          TmpCaja.Fecha = Caja.Fecha
          TmpCaja.Hora = Caja.Hora
          TmpCaja.IdCaja = Caja.IdCaja 
          TmpCaja.IdCajon = Caja.IdCajon 
          TmpCaja.IdCorte = Caja.IdCorte
          TmpCaja.Referencia = Caja.Referencia
          TmpCaja.Stat = Caja.Stat
          TmpCaja.Tipo = Caja.Tipo.

      IF Caja.Tipo = 1 THEN 
          UPDATE TmpCaja.Mov = "Entrada".
      ELSE 
          UPDATE TmpCaja.Mov = "Salida".
      FIND FIRST Ticket WHERE Ticket.IdTicket = INTEGER(Caja.Referencia) NO-LOCK NO-ERROR.
      IF AVAILABLE Ticket THEN DO:
          UPDATE TmpCaja.Tic = Ticket.folioTicket.
          FIND FIRST Cliente WHERE Cliente.IdCliente = Ticket.IdCliente NO-LOCK NO-ERROR.
          IF AVAILABLE Cliente THEN DO:
              UPDATE TmpCaja.Cte = Cliente.Nombre.
          END.
      END.
   END.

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
  DISPLAY FSaldo 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE BROWSE-6 BtnIns BtnSalir FSaldo BtnCorte BtnCorte-2 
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

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Imprime C-Win 
PROCEDURE Imprime :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE INPUT  PARAMETER ipCorte AS CHARACTER  NO-UNDO.
    RUN  aderb\_printrb(
        "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
        "corte",                    /* RB-REPORT-NAME */
        "",                           /* RB-DB-CONNECTION */
        "O",                          /* RB-INCLUDE-RECORDS */
        "Corte.IdCorte = " + ipCorte,    /* RB-FILTER */
        "",                           /* RB-MEMO-FILE */
        "",                           /* RB-PRINT-DESTINATION */
        "",                          /* RB-PRINTER-NAME */
        "",                           /* RB-PRINTER-PORT */
        "",                           /* RB-OUTPUT-FILE */
        0,                            /* RB-NUMBER-COPIES  - zero */ 
        0,                            /* RB-BEGIN-PAGE - zero */
        0,                            /* RB-END-PAGE - zero */
        no,                           /* RB-TEST-PATTERN */
        "Corte",                    /* RB-WINDOW-TITLE */
        yes,                          /* RB-DISPLAY-ERRORS */
        yes,                          /* RB-DISPLAY-STATUS */
        no,                           /* RB-NO-WAIT */
        "").                        /* RB-OTHER-PARAMETERS */
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Permisos C-Win 
PROCEDURE Permisos :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/

FIND FIRST Usuarios WHERE Usuarios.IdUsuario = iUsuario NO-LOCK NO-ERROR.
IF AVAILABLE Usuarios THEN DO:
    CASE Usuarios.Nivel:
        WHEN 0 THEN
            DISABLE BtnCorte WITH FRAME DEFAULT-FRAME.
        WHEN 1 THEN
            ENABLE BtnCorte WITH FRAME DEFAULT-FRAME.
    END CASE.
END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

