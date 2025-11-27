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

/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */
DEFINE VARIABLE HBr AS HANDLE     NO-UNDO.
DEFINE VARIABLE HBr2 AS HANDLE     NO-UNDO.
DEFINE VARIABLE iCatego AS INTEGER    NO-UNDO.
DEFINE VARIABLE iArticu AS INTEGER    NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define BROWSE-NAME BROWSE-19

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Articulo Inventario Categoria

/* Definitions for BROWSE BROWSE-19                                     */
&Scoped-define FIELDS-IN-QUERY-BROWSE-19 Articulo.Nombre 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-19 
&Scoped-define QUERY-STRING-BROWSE-19 FOR EACH Articulo ~
      WHERE Articulo.CodBar = "" NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-19 OPEN QUERY BROWSE-19 FOR EACH Articulo ~
      WHERE Articulo.CodBar = "" NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-19 Articulo
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-19 Articulo


/* Definitions for BROWSE BROWSE-20                                     */
&Scoped-define FIELDS-IN-QUERY-BROWSE-20 Articulo.Nombre ~
Categoria.Descripcion Inventario.Variedad Inventario.PrecioLista ~
Inventario.PrecioMin 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-20 
&Scoped-define QUERY-STRING-BROWSE-20 FOR EACH Articulo ~
      WHERE Articulo.CodBar = "" NO-LOCK, ~
      EACH Inventario OF Articulo NO-LOCK, ~
      EACH Categoria OF Articulo NO-LOCK ~
    BY Articulo.Nombre
&Scoped-define OPEN-QUERY-BROWSE-20 OPEN QUERY BROWSE-20 FOR EACH Articulo ~
      WHERE Articulo.CodBar = "" NO-LOCK, ~
      EACH Inventario OF Articulo NO-LOCK, ~
      EACH Categoria OF Articulo NO-LOCK ~
    BY Articulo.Nombre.
&Scoped-define TABLES-IN-QUERY-BROWSE-20 Articulo Inventario Categoria
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-20 Articulo
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-20 Inventario
&Scoped-define THIRD-TABLE-IN-QUERY-BROWSE-20 Categoria


/* Definitions for BROWSE BROWSE-5                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-5 Categoria.Descripcion 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-5 
&Scoped-define QUERY-STRING-BROWSE-5 FOR EACH Categoria NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-5 OPEN QUERY BROWSE-5 FOR EACH Categoria NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-5 Categoria
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-5 Categoria


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-20}

/* Definitions for FRAME FRAME-B                                        */
&Scoped-define OPEN-BROWSERS-IN-QUERY-FRAME-B ~
    ~{&OPEN-QUERY-BROWSE-5}

/* Definitions for FRAME FRAME-C                                        */
&Scoped-define OPEN-BROWSERS-IN-QUERY-FRAME-C ~
    ~{&OPEN-QUERY-BROWSE-19}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS FCategoria FNombre Fvariedad FPrecioL ~
FPrecioM BtnGuardar BROWSE-20 BtnSalir 
&Scoped-Define DISPLAYED-OBJECTS FCategoria FNombre Fvariedad FPrecioL ~
FPrecioM 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnGuardar 
     LABEL "Guardar" 
     SIZE 15 BY 2.1.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 15 BY 1.91.

DEFINE VARIABLE FCategoria AS CHARACTER FORMAT "X(256)":U 
     LABEL "Categoria" 
     VIEW-AS FILL-IN 
     SIZE 70 BY 1 NO-UNDO.

DEFINE VARIABLE FNombre AS CHARACTER FORMAT "X(256)":U 
     LABEL "Articulo" 
     VIEW-AS FILL-IN 
     SIZE 70 BY 1 NO-UNDO.

DEFINE VARIABLE FPrecioL AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     LABEL "Precio Lista" 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1 NO-UNDO.

DEFINE VARIABLE FPrecioM AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     LABEL "Precio Min." 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1 NO-UNDO.

DEFINE VARIABLE Fvariedad AS CHARACTER FORMAT "X(256)":U 
     LABEL "Variedad" 
     VIEW-AS FILL-IN 
     SIZE 70 BY 1 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-19 FOR 
      Articulo SCROLLING.

DEFINE QUERY BROWSE-20 FOR 
      Articulo, 
      Inventario, 
      Categoria SCROLLING.

DEFINE QUERY BROWSE-5 FOR 
      Categoria SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-19
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-19 C-Win _STRUCTURED
  QUERY BROWSE-19 NO-LOCK DISPLAY
      Articulo.Nombre FORMAT "X(50)":U WIDTH 65.2
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 69.6 BY 8.52 EXPANDABLE.

