&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TempRec NO-UNDO LIKE Categoria
       FIELD BndArti AS LOGICAL.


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
DEFINE SHARED VARIABLE Empresa AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE iUsuario AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE cParam AS CHARACTER  NO-UNDO.
DEFINE NEW SHARED VARIABLE iTic AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE RespPag AS LOGICAL    NO-UNDO.
DEFINE NEW SHARED VARIABLE RespEfe AS DECIMAL    NO-UNDO.
DEFINE NEW SHARED VARIABLE dEnvTot AS DECIMAL    NO-UNDO.
DEFINE NEW SHARED VARIABLE iCli AS INTEGER    NO-UNDO.

/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */
DEFINE VARIABLE wh AS HANDLE     NO-UNDO.
DEFINE VARIABLE iTicket AS INTEGER    NO-UNDO.
DEFINE VARIABLE sigdia AS INTEGER    NO-UNDO.
DEFINE VARIABLE iOrden AS INTEGER    NO-UNDO.
DEFINE VARIABLE cAgreg AS CHARACTER  NO-UNDO.
DEFINE VARIABLE iAcampo AS INTEGER    NO-UNDO.
DEFINE VARIABLE lProdu AS LOGICAL    NO-UNDO.
DEFINE VARIABLE lRenumera AS LOGICAL    NO-UNDO.
DEFINE VARIABLE lPermiso AS LOGICAL INITIAL TRUE    NO-UNDO.
DEFINE VARIABLE iCtaTic AS INTEGER    NO-UNDO.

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
&Scoped-define INTERNAL-TABLES TempRec

/* Definitions for BROWSE BROWSE-1                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-1 TempRec.Descripcion 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-1 
&Scoped-define QUERY-STRING-BROWSE-1 FOR EACH TempRec NO-LOCK ~
    BY TempRec.IdCategoria INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-1 OPEN QUERY BROWSE-1 FOR EACH TempRec NO-LOCK ~
    BY TempRec.IdCategoria INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-1 TempRec
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-1 TempRec


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-1}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BtnSelCte FNomCte FFecha BROWSE-1 BtnBorrar ~
BtnModifica BtnSalir FArticulos FTotal BtnGuardar 
&Scoped-Define DISPLAYED-OBJECTS FNomCte FFecha FArticulos FTotal 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnBorrar 
     LABEL "Borrar" 
     SIZE 12 BY 2.14.

DEFINE BUTTON BtnGuardar 
     LABEL "Cobrar" 
     SIZE 14 BY 2.86
     FONT 6.

DEFINE BUTTON BtnModifica 
     LABEL "Modifica" 
     SIZE 12 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 12 BY 2.14.

DEFINE BUTTON BtnSelCte 
     LABEL "Cliente" 
     SIZE 15 BY 1.48.

DEFINE VARIABLE FArticulos AS INTEGER FORMAT "->,>>>,>>9":U INITIAL 0 
     LABEL "Artículos" 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1 NO-UNDO.

DEFINE VARIABLE FFecha AS DATE FORMAT "99/99/99":U 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1 NO-UNDO.

DEFINE VARIABLE FNomCte AS CHARACTER FORMAT "X(256)":U 
     LABEL "Cliente" 
     VIEW-AS FILL-IN 
     SIZE 44 BY 1 NO-UNDO.

DEFINE VARIABLE FTotal AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     LABEL "Total" 
     VIEW-AS FILL-IN 
     SIZE 21 BY 1.43
     FONT 9 NO-UNDO.

DEFINE BUTTON BtnCancelar 
     LABEL "Cancelar" 
     SIZE 13 BY 2.62.

DEFINE BUTTON BtnCEFA 
     LABEL "CE" 
     SIZE 13 BY 5.48
     FONT 9.

DEFINE BUTTON BtnGrdPro 
     LABEL "Enter" 
     SIZE 13 BY 5.48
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

DEFINE VARIABLE Fcantidad AS DECIMAL FORMAT "->>,>>9.999":U INITIAL 0 
     LABEL "Cantidad" 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FImporte AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     LABEL "Importe" 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FImpTotal AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     LABEL "Importe Total" 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FNomArt AS CHARACTER FORMAT "X(256)":U 
     LABEL "Artículo" 
     VIEW-AS FILL-IN 
     SIZE 76 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FPrecio AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     LABEL "Precio" 
     VIEW-AS FILL-IN 
     SIZE 18 BY 1.43
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-1 FOR 
      TempRec SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-1 C-Win _STRUCTURED
  QUERY BROWSE-1 NO-LOCK DISPLAY
      TempRec.Descripcion FORMAT "X(50)":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 71 BY 23.81
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BtnSelCte AT ROW 3.81 COL 227.2
     FNomCte AT ROW 3.86 COL 179.6 COLON-ALIGNED
     FFecha AT ROW 3.86 COL 242 COLON-ALIGNED NO-LABEL
     BROWSE-1 AT ROW 5.52 COL 174
     BtnBorrar AT ROW 5.52 COL 246
     BtnModifica AT ROW 7.91 COL 246
     BtnSalir AT ROW 25.29 COL 246
     FArticulos AT ROW 29.81 COL 183 COLON-ALIGNED
     FTotal AT ROW 30.05 COL 210 COLON-ALIGNED
     BtnGuardar AT ROW 30.05 COL 235
     "Fecha:" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 3.14 COL 248
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 258 BY 32.38.

DEFINE FRAME FRAME-A
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 3 ROW 1.24
         SCROLLABLE SIZE 170 BY 31.91
         TITLE "Artículos".

DEFINE FRAME FRAME-B
     FNomArt AT ROW 1.95 COL 18 COLON-ALIGNED
     Fcantidad AT ROW 3.86 COL 18 COLON-ALIGNED
     FPrecio AT ROW 3.86 COL 43 COLON-ALIGNED
     FImpTotal AT ROW 3.86 COL 76 COLON-ALIGNED
     FImporte AT ROW 5.52 COL 18 COLON-ALIGNED
     BUTTON-50 AT ROW 7.19 COL 9
     BUTTON-51 AT ROW 7.19 COL 23
     BUTTON-52 AT ROW 7.19 COL 37
     BtnCEFA AT ROW 7.19 COL 51
     BUTTON-47 AT ROW 10.05 COL 9
     BUTTON-48 AT ROW 10.05 COL 23
     BUTTON-49 AT ROW 10.05 COL 37
     BUTTON-44 AT ROW 12.91 COL 9
     BUTTON-45 AT ROW 12.91 COL 23
     BUTTON-46 AT ROW 12.91 COL 37
     BtnGrdPro AT ROW 12.91 COL 51
     BUTTON-53 AT ROW 15.76 COL 9
     BUTTON-54 AT ROW 15.76 COL 23
     BUTTON-71 AT ROW 15.76 COL 37
     BtnCancelar AT ROW 15.76 COL 88
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 69 ROW 10.29
         SIZE 105 BY 20.71
         TITLE "Modifica Producto".


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TempRec T "?" NO-UNDO base Categoria
      ADDITIONAL-FIELDS:
          FIELD BndArti AS LOGICAL
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Venta"
         HEIGHT             = 32.38
         WIDTH              = 258
         MAX-HEIGHT         = 35.48
         MAX-WIDTH          = 273.2
         VIRTUAL-HEIGHT     = 35.48
         VIRTUAL-WIDTH      = 273.2
         MIN-BUTTON         = no
         MAX-BUTTON         = no
         RESIZE             = no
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
       FRAME FRAME-B:FRAME = FRAME DEFAULT-FRAME:HANDLE.

/* SETTINGS FOR FRAME DEFAULT-FRAME
                                                                        */
