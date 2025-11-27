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
DEFINE SHARED VARIABLE Empresa AS INTEGER    NO-UNDO.
DEFINE SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE iCli AS INTEGER    NO-UNDO.
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */
DEFINE VARIABLE sigTmp AS INTEGER    NO-UNDO.
DEFINE VARIABLE sigdia AS INTEGER    NO-UNDO.
DEFINE VARIABLE wh AS WIDGET     NO-UNDO.
DEFINE VARIABLE hBr AS HANDLE     NO-UNDO.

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
&Scoped-define INTERNAL-TABLES TmpDetTic Articulo Categoria TmpTic

/* Definitions for BROWSE BROWSE-2                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-2 Categoria.Descripcion ~
TmpDetTic.Arti TmpDetTic.Cantidad TmpDetTic.Precio ~
TmpDetTic.Cantidad * TmpDetTic.Precio 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-2 TmpDetTic.Cantidad ~
TmpDetTic.Precio 
&Scoped-define ENABLED-TABLES-IN-QUERY-BROWSE-2 TmpDetTic
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-BROWSE-2 TmpDetTic
&Scoped-define QUERY-STRING-BROWSE-2 FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket  = TmpTic.IdTicket ~
      AND TmpDetTic.IdTicket = TmpDetTic.IdTicket SHARE-LOCK, ~
      EACH Articulo OF TmpDetTic SHARE-LOCK, ~
      EACH Categoria OF Articulo SHARE-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-2 OPEN QUERY BROWSE-2 FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket  = TmpTic.IdTicket ~
      AND TmpDetTic.IdTicket = TmpDetTic.IdTicket SHARE-LOCK, ~
      EACH Articulo OF TmpDetTic SHARE-LOCK, ~
      EACH Categoria OF Articulo SHARE-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-2 TmpDetTic Articulo Categoria
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-2 TmpDetTic
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-2 Articulo
&Scoped-define THIRD-TABLE-IN-QUERY-BROWSE-2 Categoria


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME TmpTic.IdCliente TmpTic.Fecha ~
TmpTic.NomCli TmpTic.Total 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME TmpTic.IdCliente ~
TmpTic.Fecha TmpTic.NomCli TmpTic.Total 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME TmpTic
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME TmpTic
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-2}
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH TmpTic SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH TmpTic SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME TmpTic
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME TmpTic


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS TmpTic.IdCliente TmpTic.Fecha TmpTic.NomCli ~
TmpTic.Total 
&Scoped-define ENABLED-TABLES TmpTic
&Scoped-define FIRST-ENABLED-TABLE TmpTic
&Scoped-Define ENABLED-OBJECTS BtnBsqCliente BROWSE-2 BtnGuardar 
&Scoped-Define DISPLAYED-FIELDS TmpTic.IdCliente TmpTic.Fecha TmpTic.NomCli ~
TmpTic.Total 
&Scoped-define DISPLAYED-TABLES TmpTic
&Scoped-define FIRST-DISPLAYED-TABLE TmpTic


/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnBsqCliente 
     LABEL "Buscar" 
     SIZE 15 BY 1.43.

DEFINE BUTTON BtnGuardar 
     LABEL "Guardar" 
     SIZE 12 BY 2.38.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-2 FOR 
      TmpDetTic, 
      Articulo, 
      Categoria SCROLLING.

DEFINE QUERY DEFAULT-FRAME FOR 
      TmpTic SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-2 C-Win _STRUCTURED
  QUERY BROWSE-2 SHARE-LOCK NO-WAIT DISPLAY
      Categoria.Descripcion COLUMN-LABEL "Categoria" FORMAT "X(50)":U
            WIDTH 45.2
      TmpDetTic.Arti FORMAT "X(50)":U WIDTH 48.2
      TmpDetTic.Cantidad FORMAT "->,>>>,>>9.999":U WIDTH 20.2
      TmpDetTic.Precio FORMAT "->>,>>9.99":U WIDTH 21.2
      TmpDetTic.Cantidad * TmpDetTic.Precio COLUMN-LABEL "Importe" FORMAT "->,>>>,>>9.99":U
            WIDTH 32.4
  ENABLE
      TmpDetTic.Cantidad
      TmpDetTic.Precio
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 175 BY 21.19
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     TmpTic.IdCliente AT ROW 1.95 COL 15 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 12 BY 1
     TmpTic.Fecha AT ROW 1.95 COL 167 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 13.2 BY 1
     TmpTic.NomCli AT ROW 3.14 COL 15 COLON-ALIGNED
          LABEL "Cliente"
          VIEW-AS FILL-IN 
          SIZE 65 BY 1.48
          FONT 9
     BtnBsqCliente AT ROW 3.14 COL 84
     BROWSE-2 AT ROW 5.05 COL 17
     BtnGuardar AT ROW 26.71 COL 29
     TmpTic.Total AT ROW 26.71 COL 157 COLON-ALIGNED NO-LABEL
          VIEW-AS FILL-IN 
          SIZE 33 BY 1.33
          FONT 9
     "TOTAL:" VIEW-AS TEXT
          SIZE 16 BY 1.19 AT ROW 26.95 COL 139
          FONT 9
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 196.6 BY 30.81.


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
         TITLE              = "Venta de credito"
         HEIGHT             = 30.81
         WIDTH              = 196.6
         MAX-HEIGHT         = 30.81
         MAX-WIDTH          = 212.6
         VIRTUAL-HEIGHT     = 30.81
         VIRTUAL-WIDTH      = 212.6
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
/* SETTINGS FOR FRAME DEFAULT-FRAME
                                                                        */