DEFINE BROWSE BROWSE-20
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-20 C-Win _STRUCTURED
  QUERY BROWSE-20 NO-LOCK DISPLAY
      Articulo.Nombre FORMAT "X(50)":U WIDTH 44.2
      Categoria.Descripcion FORMAT "X(50)":U WIDTH 29.2
      Inventario.Variedad FORMAT "X(50)":U WIDTH 35.2
      Inventario.PrecioLista FORMAT "->,>>>,>>9.99":U WIDTH 21.2
      Inventario.PrecioMin FORMAT "->>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 160 BY 19.05 EXPANDABLE.

DEFINE BROWSE BROWSE-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-5 C-Win _STRUCTURED
  QUERY BROWSE-5 NO-LOCK DISPLAY
      Categoria.Descripcion FORMAT "X(50)":U WIDTH 65.2
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 70 BY 9.52 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     FCategoria AT ROW 1.71 COL 16 COLON-ALIGNED
     FNombre AT ROW 3.14 COL 16 COLON-ALIGNED
     Fvariedad AT ROW 4.33 COL 16 COLON-ALIGNED
     FPrecioL AT ROW 5.76 COL 16 COLON-ALIGNED
     FPrecioM AT ROW 6.95 COL 16 COLON-ALIGNED
     BtnGuardar AT ROW 5.76 COL 74
     BROWSE-20 AT ROW 8.14 COL 17
     BtnSalir AT ROW 23.86 COL 182
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 202.8 BY 27.38.

DEFINE FRAME FRAME-C
     BROWSE-19 AT ROW 1 COL 1
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 18 ROW 4.1
         SIZE 70 BY 9.52.

DEFINE FRAME FRAME-B
     BROWSE-5 AT ROW 1 COL 1
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 18 ROW 2.67
         SIZE 71 BY 10.71.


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
         TITLE              = "<insert window title>"
         HEIGHT             = 27.38
         WIDTH              = 202.8
         MAX-HEIGHT         = 27.38
         MAX-WIDTH          = 202.8
         VIRTUAL-HEIGHT     = 27.38
         VIRTUAL-WIDTH      = 202.8
         CONTROL-BOX        = no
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
ASSIGN FRAME FRAME-B:FRAME = FRAME DEFAULT-FRAME:HANDLE
       FRAME FRAME-C:FRAME = FRAME DEFAULT-FRAME:HANDLE.

/* SETTINGS FOR FRAME DEFAULT-FRAME
   Custom                                                               */

DEFINE VARIABLE XXTABVALXX AS LOGICAL NO-UNDO.

ASSIGN XXTABVALXX = FRAME FRAME-B:MOVE-AFTER-TAB-ITEM (FCategoria:HANDLE IN FRAME DEFAULT-FRAME)
       XXTABVALXX = FRAME FRAME-B:MOVE-BEFORE-TAB-ITEM (FNombre:HANDLE IN FRAME DEFAULT-FRAME)
       XXTABVALXX = FRAME FRAME-C:MOVE-AFTER-TAB-ITEM (FNombre:HANDLE IN FRAME DEFAULT-FRAME)
       XXTABVALXX = FRAME FRAME-C:MOVE-BEFORE-TAB-ITEM (Fvariedad:HANDLE IN FRAME DEFAULT-FRAME)
/* END-ASSIGN-TABS */.

/* BROWSE-TAB BROWSE-20 BtnGuardar DEFAULT-FRAME */
/* SETTINGS FOR FRAME FRAME-B
                                                                        */
/* BROWSE-TAB BROWSE-5 1 FRAME-B */
/* SETTINGS FOR FRAME FRAME-C
                                                                        */