/* BROWSE-TAB BROWSE-1 FFecha DEFAULT-FRAME */
ASSIGN 
       FArticulos:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FFecha:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FNomCte:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       FTotal:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FRAME FRAME-A
                                                                        */
ASSIGN 
       FRAME FRAME-A:HEIGHT           = 31.91
       FRAME FRAME-A:WIDTH            = 170.

/* SETTINGS FOR FRAME FRAME-B
                                                                        */
ASSIGN 
       FImporte:HIDDEN IN FRAME FRAME-B           = TRUE.

ASSIGN 
       FImpTotal:READ-ONLY IN FRAME FRAME-B        = TRUE.

ASSIGN 
       FNomArt:READ-ONLY IN FRAME FRAME-B        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-1
/* Query rebuild information for BROWSE BROWSE-1
     _TblList          = "Temp-Tables.TempRec"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "Temp-Tables.TempRec.IdCategoria|yes"
     _FldNameList[1]   = Temp-Tables.TempRec.Descripcion
     _Query            is OPENED
*/  /* BROWSE BROWSE-1 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Venta */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Venta */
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
ON ROW-DISPLAY OF BROWSE-1 IN FRAME DEFAULT-FRAME
DO:
    DEFINE VARIABLE iColorFondo AS INTEGER    NO-UNDO.

    IF TempRec.BndArti THEN
        iColorFondo = 8.
    ELSE
        iColorFondo = ?.

    ASSIGN TempRec.Descripcion:BGCOLOR IN BROWSE {&BROWSE-NAME} = iColorFondo.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnBorrar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnBorrar C-Win
ON CHOOSE OF BtnBorrar IN FRAME DEFAULT-FRAME /* Borrar */
DO:
    FIND CURRENT TempRec NO-ERROR.
    IF AVAILABLE TempRec THEN DO:
        FIND FIRST TmpDetTic WHERE TmpDetTic.IdLote = TempRec.Orden SHARE-LOCK NO-ERROR.
        IF AVAILABLE TmpDetTic THEN DO:
            DELETE TmpDetTic.

            lRenumera = TRUE.
            RUN CargaRecibo.
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-B
&Scoped-define SELF-NAME BtnCancelar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCancelar C-Win
ON CHOOSE OF BtnCancelar IN FRAME FRAME-B /* Cancelar */
DO:
    FIND CURRENT TmpDetTic SHARE-LOCK NO-ERROR.
    if AVAILABLE TmpDEtTic THEN DO:
        DELETE TmpDetTic.
        FRAME FRAME-B:HIDDEN = TRUE.
        lProdu = TRUE.
        BtnCancelar:VISIBLE IN FRAME FRAME-B = FALSE.
        RUN CargaRecibo.
    END.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCEFA
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCEFA C-Win
ON CHOOSE OF BtnCEFA IN FRAME FRAME-B /* CE */
DO:
    cAgreg = "".
    CASE iAcampo:
        WHEN 1 THEN
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME FRAME-B. 
        WHEN 2 THEN
            DISPLAY DECIMAL(cAgreg) @ FImporte WITH FRAME FRAME-B.
        WHEN 3 THEN
            DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME FRAME-B.
    END CASE.

    RUN CalcPartida.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGrdPro
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGrdPro C-Win
ON CHOOSE OF BtnGrdPro IN FRAME FRAME-B /* Enter */
DO:
    FIND CURRENT TmpDetTic SHARE-LOCK NO-ERROR.
    IF AVAILABLE TmpDetTic THEN DO:
        UPDATE TmpDetTic.Cantidad = DECIMAL(Fcantidad:SCREEN-VALUE)
            TmpDetTic.Precio = DECIMAL(FPrecio:SCREEN-VALUE).
    END.

    FRAME FRAME-B:HIDDEN = TRUE.
    lProdu = TRUE.
    BtnCancelar:VISIBLE IN FRAME FRAME-B = FALSE.
    iAcampo = 0.
    RUN CargaRecibo.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Cobrar */