/* BROWSE-TAB BROWSE-2 BtnBsqCliente DEFAULT-FRAME */
ASSIGN 
       TmpTic.IdCliente:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN TmpTic.NomCli IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
ASSIGN 
       TmpTic.NomCli:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       TmpTic.Total:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-2
/* Query rebuild information for BROWSE BROWSE-2
     _TblList          = "base.TmpDetTic WHERE base.TmpTic <external> ...,base.Articulo OF base.TmpDetTic,base.Categoria OF base.Articulo"
     _Options          = "SHARE-LOCK INDEXED-REPOSITION"
     _JoinCode[1]      = "TmpDetTic.IdTicket  = TmpTic.IdTicket"
     _Where[1]         = "TmpDetTic.IdTicket = TmpDetTic.IdTicket"
     _FldNameList[1]   > base.Categoria.Descripcion
"Categoria.Descripcion" "Categoria" ? "character" ? ? ? ? ? ? no ? no no "45.2" yes no no "U" "" ""
     _FldNameList[2]   > base.TmpDetTic.Arti
"TmpDetTic.Arti" ? ? "character" ? ? ? ? ? ? no ? no no "48.2" yes no no "U" "" ""
     _FldNameList[3]   > base.TmpDetTic.Cantidad
"TmpDetTic.Cantidad" ? ? "decimal" ? ? ? ? ? ? yes ? no no "20.2" yes no no "U" "" ""
     _FldNameList[4]   > base.TmpDetTic.Precio
"TmpDetTic.Precio" ? ? "decimal" ? ? ? ? ? ? yes ? no no "21.2" yes no no "U" "" ""
     _FldNameList[5]   > "_<CALC>"
"TmpDetTic.Cantidad * TmpDetTic.Precio" "Importe" "->,>>>,>>9.99" ? ? ? ? ? ? ? no ? no no "32.4" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-2 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.TmpTic"
     _Query            is NOT OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Venta de credito */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Venta de credito */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-2
&Scoped-define SELF-NAME BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-2 C-Win
ON RETURN OF BROWSE-2 IN FRAME DEFAULT-FRAME /* Browse 2 */
DO:
    APPLY "ENTRY" TO TmpDetTic.Cantidad IN BROWSE BROWSE-2.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME TmpDetTic.Cantidad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL TmpDetTic.Cantidad BROWSE-2 _BROWSE-COLUMN C-Win
