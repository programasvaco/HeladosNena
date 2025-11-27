&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE LstSurTmp NO-UNDO LIKE LstSurtir.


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
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */
DEFINE VARIABLE iLst AS INTEGER    NO-UNDO.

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
&Scoped-define INTERNAL-TABLES LstSurTmp LstSurtir Articulo

/* Definitions for BROWSE BROWSE-2                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-2 LstSurTmp.IdLstSurtir ~
LstSurTmp.Fecha LstSurTmp.Cantidad 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-2 
&Scoped-define QUERY-STRING-BROWSE-2 FOR EACH LstSurTmp NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-2 OPEN QUERY BROWSE-2 FOR EACH LstSurTmp NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-2 LstSurTmp
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-2 LstSurTmp


/* Definitions for BROWSE BROWSE-4                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-4 ~
Articulo.Nombre +  " "  + Articulo.Variedad LstSurtir.Cantidad 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-4 
&Scoped-define QUERY-STRING-BROWSE-4 FOR EACH LstSurtir ~
      WHERE LstSurtir.IdLstSurtir = iLst NO-LOCK, ~
      EACH Articulo OF LstSurtir NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-4 OPEN QUERY BROWSE-4 FOR EACH LstSurtir ~
      WHERE LstSurtir.IdLstSurtir = iLst NO-LOCK, ~
      EACH Articulo OF LstSurtir NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-4 LstSurtir Articulo
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-4 LstSurtir
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-4 Articulo


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-2}~
    ~{&OPEN-QUERY-BROWSE-4}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BROWSE-2 BROWSE-4 BtnNueva BtnImprimir ~
BtnSalir 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnImprimir 
     LABEL "Imprime" 
     SIZE 12 BY 2.38.

DEFINE BUTTON BtnNueva 
     LABEL "Nueva" 
     SIZE 12 BY 2.38.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 12 BY 2.38.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-2 FOR 
      LstSurTmp SCROLLING.

DEFINE QUERY BROWSE-4 FOR 
      LstSurtir, 
      Articulo SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-2 C-Win _STRUCTURED
  QUERY BROWSE-2 NO-LOCK DISPLAY
      LstSurTmp.IdLstSurtir COLUMN-LABEL "Id" FORMAT "->,>>>,>>9":U
            WIDTH 11.2
      LstSurTmp.Fecha FORMAT "99/99/99":U WIDTH 16.2
      LstSurTmp.Cantidad COLUMN-LABEL "No. artículos" FORMAT "->,>>>>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 65 BY 24.76
         FONT 9 EXPANDABLE.

DEFINE BROWSE BROWSE-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-4 C-Win _STRUCTURED
  QUERY BROWSE-4 NO-LOCK DISPLAY
      Articulo.Nombre +  " "  + Articulo.Variedad COLUMN-LABEL "Artículo" FORMAT "X(25)":U
            WIDTH 44.2
      LstSurtir.Cantidad FORMAT "->,>>>>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 70 BY 24.76
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     BROWSE-2 AT ROW 1.71 COL 5
     BROWSE-4 AT ROW 1.71 COL 72
     BtnNueva AT ROW 1.71 COL 144
     BtnImprimir AT ROW 9.81 COL 144
     BtnSalir AT ROW 24.1 COL 144
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 158.8 BY 26.24.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: LstSurTmp T "?" NO-UNDO base LstSurtir
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Listas de surtido"
         HEIGHT             = 26.24
         WIDTH              = 158.8
         MAX-HEIGHT         = 26.24
         MAX-WIDTH          = 158.8
         VIRTUAL-HEIGHT     = 26.24
         VIRTUAL-WIDTH      = 158.8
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
/* BROWSE-TAB BROWSE-2 1 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-4 BROWSE-2 DEFAULT-FRAME */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-2
/* Query rebuild information for BROWSE BROWSE-2
     _TblList          = "Temp-Tables.LstSurTmp"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > Temp-Tables.LstSurTmp.IdLstSurtir
"LstSurTmp.IdLstSurtir" "Id" ? "integer" ? ? ? ? ? ? no ? no no "11.2" yes no no "U" "" ""
     _FldNameList[2]   > Temp-Tables.LstSurTmp.Fecha
"LstSurTmp.Fecha" ? ? "date" ? ? ? ? ? ? no ? no no "16.2" yes no no "U" "" ""
     _FldNameList[3]   > Temp-Tables.LstSurTmp.Cantidad
"LstSurTmp.Cantidad" "No. artículos" ? "decimal" ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-2 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-4
/* Query rebuild information for BROWSE BROWSE-4
     _TblList          = "base.LstSurtir,base.Articulo OF base.LstSurtir"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "base.LstSurtir.IdLstSurtir = iLst"
     _FldNameList[1]   > "_<CALC>"
"Articulo.Nombre +  "" ""  + Articulo.Variedad" "Artículo" "X(25)" ? ? ? ? ? ? ? no ? no no "44.2" yes no no "U" "" ""
     _FldNameList[2]   = base.LstSurtir.Cantidad
     _Query            is OPENED
*/  /* BROWSE BROWSE-4 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Listas de surtido */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Listas de surtido */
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
ON MOUSE-SELECT-CLICK OF BROWSE-2 IN FRAME DEFAULT-FRAME
DO:
    APPLY "VALUE-CHANGED" TO SELF IN FRAME DEFAULT-FRAME.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-2 C-Win