DO:
    DEFINE VARIABLE hora AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE iReg AS INTEGER    NO-UNDO.
    DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iTic AS INTEGER    NO-UNDO.
    
    hora = string(TIME, "HH:MM AM").
    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO: /* verifica que haya un ticket */ 
        iReg = 0.
        FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket: /* verifica que el ticket tenga registros */
            iReg = iReg + 1.
            IF TmpDetTic.Precio = 0 OR TmpDetTic.Cantidad = 0 THEN DO:
                MESSAGE "El artículo: " + TmpDetTic.Arti + " no tiene precio" SKIP "Ajuste el precio antes de guardar."
                    VIEW-AS ALERT-BOX ERROR BUTTONS OK.
                RETURN NO-APPLY.
            END.
        END.

        IF iReg = 0 THEN
            RETURN NO-APPLY. /* si el ticket no tiene sale */
        ELSE DO: /* comienza a grabar ticket nuevo */

            /* ventana de pago */
            RespPag = ?.
            dEnvTot = DECIMAL(FTotal:SCREEN-VALUE).
            RUN DialPago.w.
            IF RespPag = FALSE THEN
                RETURN NO-APPLY.

            RUN ObtenSiguiente.p (INPUT "Ticket", OUTPUT sigue).
            RUN octd.p (INPUT giCajon, OUTPUT SigDia).
            CREATE Ticket.
            ASSIGN Ticket.IdTicket  = sigue + 1
                Ticket.folioTicket = sigdia + 1
                Ticket.Fecha = DATE(Ffecha:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
                Ticket.Hora = TIME
                Ticket.IdCliente = TmpTic.IdCliente
                Ticket.IVA = 0
                Ticket.IdEmple = TmpTic.IdEmple
                Ticket.IdEmpresa = Empresa
                Ticket.TOTAL = DECIMAL(FTotal:SCREEN-VALUE)
                Ticket.Efectivo = RespEfe
                Ticket.Copia = 0
                Ticket.IdCajon = giCajon
                Ticket.Stat = 1
                Ticket.Credito = 0.
            RUN IncrementaSiguiente.p (INPUT "Ticket").
        
            FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket SHARE-LOCK: /* graba detalle ticket nuevo */
                CREATE DetTicket.
                ASSIGN DetTicket.IdTicket = Ticket.IdTicket
                    DetTicket.BTCJ = TmpDetTic.BTCJ
                    DetTicket.IdArticulo = TmpDetTic.IdArticulo
                    /*DetTicket.IdLote = TmpDetTic.IdLote*/
                    DetTicket.Cantidad = TmpDetTic.Cantidad
                    DetTicket.Precio = TmpDetTic.Precio
                    DetTicket.Tara = TmpDetTic.Tara.

                DELETE TmpDetTic.
            END.
            /*RUN InsCaja.p (INPUT cantidad, referencia, fecha, hora, cajon, tipo(entrada = 1 salida= 2)). */
            RUN InsCaja.p (INPUT Ticket.Total, string(Ticket.IdTicket), Ticket.Fecha, Ticket.Hora, giCajon, 1).
            
            iTic = Ticket.IdTicket. 
        END.

        DELETE TmpTic.
    END.
    RELEASE Ticket.

    RUN Imprime (iTic).
    OUTPUT TO PRINTER.
    PUT CONTROL  CHR(27) + CHR(112) + CHR(48) + CHR(55) + CHR(121).
    OUTPUT CLOSE.

    RUN CargaTmpTic.
    RUN BtnTicket.
    /*FIND LAST TmpTic NO-LOCK NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        DISPLAY TmpTic.NomCli @ FNomCte WITH FRAME DEFAULT-FRAME.
        iTicket = TmpTic.IdTicket.
        RUN CargaRecibo.
    END.
    ELSE DO:
        
        RUN CargaRecibo.
    END.*/
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnModifica
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnModifica C-Win
ON CHOOSE OF BtnModifica IN FRAME DEFAULT-FRAME /* Modifica */
DO:
    FIND CURRENT TempRec NO-ERROR.
    IF AVAILABLE TempRec THEN DO:
        FIND FIRST TmpDetTic WHERE TmpDetTic.IdLote = TempRec.Orden SHARE-LOCK NO-ERROR.
        IF AVAILABLE TmpDetTic THEN DO:
            IF lProdu THEN DO:
                FRAME FRAME-B:HIDDEN = FALSE.
                lProdu = FALSE.
            END.
            DISPLAY TmpDetTic.Arti @ FNomArt
                TmpDetTic.Cantidad @ Fcantidad 
                0 @ FImporte 
                TmpDetTic.Precio @ FPrecio
                (TmpDetTic.Cantidad * TmpDetTic.Precio) @ FImpTotal WITH FRAME FRAME-B.

            APPLY "MOUSE-SELECT-CLICK" TO Fcantidad IN FRAME FRAME-B.
        END.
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


&Scoped-define SELF-NAME BtnSelCte
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSelCte C-Win
ON CHOOSE OF BtnSelCte IN FRAME DEFAULT-FRAME /* Cliente */
DO:
    DEFINE VARIABLE iRespu AS INTEGER    NO-UNDO.

    FIND CURRENT TmpTic NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        /* llama la ventana de seleccion */
        RUN DialCli.w (OUTPUT iRespu).

        IF iCli = ? AND iRespu = ? THEN
            RUN CClientes2.w (OUTPUT iRespu).

        IF iCli <> ? AND iRespu = 1 THEN DO:
            FIND FIRST Cliente WHERE Cliente.IdCliente = iCli NO-LOCK.
            UPDATE TmpTic.IdCliente = Cliente.IdCliente
                TmpTic.NomCli = Cliente.Nombre.
            /*IF iCli <> 1 then
                ENABLE TgCredito WITH FRAME DEFAULT-FRAME.*/
            DISPLAY Cliente.Nombre @ FNomCte WITH FRAME DEFAULT-FRAME.

            RUN BtnTicket.

        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-B
&Scoped-define SELF-NAME BUTTON-44
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-44 C-Win
ON CHOOSE OF BUTTON-44 IN FRAME FRAME-B /* 1 */
DO:
    RUN EscribeNum ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-45
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-45 C-Win
ON CHOOSE OF BUTTON-45 IN FRAME FRAME-B /* 2 */
DO:
    RUN EscribeNum ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-46
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-46 C-Win
ON CHOOSE OF BUTTON-46 IN FRAME FRAME-B /* 3 */
DO:
    RUN EscribeNum ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-47
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-47 C-Win
ON CHOOSE OF BUTTON-47 IN FRAME FRAME-B /* 4 */
DO:
    RUN EscribeNum ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-48
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-48 C-Win
ON CHOOSE OF BUTTON-48 IN FRAME FRAME-B /* 5 */
DO:
    RUN EscribeNum ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-49
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-49 C-Win
ON CHOOSE OF BUTTON-49 IN FRAME FRAME-B /* 6 */
DO:
    RUN EscribeNum ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-50
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-50 C-Win
ON CHOOSE OF BUTTON-50 IN FRAME FRAME-B /* 7 */
DO:
    RUN EscribeNum ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-51
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-51 C-Win
ON CHOOSE OF BUTTON-51 IN FRAME FRAME-B /* 8 */
DO:
    RUN EscribeNum ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-52
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-52 C-Win
ON CHOOSE OF BUTTON-52 IN FRAME FRAME-B /* 9 */
DO:
    RUN EscribeNum ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-53
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-53 C-Win
ON CHOOSE OF BUTTON-53 IN FRAME FRAME-B /* 0 */
DO:
    RUN EscribeNum ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-54
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-54 C-Win
ON CHOOSE OF BUTTON-54 IN FRAME FRAME-B /* . */
DO:
    RUN EscribeNum (".").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-71
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-71 C-Win
ON CHOOSE OF BUTTON-71 IN FRAME FRAME-B /* << */
DO:
    cAgreg = SUBSTRING(cAgreg, 1 ,LENGTH(cAgreg) - 1,"CHARACTER").
    CASE iAcampo:
        WHEN 1 THEN
            DISPLAY DECIMAL(cAgreg) @ FCantidad WITH FRAME FRAME-B.
        WHEN 2 THEN
            DISPLAY DECIMAL(cAgreg) @ FImporte WITH FRAME FRAME-B.
        WHEN 3 THEN
            DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME FRAME-B.
    END CASE.

    RUN CalcPartida.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Fcantidad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Fcantidad C-Win
ON MOUSE-SELECT-CLICK OF Fcantidad IN FRAME FRAME-B /* Cantidad */
DO:
    cAgreg = "".
    iAcampo = 1.
    Fcantidad:FGCOLOR = 9.
    FImporte:FGCOLOR = 0.
    FPrecio:FGCOLOR = 0.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FImporte
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FImporte C-Win
ON MOUSE-SELECT-CLICK OF FImporte IN FRAME FRAME-B /* Importe */
DO:
    cAgreg = "".
    iAcampo = 2.
    Fcantidad:FGCOLOR = 0.
    FImporte:FGCOLOR = 9.
    FPrecio:FGCOLOR = 0.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FPrecio
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPrecio C-Win
ON MOUSE-SELECT-CLICK OF FPrecio IN FRAME FRAME-B /* Precio */
DO:
    IF lPermiso = FALSE THEN DO:
        APPLY "MOUSE-SELECT-CLICK" TO Fcantidad IN FRAME FRAME-B.
        RETURN NO-APPLY.
    END.
    cAgreg = "".
    iAcampo = 3.
    Fcantidad:FGCOLOR = 0.
    FImporte:FGCOLOR = 0.
    FPrecio:FGCOLOR = 9.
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
  FRAME FRAME-B:COL = 148.
  FRAME FRAME-B:ROW = 9.10.
  RUN Permisos.

  DISPLAY TODAY @ FFecha WITH FRAME DEFAULT-FRAME.
  
  BtnCancelar:VISIBLE IN FRAME FRAME-B = FALSE.
  FRAME FRAME-B:HIDDEN = TRUE.
  lProdu = TRUE.

  RUN CargaArt.
  RUN CargaTmpTic.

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
    DEFINE VARIABLE sigDTmp AS INTEGER    NO-UNDO.

    /* toma el artículo */
    FIND FIRST Articulo WHERE Articulo.IdArticulo = INTEGER(SELF:NAME) NO-LOCK NO-ERROR.
    IF AVAILABLE Articulo THEN DO:
        RUN ObtenSiguiente.p (INPUT "TmpDetTic", OUTPUT sigDTmp).
        CREATE TmpDetTic.
        ASSIGN TmpDetTic.Cantidad = 1
            TmpDetTic.BTCJ = 0
            TmpDetTic.IdTicket = TmpTic.IdTicket
            TmpDetTic.Arti = Articulo.Nombre + " " + Articulo.Variedad
            TmpDetTic.IdArticulo = ARticulo.IdArticulo
            TmpDetTic.Precio = Articulo.Precio
            TmpDetTic.OrdenL = iOrden
            TmpDetTic.IdLote = sigDTmp + 1.
        RUN IncrementaSiguiente.p (INPUT "TmpDetTic").
    END.

    RUN CargaRecibo.

    BtnCancelar:HIDDEN IN FRAME FRAME-B = FALSE.

    APPLY "CHOOSE" TO BtnModifica IN FRAME DEFAULT-FRAME.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE BtnTicket C-Win 
PROCEDURE BtnTicket :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE dCol AS DECIMAL    NO-UNDO.
    DEFINE VARIABLE dRow AS DECIMAL    NO-UNDO.

    dCol = 175.
    dRow = 1.48.

    DELETE WIDGET-POOL "TmpTicket" NO-ERROR.
    CREATE WIDGET-POOL "TmpTicket" PERSISTENT NO-ERROR.
    iCtaTic = 0.
    
    FOR EACH TmpTic WHERE TmpTic.Fecha = TODAY:
        CREATE BUTTON wh IN WIDGET-POOL "TmpTicket"
          ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
          ROW = dRow
          COLUMN = dCol
          WIDTH = 16
          HEIGHT = 1.90
          LABEL = TmpTic.NomCli
          NAME = STRING(TmpTic.IdTicket)
          SENSITIVE = TRUE
          VISIBLE = TRUE
          TRIGGERS:
              ON CHOOSE PERSISTEN RUN SelTicket IN THIS-PROCEDURE.
          END.

       iTicket = TmpTic.IdTicket.
       iCtaTic = iCtaTic + 1.
       dCol = dCol + 17.
    END.

    IF iCtaTic < 4 THEN DO:
        CREATE BUTTON wh IN WIDGET-POOL "TmpTicket"
          ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
          ROW = dRow
          COLUMN = dCol
          WIDTH = 16
          HEIGHT = 1.90
          LABEL = "Nuevo"
          NAME = "Nuevo"
          SENSITIVE = TRUE
          VISIBLE = TRUE
          TRIGGERS:
              ON CHOOSE PERSISTEN RUN SelTicket IN THIS-PROCEDURE.
          END.
    END.

    FIND FIRST TmpTic WHERE TmpTic.IdTicket = iTicket NO-LOCK NO-ERROR.
    IF AVAILABLE TmpTic THEN DO:
        DISPLAY TmpTic.NomCli @ FNomCte WITH FRAME DEFAULT-FRAME.
        iTicket = TmpTic.IdTicket.
        RUN CargaRecibo.
        /*IF TmpTic.Credito = 0 THEN
            TgCredito = FALSE.
        ELSE
            TgCredito = TRUE.
        IF TmpTic.IdCliente = 1 THEN
            DISABLE TgCredito WITH FRAME DEFAULT-FRAME.
        ELSE
            ENABLE TgCredito WITH FRAME DEFAULT-FRAME.
        DISPLAY TgCredito WITH FRAME DEFAULT-FRAME.*/
    END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CalcPartida C-Win 
PROCEDURE CalcPartida :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    CASE iAcampo:
        WHEN 1 THEN 
            DISPLAY 0 @ FImporte WITH FRAME FRAME-B.
        WHEN 2 THEN 
            DISPLAY (DECIMAL(FImporte:SCREEN-VALUE) / DECIMAL(FPrecio:SCREEN-VALUE)) @ Fcantidad WITH FRAME FRAME-B.        
    END CASE.

    /* ajusta mayoreo */
    IF iAcampo <> 3 THEN DO:
        FIND FIRST Articulo WHERE Articulo.IdArticulo = TmpDetTic.IdArticulo NO-LOCK NO-ERROR.
        IF AVAILABLE Articulo THEN DO:
            UPDATE TmpDetTic.Precio = Articulo.Precio.
            IF Articulo.UnidMedMay <> 0 AND DECIMAL(FCantidad:SCREEN-VALUE) >= Articulo.UnidMedMay THEN DO:
                UPDATE TmpDetTic.Precio = Articulo.PrecioMedMay.
            END.
            IF Articulo.UnidMayoreo <> 0 AND DECIMAL(FCantidad:SCREEN-VALUE) >= Articulo.UnidMayoreo THEN DO:
                UPDATE TmpDetTic.Precio = Articulo.Mayoreo.
            END.
            DISPLAY TmpDetTic.Precio @ FPrecio WITH FRAME FRAME-B.
        END.
    END.

    DISPLAY (DECIMAL(Fcantidad:SCREEN-VALUE) * DECIMAL(FPrecio:SCREEN-VALUE)) @ FImpTotal WITH FRAME FRAME-B.
    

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
  DEFINE VARIABLE dFrH AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE dFrW AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE dFrVH AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE dFrVW AS DECIMAL    NO-UNDO.
  DEFINE VARIABLE iButton AS INTEGER INITIAL 1   NO-UNDO.
  DEFINE VARIABLE iCuentaInv AS INTEGER    NO-UNDO.
  DEFINE VARIABLE iCate AS INTEGER    NO-UNDO.
  DEFINE VARIABLE cEtiqueta AS CHARACTER  NO-UNDO.
  DEFINE VARIABLE iCatego AS INTEGER    NO-UNDO.

  /*iCate = integer(SELF:NAME).*/

  iRow = 1.48.
  iCol = 3.
  dFrVH = 31.91.
  dFrH = 31.91.
  dFrVW = 168.
  dFrW = 168.
  
  DELETE WIDGET-POOL "Articulos" NO-ERROR.
  CREATE WIDGET-POOL "Articulos" PERSISTENT NO-ERROR.

  /*VIRTUAL-HEIGHT-CHARS, VIRTUAL-HEIGHT-PIXELS, VIRTUAL-WIDTH-CHARS, and VIRTUAL-WIDTH-PIXELS*/
  FRAME FRAME-A:HEIGHT = dFrH.
  FRAME FRAME-A:WIDTH = dFrW.
  FRAME FRAME-A:VIRTUAL-HEIGHT = dFrVH.
  FRAME FRAME-A:VIRTUAL-WIDTH = dFrVW.
  /*FIND FIRST Categoria WHERE Categoria.IdCategoria = iCate NO-LOCK.
  FRAME FRAME-A:TITLE = Categoria.Descripcion.*/
  FOR EACH categoria BY Categoria.Orden:
  FOR EACH Articulo WHERE Articulo.Stat > 0 AND Articulo.IdCategoria = Categoria.IdCategoria NO-LOCK BY Articulo.Orden: /* BY base.Articulo.orden: */
      IF iCatego = 0 OR Articulo.IdCategoria <> iCatego THEN DO:
          IF iCatego <> 0 AND iCol <> 3 THEN DO:
              iCol = 3.
              iRow = iRow + 4.5.
              IF iRow >= 27.48 THEN DO:
                  dFrVH = dFrVH + 4.
                  FRAME FRAME-A:VIRTUAL-HEIGHT = dFrVH.
              END.
          END.
          iCatego = Articulo.IdCategoria.
          CREATE TEXT wh IN WIDGET-POOL "Articulos"
              ASSIGN FRAME = FRAME FRAME-A:HANDLE
              ROW = iRow
              COLUMN = iCol
              WIDTH = 18
              HEIGHT = 0.9
              VISIBLE = TRUE
              RESIZABLE = TRUE
              FONT = 6
              FGCOLOR = 9
              SCREEN-VALUE = Categoria.Descripcion.
          iRow = iRow + 0.9.
      END.
      IF Articulo.Imagen <> "" THEN DO:
          FILE-INFO:FILE-NAME = Articulo.Imagen.
          IF FILE-INFO:FULL-PATHNAME EQ ? THEN DO:
              /* no existe el archivo crea el botón */
              CREATE BUTTON wh IN WIDGET-POOL "Articulos"
                  ASSIGN FRAME = FRAME FRAME-A:HANDLE
                  ROW = iRow
                  COLUMN = iCol
                  WIDTH = 18
                  HEIGHT = 3.5
                  LABEL = Articulo.Nombre + " " + Articulo.Variedad
                  NAME = STRING(Articulo.IdArticulo)
                  SENSITIVE = TRUE
                  VISIBLE = TRUE
                  TAB-STOP = FALSE
                  TRIGGERS:
                    ON CHOOSE PERSISTEN RUN AgregaArt IN THIS-PROCEDURE.
                  END.
              RUN Multiline.p (INPUT wh, ",").
              ibutton = ibutton + 1.
          END.
          ELSE DO:
              CREATE IMAGE wh IN WIDGET-POOL "Articulos"
                  ASSIGN FRAME = FRAME FRAME-A:HANDLE
                  ROW = iRow
                  COLUMN = iCol
                  WIDTH = 18
                  HEIGHT = 3.5
                  STRETCH-TO-FIT = TRUE /*LABEL = Articulo.Nombre*/
                  NAME = STRING(Articulo.IdArticulo)
                  SENSITIVE = TRUE
                  VISIBLE = TRUE
                  TRIGGERS:
                    ON MOUSE-SELECT-CLICK PERSISTEN RUN AgregaArt IN THIS-PROCEDURE.
                  END.
              wh:LOAD-IMAGE(Articulo.Imagen).
              ibutton = ibutton + 1.
          END.
      END.
      ELSE DO:
          CREATE BUTTON wh IN WIDGET-POOL "Articulos"
              ASSIGN FRAME = FRAME FRAME-A:HANDLE
              ROW = iRow
              COLUMN = iCol
              WIDTH = 18
              HEIGHT = 3.5
              LABEL = Articulo.Nombre + " " + Articulo.Variedad
              NAME = STRING(Articulo.IdArticulo)
              SENSITIVE = TRUE
              VISIBLE = TRUE
              TAB-STOP = FALSE
              TRIGGERS:
                ON CHOOSE PERSISTEN RUN AgregaArt IN THIS-PROCEDURE.
              END.
          RUN Multiline.p (INPUT wh, ",").
          ibutton = ibutton + 1.
      END.
      IF Articulo.Variedad = "" THEN
          cEtiqueta = Articulo.Nombre.
      ELSE
          cEtiqueta = Articulo.Variedad.
      CREATE TEXT wh IN WIDGET-POOL "Articulos"
          ASSIGN FRAME = FRAME FRAME-A:HANDLE
          ROW = iRow + 3.6
          COLUMN = iCol + 1
          WIDTH = 18
          HEIGHT = 0.62
          VISIBLE = TRUE
          RESIZABLE = TRUE
          FONT = 6
          SCREEN-VALUE = cEtiqueta.
      iCol = iCol + 20.
      IF iCol > 145 THEN DO:
          iCol = 3.
          iRow = iRow + 4.5.
      END.
      IF iRow >= 27.48 THEN DO:
          dFrVH = dFrVH + 4.
          FRAME FRAME-A:VIRTUAL-HEIGHT = dFrVH.
      END.
      /*IF dFrVH > 31.91 AND dFrVW = 168 THEN DO:
          dFrVW = dFrVW - 6.
          FRAME FRAME-A:VIRTUAL-WIDTH = dFrVW.
      END.*/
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

  iRow = 2.19.
  iCol = 2.
  
  DELETE WIDGET-POOL "Categoria" NO-ERROR.
  CREATE WIDGET-POOL "Categoria" PERSISTENT NO-ERROR.

  FOR EACH Categoria WHERE Categoria.Stat > 0 NO-LOCK BY Categoria.Orden:
      CREATE BUTTON wh IN WIDGET-POOL "Categoria"
          ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
          ROW = iRow
          COLUMN = iCol
          WIDTH = 14
          HEIGHT = 2
          LABEL = Categoria.Descripcion
          NAME = STRING(Categoria.IdCategoria)
          SENSITIVE = TRUE
          VISIBLE = TRUE
          TRIGGERS:
              ON CHOOSE PERSISTEN RUN CargaArt IN THIS-PROCEDURE.
          END.
      iRow = iRow + 3.
      /*wh:LOAD-IMAGE(Articulo.Imagen).*/
      ibutton = ibutton + 1.
  END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaRecibo C-Win 
PROCEDURE CargaRecibo :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE idRec AS INTEGER INITIAL 1   NO-UNDO.
    DEFINE VARIABLE cCaPrIm AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE cCant AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE cPrec AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE cImpo AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE cUnid AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE iCuentaArt AS INTEGER    NO-UNDO.
    DEFINE VARIABLE dTota AS DECIMAL    NO-UNDO.
    
    EMPTY TEMP-TABLE TempRec.
    iCuentaArt = 0.
    dTota = 0.
    iOrden = 1.

    FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = iTicket BY TmpDetTic.OrdenL:
        IF lRenumera THEN
            UPDATE TmpDetTic.OrdenL = iOrden.
        /* el primer campo es la descripcion */
        CREATE TempRec.
        ASSIGN TempRec.IdCategoria = idRec
            TempRec.Descripcion = TmpDetTic.Arti
            TempRec.Orden = TmpDetTic.IdLote
            TempRec.BndArti = TRUE.
        idRec = idRec + 1.

        /* el segundo campo son cantidad precio e importe */
        cCant = STRING(TmpDetTic.Cantidad, "->,>>>,>>9.999").
        cPrec = STRING(TmpDetTic.Precio, "->>,>>>,>>9.99").
        cImpo = STRING(TmpDetTic.Cantidad * TmpDetTic.Precio, "->>>,>>>,>>9.99").
        FIND FIRST Articulo WHERE Articulo.IdArticulo = TmpDetTic.IdArticulo NO-LOCK NO-ERROR.
        IF AVAILABLE Articulo THEN DO:
            IF Articulo.Unidad <> ? THEN
                cUnid = Articulo.Unidad.
            ELSE
                cUnid = "".
        END.
        ELSE
            cUnid = "".

        cCaPrIm = cCant /*+ " " 
            + Articulo.Unidad */ + "  " 
            + cPrec + "  " 
            + cImpo.

        CREATE TempRec.
        ASSIGN TempRec.IdCategoria = idRec
            TempRec.Descripcion = cCaPrIm
            TempRec.Orden = TmpDetTic.IdLote
            TempRec.BndArti = FALSE.
        idRec = idRec + 1.    

        iOrden = iOrden + 1.
        iCuentaArt = iCuentaArt + 1.
        dTota = dTota + (TmpDetTic.Cantidad * TmpDetTic.Precio).
    END.

    lRenumera = FALSE.

    DISPLAY iCuentaArt @ FArticulos
        dTota @ FTotal WITH FRAME DEFAULT-FRAME.
    {&OPEN-QUERY-BROWSE-1}
    APPLY "END" TO BROWSE-1 IN FRAME DEFAULT-FRAME.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaTmpTic C-Win 
PROCEDURE CargaTmpTic :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE VARIABLE sigTmp AS DECIMAL    NO-UNDO.
    
    FIND FIRST TmpTic WHERE TmpTic.Fecha = TODAY NO-LOCK NO-ERROR.
    IF NOT AVAILABLE TmpTic THEN DO:
        /* crea uno nuevo */
        FIND LAST Ticket WHERE Ticket.Fecha = TODAY NO-LOCK NO-ERROR.
        IF AVAILABLE Ticket THEN
            sigdia = Ticket.folioTicket + 1.
        ELSE
            sigdia = 1.

        /* guarda el ticket en la tabla temporal */
        RUN ObtenSiguiente.p (INPUT "TmpTic", OUTPUT sigTmp).
        CREATE TmpTic.
        ASSIGN TmpTic.IdTicket = sigTmp + 1
            TmpTic.folioTicket = sigdia
            TmpTic.IdCajon = giCajon
            TmpTic.Fecha = date(Ffecha:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
            TmpTic.IdCliente = 1.
        RUN IncrementaSiguiente.p (INPUT "TmpTic").

        iTicket = TmpTic.IdTicket.
        
        FIND FIRST Cliente WHERE Cliente.IdCliente = 1 NO-LOCK.
        UPDATE TmpTic.NomCli = Cliente.Nombre.
        DISPLAY TmpTic.NomCli @ FNomCte WITH FRAME DEFAULT-FRAME.
        /*TgCredito = FALSE.
        DISPLAY TgCredito WITH FRAME DEFAULT-FRAME.
        DISABLE TgCredito WITH FRAME DEFAULT-FRAME.*/
    END.
    
    RUN BtnTicket.
    /*ELSE DO:
        cNomCte = TmpTic.NomCli.
        iTicket = TmpTic.IdTicket.
    END. */
    
    /*DISPLAY cNomCte @ FNomCte WITH FRAME DEFAULT-FRAME.
    RUN CargaRecibo.*/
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
  DISPLAY FNomCte FFecha FArticulos FTotal 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE BtnSelCte FNomCte FFecha BROWSE-1 BtnBorrar BtnModifica BtnSalir 
         FArticulos FTotal BtnGuardar 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW FRAME FRAME-A IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-A}
  DISPLAY FNomArt Fcantidad FPrecio FImpTotal FImporte 
      WITH FRAME FRAME-B IN WINDOW C-Win.
  ENABLE FNomArt Fcantidad FPrecio FImpTotal FImporte BUTTON-50 BUTTON-51 
         BUTTON-52 BtnCEFA BUTTON-47 BUTTON-48 BUTTON-49 BUTTON-44 BUTTON-45 
         BUTTON-46 BtnGrdPro BUTTON-53 BUTTON-54 BUTTON-71 BtnCancelar 
      WITH FRAME FRAME-B IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-B}
  VIEW C-Win.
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
            DISPLAY DECIMAL(cAgreg) @ Fcantidad WITH FRAME FRAME-B.
        END.
        WHEN 2 THEN DO:
            cAgreg = cAgreg + ipNum.
            DISPLAY DECIMAL(cAgreg) @ FImporte WITH FRAME FRAME-B.
        END.
        WHEN 3 THEN DO:
            cAgreg = cAgreg + ipNum.
            DISPLAY DECIMAL(cAgreg) @ FPrecio WITH FRAME FRAME-B .
        END.
    END CASE.

    RUN CalcPartida.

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
    DEFINE INPUT  PARAMETER ipTick AS INTEGER    NO-UNDO.
    DEFINE VARIABLE cFiltro AS CHARACTER  NO-UNDO.

    FIND FIRST Ticket WHERE Ticket.IdTicket = ipTick NO-LOCK.

    cFiltro = "Ticket.IdTicket = " + STRING(Ticket.IdTicket).
  
  RUN  aderb\_prntrb2.p(
    "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
    "Ticket",                    /* RB-REPORT-NAME */
    cParam,                           /* RB-DB-CONNECTION */
    "O",                          /* RB-INCLUDE-RECORDS */
    cFiltro,                      /* RB-FILTER */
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
    no,                          /* RB-DISPLAY-STATUS */
    yes,                           /* RB-NO-WAIT */
    "",                        /* RB-OTHER-PARAMETERS */
    "status.out").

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
        IF Usuarios.Nivel <> 1 THEN DO:
            lPermiso = FALSE.
            FPrecio:READ-ONLY IN FRAME FRAME-B = TRUE.
        END.
    END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE SelTicket C-Win 