ON RETURN OF TmpDetTic.Cantidad IN BROWSE BROWSE-2 /* Cantidad */
DO:
    APPLY "ENTRY" TO TmpDetTic.Precio IN BROWSE BROWSE-2.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME TmpDetTic.Precio
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL TmpDetTic.Precio BROWSE-2 _BROWSE-COLUMN C-Win
ON RETURN OF TmpDetTic.Precio IN BROWSE BROWSE-2 /* Precio */
DO:
    UPDATE TmpDetTic.Cantidad = DECIMAL(TmpDettic.Cantidad:SCREEN-VALUE IN BROWSE BROWSE-2)
        TmpDetTic.Precio = DECIMAL(TmpDetTic.Precio:SCREEN-VALUE).
    APPLY "ENTRY" TO base.TmpTic.NomCli IN FRAME DEFAULT-FRAME.
    RUN CalculaTotal.
    APPLY "ENTRY" TO TmpDetTic.Arti IN BROWSE BROWSE-2.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnBsqCliente
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnBsqCliente C-Win
ON CHOOSE OF BtnBsqCliente IN FRAME DEFAULT-FRAME /* Buscar */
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
            DISPLAY TmpTic.IdCliente TmpTic.NomCli WITH FRAME DEFAULT-FRAME.

            RUN CargaProductos.

        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
    FIND CURRENT TmpTic SHARE-LOCK.

    MESSAGE "Guarda la venta de credito"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp THEN DO:
        RUN ObtenSiguiente.p (INPUT "Ticket", OUTPUT sigue).
        RUN octd.p (INPUT giCajon, OUTPUT SigDia).
        CREATE Ticket.
        ASSIGN Ticket.IdTicket  = sigue + 1
            Ticket.folioTicket = sigdia + 1
            Ticket.Fecha = DATE(TmpTic.Fecha:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
            Ticket.Hora = TIME
            Ticket.IdCliente = TmpTic.IdCliente
            Ticket.IVA = 0
            Ticket.IdEmple = TmpTic.IdEmple
            Ticket.IdEmpresa = Empresa
            Ticket.TOTAL = DECIMAL(base.TmpTic.Total:SCREEN-VALUE)
            Ticket.Efectivo = 0
            Ticket.Copia = 0
            Ticket.IdCajon = giCajon
            Ticket.Stat = 1
            Ticket.Credito = 1.
        RUN IncrementaSiguiente.p (INPUT "Ticket").
    
        FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket AND TmpDetTic.Cantidad <> 0 SHARE-LOCK: /* graba detalle ticket nuevo */
            CREATE DetTicket.
            ASSIGN DetTicket.IdTicket = Ticket.IdTicket
                DetTicket.BTCJ = TmpDetTic.BTCJ
                DetTicket.IdArticulo = TmpDetTic.IdArticulo
                /*DetTicket.IdLote = TmpDetTic.IdLote*/
                DetTicket.Cantidad = TmpDetTic.Cantidad
                DetTicket.Precio = TmpDetTic.Precio
                DetTicket.Tara = TmpDetTic.Tara.
            
            /*RUN AfectaKardex.p (articulo, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
            RUN AfectaKardex.p (DetTicket.IdLote, DetTicket.Cantidad, TODAY, 50, Ticket.IdCliente, STRING(DetTicket.IdTicket), DetTicket.Precio, 0).
            
            DELETE TmpDetTic.
        END.
        
        /*Run RegistraCxc.p (Cliente, FEleab, FecVenta, Referencia, importe, tipo(cargo 1-Abobo 2)*/ 
        Run RegistraCxc.p (Ticket.IdCliente, TODAY, Ticket.Fecha, Ticket.IdTicket, Ticket.Total, 1, "Venta").

        DELETE TmpTic.
        APPLY "CLOSE":U TO THIS-PROCEDURE.
    END.
    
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

  DISPLAY TODAY @ base.TmpTic.Fecha WITH FRAME DEFAULT-FRAME.

  RUN CargaCate.
  RUN CargaTicket.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CalculaTotal C-Win 
PROCEDURE CalculaTotal :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE dTotal AS DECIMAL INITIAL 0   NO-UNDO.


    FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket = TmpTic.IdTicket:
        dTotal = dTotal + (TmpDetTic.Cantidad * TmpDetTic.Precio).
    END.

    BROWSE BROWSE-2:REFRESH().
    DISPLAY dTotal @ TmpTic.TOTAL WITH FRAME DEFAULT-FRAME.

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

    IF SELF:NAME = "Todos" THEN DO:
        {&OPEN-QUERY-BROWSE-2}
    END.
    ELSE DO:
        FIND FIRST Categoria WHERE Categoria.IdCategoria = INTEGER(SELF:NAME) NO-LOCK NO-ERROR.
        IF AVAILABLE Categoria THEN
            HBr = QUERY {&BROWSE-NAME}:HANDLE.
            HBr:QUERY-PREPARE("FOR EACH TmpDetTic WHERE TmpDetTic.IdTicket  = " + string(TmpTic.IdTicket) + " AND TmpDetTic.IdTicket = " + string(TmpDetTic.IdTicket) + " SHARE-LOCK,
                              EACH Articulo OF TmpDetTic SHARE-LOCK, EACH Categoria OF Articulo WHERE Categoria.IdCategoria = " + string(Categoria.IdCategoria) + " SHARE-LOCK").
            HBr:QUERY-OPEN().
    END.

    APPLY "ENTRY" TO TmpDetTic.Arti IN BROWSE BROWSE-2.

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
    
    iRow = 5.05.
    iCol = 4.
    
    DELETE WIDGET-POOL "Categoria" NO-ERROR.
    CREATE WIDGET-POOL "Categoria" PERSISTENT NO-ERROR.

    /* Botón todos */
    CREATE BUTTON wh IN WIDGET-POOL "Categoria"
        ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
        ROW = iRow
        COLUMN = iCol
        WIDTH = 12
        HEIGHT = 2.38
        LABEL = "Todos"
        NAME = "Todos"
        SENSITIVE = TRUE
        VISIBLE = TRUE
        TRIGGERS:
            ON CHOOSE PERSISTEN RUN CargaArt IN THIS-PROCEDURE.
        END.
    iRow = iRow + 2.7.

    
    FOR EACH Categoria WHERE Categoria.Stat > 0 NO-LOCK BY Categoria.Orden:
        CREATE BUTTON wh IN WIDGET-POOL "Categoria"
            ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
            ROW = iRow
            COLUMN = iCol
            WIDTH = 12
            HEIGHT = 2.38
            LABEL = Categoria.Descripcion
            NAME = STRING(Categoria.IdCategoria)
            SENSITIVE = TRUE
            VISIBLE = TRUE
            TRIGGERS:
                ON CHOOSE PERSISTEN RUN CargaArt IN THIS-PROCEDURE.
            END.
        iRow = iRow + 2.7.
        /*wh:LOAD-IMAGE(Articulo.Imagen).*/
        ibutton = ibutton + 1.
    END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaProductos C-Win 
PROCEDURE CargaProductos :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE iOrden AS INTEGER    NO-UNDO.
    DEFINE VARIABLE sigDTmp AS INTEGER    NO-UNDO.

    FIND FIRST TmpTic NO-LOCK NO-ERROR.

    iOrden = 0.
    /* carga todos los productos */
    FOR EACH categoria BY Categoria.Orden:
        FOR EACH Articulo WHERE Articulo.Stat > 0 AND Articulo.IdCategoria = Categoria.IdCategoria NO-LOCK BY Articulo.Orden:
            iOrden = iOrden + 1.
            /* agrega todos los articulos */
            RUN ObtenSiguiente.p (INPUT "TmpDetTic", OUTPUT sigDTmp).
            CREATE TmpDetTic.
            ASSIGN TmpDetTic.Cantidad = 0
                TmpDetTic.BTCJ = 0
                TmpDetTic.IdTicket = TmpTic.IdTicket
                TmpDetTic.Arti = Articulo.Nombre + " " + Articulo.Variedad
                TmpDetTic.IdArticulo = ARticulo.IdArticulo
                TmpDetTic.Precio = Articulo.Precio
                TmpDetTic.OrdenL = iOrden
                TmpDetTic.IdLote = sigDTmp + 1.
            RUN IncrementaSiguiente.p (INPUT "TmpDetTic").
        END.
    END.

    {&OPEN-QUERY-BROWSE-2}

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaTicket C-Win 
PROCEDURE CargaTicket :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/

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
            TmpTic.Fecha = date(TmpTic.Fecha:SCREEN-VALUE IN FRAME DEFAULT-FRAME)
            TmpTic.IdCliente = 0.
        RUN IncrementaSiguiente.p (INPUT "TmpTic").
    END.
    ELSE DO:
        DISPLAY TmpTic.IdCliente TmpTic.NomCli TmpTic.TOTAL WITH FRAME DEFAULT-FRAME.
        DISABLE BtnBsqCliente WITH FRAME DEFAULT-FRAME.
        {&OPEN-QUERY-BROWSE-2}
        RUN CalculaTotal.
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
  IF AVAILABLE TmpTic THEN 
    DISPLAY TmpTic.IdCliente TmpTic.Fecha TmpTic.NomCli TmpTic.Total 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE TmpTic.IdCliente TmpTic.Fecha TmpTic.NomCli BtnBsqCliente BROWSE-2 
         BtnGuardar TmpTic.Total 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