/* BROWSE-TAB BROWSE-19 1 FRAME-C */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-19
/* Query rebuild information for BROWSE BROWSE-19
     _TblList          = "base.Articulo"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "Articulo.CodBar = """""
     _FldNameList[1]   > base.Articulo.Nombre
"Articulo.Nombre" ? ? "character" ? ? ? ? ? ? no ? no no "65.2" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-19 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-20
/* Query rebuild information for BROWSE BROWSE-20
     _TblList          = "base.Articulo,base.Inventario OF base.Articulo,base.Categoria OF base.Articulo"
     _Options          = "NO-LOCK"
     _OrdList          = "base.Articulo.Nombre|yes"
     _Where[1]         = "Articulo.CodBar = """""
     _FldNameList[1]   > base.Articulo.Nombre
"Articulo.Nombre" ? ? "character" ? ? ? ? ? ? no ? no no "44.2" yes no no "U" "" ""
     _FldNameList[2]   > base.Categoria.Descripcion
"Categoria.Descripcion" ? ? "character" ? ? ? ? ? ? no ? no no "29.2" yes no no "U" "" ""
     _FldNameList[3]   > base.Inventario.Variedad
"Inventario.Variedad" ? ? "character" ? ? ? ? ? ? no ? no no "35.2" yes no no "U" "" ""
     _FldNameList[4]   > base.Inventario.PrecioLista
"Inventario.PrecioLista" ? ? "decimal" ? ? ? ? ? ? no ? no no "21.2" yes no no "U" "" ""
     _FldNameList[5]   = base.Inventario.PrecioMin
     _Query            is OPENED
*/  /* BROWSE BROWSE-20 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-5
/* Query rebuild information for BROWSE BROWSE-5
     _TblList          = "base.Categoria"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > base.Categoria.Descripcion
"Categoria.Descripcion" ? ? "character" ? ? ? ? ? ? no ? no no "65.2" yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-5 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* <insert window title> */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* <insert window title> */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    DEFINE VARIABLE sigueE AS INTEGER    NO-UNDO.
    MESSAGE "¿Guardar el producto?"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp THEN DO:


        RUN ObtenSiguiente.p (INPUT "Entrada", OUTPUT sigueE).
        CREATE Inventario.
        ASSIGN Inventario.IdLote = sigueE + 1
            Inventario.IdArticulo = iArticu
            Inventario.PrecioLista = DECIMAL(FPrecioL:SCREEN-VALUE)
            Inventario.PrecioMin = DECIMAL(FPrecioM:SCREEN-VALUE)
            Inventario.Variedad = Fvariedad:SCREEN-VALUE
            Inventario.Stat = 1.
        RUN IncrementaSiguiente.p (INPUT "Entrada").


        DISPLAY "" @ Fvariedad
            0 @ FPrecioL 
            0 @ FPrecioM WITH FRAME {&FRAME-NAME}.
        {&OPEN-QUERY-BROWSE-20}
        APPLY "ENTRY" TO Fvariedad IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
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


&Scoped-define SELF-NAME FCategoria
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCategoria C-Win
ON ANY-PRINTABLE OF FCategoria IN FRAME DEFAULT-FRAME /* Categoria */
DO:
    IF SELF:SCREEN-VALUE <> "" THEN DO:
        RUN BsqCate (SELF:SCREEN-VALUE).
    END.
    ELSE
        FRAME FRAME-B:HIDDEN = TRUE.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCategoria C-Win
ON BACKSPACE OF FCategoria IN FRAME DEFAULT-FRAME /* Categoria */
DO:
    IF SELF:SCREEN-VALUE <> "" THEN 
        RUN BsqCate (SELF:SCREEN-VALUE).
    ELSE
        FRAME FRAME-B:HIDDEN = TRUE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCategoria C-Win
ON CURSOR-DOWN OF FCategoria IN FRAME DEFAULT-FRAME /* Categoria */
DO:
    BROWSE-5:SELECT-NEXT-ROW() IN FRAME FRAME-B. 
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCategoria C-Win
ON CURSOR-UP OF FCategoria IN FRAME DEFAULT-FRAME /* Categoria */
DO:
    BROWSE-5:SELECT-NEXT-ROW() IN FRAME FRAME-B. 
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCategoria C-Win
ON RETURN OF FCategoria IN FRAME DEFAULT-FRAME /* Categoria */
DO:
    DEFINE VARIABLE sigu AS INTEGER    NO-UNDO.
    FIND CURRENT Categoria NO-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        iCatego = Categoria.IdCategoria.
        DISPLAY Categoria.Descripcion @ FCategoria WITH FRAME {&FRAME-NAME}.
        FRAME FRAME-B:HIDDEN = TRUE.
    END.
    ELSE DO:
        MESSAGE "¿Crear la categoría?"
            VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE res AS LOG.
        IF res THEN DO:
            RUN ObtenSiguiente.p (INPUT "Categoria", OUTPUT sigu).
            CREATE Categoria.
            ASSIGN Categoria.IdCategoria = sigu + 1
                Categoria.Descripcion = SELF:SCREEN-VALUE.
                Categoria.Stat = 1.

            RUN IncrementaSiguiente.p (INPUT "Categoria").
            iCatego = Categoria.IdCategoria.
        END.
    END.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FNombre
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FNombre C-Win
ON ANY-PRINTABLE OF FNombre IN FRAME DEFAULT-FRAME /* Articulo */
DO:
    IF SELF:SCREEN-VALUE <> "" THEN DO:
        RUN BsqArti (SELF:SCREEN-VALUE).
    END.
    ELSE
        FRAME FRAME-C:HIDDEN = TRUE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FNombre C-Win