PROCEDURE SelTicket :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE sigTmp AS INTEGER    NO-UNDO.
    DEFINE VARIABLE cNomCte AS CHARACTER  NO-UNDO.

    IF SELF:NAME <> "Nuevo" THEN DO:
        /* Cambia el ticket pulsado */
        FIND FIRST TmpTic WHERE TmpTic.IdTicket = INTEGER(SELF:NAME) NO-LOCK NO-ERROR.
        IF AVAILABLE TmpTic THEN DO:
            DISPLAY TmpTic.NomCli @ FNomCte WITH FRAME DEFAULT-FRAME.
            iTicket = TmpTic.IdTicket.
            RUN CargaRecibo.
            /*IF TmpTic.Credito = 0 THEN
                TgCredito = FALSE.
            ELSE
                TgCredito = TRUE.
            IF TmpTic.IdCliente = 1 THEN
                DISABLE TgCredito WITH FRAME DEFAULT-FRAME.
            ELSE
                ENABLE TgCredito WITH FRAME DEFAULT-FRAME.
            DISPLAY TgCredito WITH FRAME DEFAULT-FRAME.*/
        END.
    END.
    IF SELF:NAME = "Nuevo" AND iCtaTic < 4 THEN DO:
        /* crea uno nuevo */
        FIND LAST Ticket WHERE Ticket.Fecha = TODAY NO-LOCK NO-ERROR.
        IF AVAILABLE Ticket THEN
            sigdia = Ticket.folioTicket + 1.
        ELSE
            sigdia = 1.

        /* guarda el ticket en la tabla temporal */
        RUN ObtenSiguiente.p (INPUT "TmpTic", OUTPUT sigTmp).
        CREATE TmpTic.
        ASSIGN TmpTic.IdTicket = sigTmp + 1
            TmpTic.folioTicket = sigdia
            TmpTic.IdCajon = giCajon
            TmpTic.Fecha = date(Ffecha:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
            TmpTic.IdCliente = 1.
        RUN IncrementaSiguiente.p (INPUT "TmpTic").

        iTicket = TmpTic.IdTicket.
        
        FIND FIRST Cliente WHERE Cliente.IdCliente = 1 NO-LOCK.
        UPDATE TmpTic.NomCli = Cliente.Nombre.

        DISPLAY TmpTic.NomCli @ FNomCte WITH FRAME DEFAULT-FRAME.
        RUN CargaRecibo.
        RUN BtnTicket.

        FIND FIRST TmpTic WHERE TmpTic.IdTicket = iTicket NO-ERROR.
        /*TgCredito = FALSE.
        DISPLAY TgCredito WITH FRAME DEFAULT-FRAME.
        DISABLE TgCredito WITH FRAME DEFAULT-FRAME.*/
    END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