ON VALUE-CHANGED OF BROWSE-2 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT LstSurTmp NO-LOCK NO-ERROR.
    IF AVAILABLE LstSurTmp THEN DO:
        iLst = LstSurTmp.IdLstSurtir.
        {&OPEN-QUERY-BROWSE-4}
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnImprimir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImprimir C-Win
ON CHOOSE OF BtnImprimir IN FRAME DEFAULT-FRAME /* Imprime */
DO:
    FIND CURRENT LstSurTmp NO-LOCK NO-ERROR. 
    IF AVAILABLE LstSurTmp THEN 
        RUN Imprime (INPUT LstSurTmp.IdLstSurtir).

    APPLY "VALUE-CHANGED" TO BROWSE-2 IN FRAME DEFAULT-FRAME.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNueva
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNueva C-Win
ON CHOOSE OF BtnNueva IN FRAME DEFAULT-FRAME /* Nueva */
DO:
    RUN LstSurtido.w.

    RUN CargaListas.
    APPLY "VALUE-CHANGED" TO BROWSE-2 IN FRAME DEFAULT-FRAME.
    RETURN NO-APPLY.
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

  RUN CargaListas.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaListas C-Win 
PROCEDURE CargaListas :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/

    FOR EACH LstSurtir:
        FIND FIRST LstSurTmp WHERE LstSurTmp.IdLstSurtir = LstSurtir.IdLstSurtir SHARE-LOCK NO-ERROR.
        IF NOT AVAILABLE LstSurTmp THEN DO:
            CREATE LstSurTmp.
            ASSIGN LstSurTmp.IdLstSurtir = LstSurtir.IdLstSurtir 
                LstSurTmp.Fecha = LstSurtir.Fecha
                LstSurTmp.Cantidad = 1.
        END.
        ELSE DO:
            UPDATE LstSurTmp.Cantidad = LstSurTmp.Cantidad + 1.
        END.
    END.

    {&OPEN-QUERY-BROWSE-2}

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
  ENABLE BROWSE-2 BROWSE-4 BtnNueva BtnImprimir BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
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
    DEFINE INPUT  PARAMETER ipNoLst AS INTEGER    NO-UNDO.
    DEFINE VARIABLE cFiltro AS CHARACTER  NO-UNDO.

    cFiltro = "LstSurtir.IdLstSurtir = " + STRING(ipNoLst).

    RUN  aderb\_prntrb2.p(
        "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
        "LstSurtir",                    /* RB-REPORT-NAME */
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