ON BACKSPACE OF FNombre IN FRAME DEFAULT-FRAME /* Articulo */
DO:
    IF SELF:SCREEN-VALUE <> "" THEN 
        RUN BsqArti (SELF:SCREEN-VALUE).
    ELSE
        FRAME FRAME-C:HIDDEN = TRUE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FNombre C-Win
ON CURSOR-DOWN OF FNombre IN FRAME DEFAULT-FRAME /* Articulo */
DO:
    BROWSE-19:SELECT-NEXT-ROW() IN FRAME FRAME-C. 
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FNombre C-Win
ON CURSOR-UP OF FNombre IN FRAME DEFAULT-FRAME /* Articulo */
DO:
    BROWSE-19:SELECT-PREV-ROW() IN FRAME FRAME-C. 
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FNombre C-Win
ON RETURN OF FNombre IN FRAME DEFAULT-FRAME /* Articulo */
DO:
    DEFINE VARIABLE sigu AS INTEGER    NO-UNDO.
    FIND CURRENT Articulo NO-LOCK NO-ERROR.
    IF AVAILABLE Articulo THEN DO:
        iArticu = Articulo.IdArticulo.
        DISPLAY Articulo.Nombre @ FNombre WITH FRAME {&FRAME-NAME}.
        FRAME FRAME-C:HIDDEN = TRUE.
    END.
    ELSE DO:
        MESSAGE "¿Crear el artículo?"
            VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE res AS LOG.
        IF res THEN DO:
            RUN ObtenSiguiente.p (INPUT "Articulo", OUTPUT sigu).
        CREATE Articulo.
        ASSIGN Articulo.IdArticulo = sigu + 1
            Articulo.Nombre = SELF:SCREEN-VALUE
            Articulo.IdCategoria = iCatego
            Articulo.Stat = 1.
        RUN IncrementaSiguiente.p (INPUT "Articulo").
            iArticu = Articulo.IdArticulo.
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FPrecioL
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPrecioL C-Win
ON RETURN OF FPrecioL IN FRAME DEFAULT-FRAME /* Precio Lista */
DO:
    APPLY "ENTRY" TO FPrecioM IN FRAME DEFAULT-FRAME.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FPrecioM
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPrecioM C-Win
ON RETURN OF FPrecioM IN FRAME DEFAULT-FRAME /* Precio Min. */
DO:
    APPLY "CHOOSE" TO BtnGuardar IN FRAME DEFAULT-FRAME.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-19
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

  FRAME FRAME-B:HIDDEN = TRUE.
  FRAME FRAME-C:HIDDEN = TRUE.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE BsqArti C-Win 
PROCEDURE BsqArti :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE INPUT  PARAMETER ipBsq AS CHARACTER  NO-UNDO.
  DEFINE VARIABLE cBusca AS CHARACTER  NO-UNDO.
  DEFINE VARIABLE cCodBar AS CHARACTER  NO-UNDO.

  cBusca = "*" + ipBsq + "*".

  HBr2 = QUERY BROWSE-19:HANDLE.
  HBr2:QUERY-PREPARE("FOR EACH Articulo WHERE Articulo.Nombre MATCHES " + QUOTER(cBusca) + " AND Articulo.CodBar = " + quoter(cCodBar) + " NO-LOCK ").
  HBr2:QUERY-OPEN().

  IF HBr2:NUM-RESULTS <> 0 THEN 
      FRAME FRAME-C:HIDDEN = FALSE.
  ELSE
      FRAME FRAME-C:HIDDEN = TRUE.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE BsqCate C-Win 
PROCEDURE BsqCate :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE INPUT  PARAMETER ipBsq AS CHARACTER  NO-UNDO.
  DEFINE VARIABLE cBusca AS CHARACTER  NO-UNDO.

  cBusca = "*" + ipBsq + "*".

  HBr = QUERY BROWSE-5:HANDLE.
  HBr:QUERY-PREPARE("FOR EACH Categoria WHERE base.Categoria.Descripcion MATCHES " + QUOTER(cBusca) + " NO-LOCK").
  HBr:QUERY-OPEN().

  IF HBr:NUM-RESULTS <> 0 THEN 
      FRAME FRAME-B:HIDDEN = FALSE.
  ELSE
      FRAME FRAME-B:HIDDEN = TRUE.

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
  DISPLAY FCategoria FNombre Fvariedad FPrecioL FPrecioM 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE FCategoria FNombre Fvariedad FPrecioL FPrecioM BtnGuardar BROWSE-20 
         BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  ENABLE BROWSE-5 
      WITH FRAME FRAME-B IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-B}
  ENABLE BROWSE-19 
      WITH FRAME FRAME-C IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-C}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

