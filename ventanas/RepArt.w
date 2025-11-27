&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpArt NO-UNDO LIKE Articulo.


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
DEFINE VARIABLE iArt AS INTEGER    NO-UNDO.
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

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS COMBO-BOX-2 FInicial FFinal BtnImprime ~
BtnSalir RECT-1 
&Scoped-Define DISPLAYED-OBJECTS COMBO-BOX-2 FInicial FFinal 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnImprime 
     LABEL "Imprimir" 
     SIZE 15 BY 1.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 15 BY 1.14.

DEFINE VARIABLE COMBO-BOX-2 AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS COMBO-BOX INNER-LINES 5
     DROP-DOWN-LIST
     SIZE 41 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FFinal AS DATE FORMAT "99/99/99":U INITIAL ? 
     VIEW-AS FILL-IN 
     SIZE 23.4 BY 1.19
     FONT 9 NO-UNDO.

DEFINE VARIABLE FInicial AS DATE FORMAT "99/99/99":U INITIAL ? 
     VIEW-AS FILL-IN 
     SIZE 23.4 BY 1.19
     FONT 9 NO-UNDO.

DEFINE RECTANGLE RECT-1
     EDGE-PIXELS 2 GRAPHIC-EDGE  NO-FILL 
     SIZE 74 BY 7.38.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     COMBO-BOX-2 AT ROW 2.91 COL 30.4 COLON-ALIGNED NO-LABEL
     FInicial AT ROW 5.29 COL 48 COLON-ALIGNED NO-LABEL
     FFinal AT ROW 7.19 COL 48 COLON-ALIGNED NO-LABEL
     BtnImprime AT ROW 9.57 COL 12
     BtnSalir AT ROW 9.57 COL 57
     RECT-1 AT ROW 1.71 COL 4
     "Fecha Inicial:" VIEW-AS TEXT
          SIZE 25 BY 1.19 AT ROW 5.29 COL 11.6
          FONT 9
     "Fecha Final:" VIEW-AS TEXT
          SIZE 23 BY 1.19 AT ROW 7.05 COL 11.6
          FONT 9
     "Artículo:" VIEW-AS TEXT
          SIZE 17 BY 1.19 AT ROW 3.05 COL 11.6
          FONT 9
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 80 BY 10.52.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpArt T "?" NO-UNDO base Articulo
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Reporte de Ventas por Artículo"
         HEIGHT             = 10.52
         WIDTH              = 80
         MAX-HEIGHT         = 16
         MAX-WIDTH          = 80
         VIRTUAL-HEIGHT     = 16
         VIRTUAL-WIDTH      = 80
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
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Reporte de Ventas por Artículo */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Reporte de Ventas por Artículo */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnImprime
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImprime C-Win
ON CHOOSE OF BtnImprime IN FRAME DEFAULT-FRAME /* Imprimir */
DO:
    DEFINE VARIABLE CId AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE cFini AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE dFecI AS DATE       NO-UNDO.
    DEFINE VARIABLE cFfin AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE dFecF AS DATE       NO-UNDO.
    
    CId = STRING(iArt).
    dFecI = date(FInicial:SCREEN-VALUE).
    cFini = STRING(MONTH(dFecI)) + "/" + STRING(DAY(dFecI)) + "/" + STRING(YEAR(dFecI)).
    dFecF = DATE(FFinal:SCREEN-VALUE).
    cFfin = STRING(MONTH(dFecF)) + "/" + STRING(DAY(dFecF)) + "/" + STRING(YEAR(dFecF)).

  
  RUN  aderb\_printrb(
    "C:\POS\reportes\Reporte.prl",            /* RB-REPORT-LIBRARY */
    "VenArt",                    /* RB-REPORT-NAME */
    "",                           /* RB-DB-CONNECTION */
    "O",                          /* RB-INCLUDE-RECORDS */
    "DetTicket.IdArticulo = " + CId + " AND Ticket.Fecha >= " + cFini + " AND Ticket.Fecha <=  " + cFfin,    /* RB-FILTER */
    "",                           /* RB-MEMO-FILE */
    "?",                           /* RB-PRINT-DESTINATION */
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


&Scoped-define SELF-NAME COMBO-BOX-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL COMBO-BOX-2 C-Win
ON VALUE-CHANGED OF COMBO-BOX-2 IN FRAME DEFAULT-FRAME /* Combo 4 */
DO:
    FIND FIRST tmpArt WHERE tmpArt.Nombre = COMBO-BOX-2:SCREEN-VALUE NO-LOCK NO-ERROR.
    IF AVAILABLE tmpArt THEN DO:
        iArt = tmpArt.IdArticulo.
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

  RUN CargaCombo.

  DISPLAY TODAY @ FInicial 
      TODAY @ FFinal WITH FRAME {&FRAME-NAME}.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCombo C-Win 
PROCEDURE CargaCombo :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/

EMPTY TEMP-TABLE TmpArt.
FOR EACH Articulo WHERE base.Articulo.Stat > 0 BY Articulo.Nombre:
    CREATE tmpArt.
    ASSIGN tmpArt.Nombre = Articulo.Nombre
         tmpArt.IdArticulo = Articulo.IdArticulo.
END.

FOR EACH tmpArt:
    COMBO-BOX-2:ADD-LAST(tmpArt.Nombre) IN FRAME {&FRAME-NAME}.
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
  DISPLAY COMBO-BOX-2 FInicial FFinal 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE COMBO-BOX-2 FInicial FFinal BtnImprime BtnSalir RECT-1 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

