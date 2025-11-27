&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE BUFFER BArt FOR Articulo.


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
DEFINE VARIABLE iCampo AS INTEGER    NO-UNDO.
DEFINE VARIABLE isigOrd AS INTEGER    NO-UNDO.
DEFINE VARIABLE cCadena AS CHARACTER  NO-UNDO.
DEFINE VARIABLE iCatego AS INTEGER    NO-UNDO.
DEFINE VARIABLE lGuardaI AS LOGICAL INITIAL FALSE   NO-UNDO.
DEFINE VARIABLE v_imgFile  AS CHARACTER   NO-UNDO.
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.

DEFINE VARIABLE iOrden AS INTEGER    NO-UNDO.
DEFINE VARIABLE cDest AS CHARACTER  NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Articulo

/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME Articulo.IdArticulo ~
Articulo.Nombre Articulo.Variedad Articulo.CodBar 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME Articulo.Nombre ~
Articulo.Variedad Articulo.CodBar 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME Articulo
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME Articulo
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH Articulo SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH Articulo SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME Articulo
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME Articulo


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS Articulo.Nombre Articulo.Variedad ~
Articulo.CodBar 
&Scoped-define ENABLED-TABLES Articulo
&Scoped-define FIRST-ENABLED-TABLE Articulo
&Scoped-Define ENABLED-OBJECTS COMBO-BOX-1 COMBO-BOX-5 FPrecio FMayoreo ~
BtnImagen BtnImagen-2 BtnGuardar Btn-1 Btn-2 Btn-3 Btn-4 Btn-5 Btn-6 Btn-7 ~
Btn-8 Btn-9 Btn-0 Btn-retro Btn-Q Btn-W Btn-E Btn-R Btn-T Btn-Y Btn-U Btn-I ~
Btn-O Btn-P Btn-A Btn-S Btn-D Btn-F Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 ~
Btn-Z Btn-X Btn-C Btn-V Btn-B Btn-N Btn-M Btn-coma Btn-punto Btn-diag ~
BtnElimina Btn-esp BtnSalir-2 IMAGE-2 
&Scoped-Define DISPLAYED-FIELDS Articulo.IdArticulo Articulo.Nombre ~
Articulo.Variedad Articulo.CodBar 
&Scoped-define DISPLAYED-TABLES Articulo
&Scoped-define FIRST-DISPLAYED-TABLE Articulo
&Scoped-Define DISPLAYED-OBJECTS COMBO-BOX-5 FPrecio FMayoreo 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME


/* ************************  Function Prototypes ********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION-FORWARD BsqExt C-Win 
FUNCTION BsqExt RETURNS CHARACTER
( INPUT pcString AS CHARACTER )  FORWARD.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON Btn-0 
     LABEL "0" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-1 
     LABEL "1" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-2 
     LABEL "2" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-3 
     LABEL "3" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-4 
     LABEL "4" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-5 
     LABEL "5" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-6 
     LABEL "6" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-7 
     LABEL "7" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-8 
     LABEL "8" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-9 
     LABEL "9" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-A 
     LABEL "A" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-B 
     LABEL "B" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-C 
     LABEL "C" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-coma 
     LABEL "," 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-D 
     LABEL "D" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-diag 
     LABEL "/" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-E 
     LABEL "E" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-esp 
     LABEL "ESPACIO" 
     SIZE 58 BY 2.14.

DEFINE BUTTON Btn-F 
     LABEL "F" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-G 
     LABEL "G" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-H 
     LABEL "H" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-I 
     LABEL "I" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-J 
     LABEL "J" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-K 
     LABEL "K" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-L 
     LABEL "L" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-M 
     LABEL "M" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-N 
     LABEL "N" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-N2 
     LABEL "Ñ" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-O 
     LABEL "O" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-P 
     LABEL "P" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-punto 
     LABEL "." 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-Q 
     LABEL "Q" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-R 
     LABEL "R" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-retro 
     LABEL "<<" 
     SIZE 15 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-S 
     LABEL "S" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-T 
     LABEL "T" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-U 
     LABEL "U" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-V 
     LABEL "V" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-W 
     LABEL "W" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-X 
     LABEL "X" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-Y 
     LABEL "Y" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-Z 
     LABEL "Z" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON BtnElimina 
     LABEL "Eliminar" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnGuardar 
     LABEL "Guardar" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnImagen 
     LABEL "Cambiar" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnImagen-2 
     LABEL "Borrar" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnSalir-2 
     LABEL "Salir" 
     SIZE 11 BY 2.14.

DEFINE VARIABLE COMBO-BOX-1 AS CHARACTER FORMAT "X(256)":U 
     LABEL "Unidad" 
     VIEW-AS COMBO-BOX INNER-LINES 5
     LIST-ITEMS "KG","CJ","PZ","PQ","ARP" 
     DROP-DOWN-LIST
     SIZE 16 BY 1
     FONT 9 NO-UNDO.

DEFINE VARIABLE COMBO-BOX-5 AS CHARACTER FORMAT "X(256)":U 
     LABEL "Categoría" 
     VIEW-AS COMBO-BOX INNER-LINES 5
     DROP-DOWN-LIST
     SIZE 46 BY 1
     FONT 9 NO-UNDO.

DEFINE VARIABLE FMayoreo AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     LABEL "Mayoreo" 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FPrecio AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     LABEL "Precio" 
     VIEW-AS FILL-IN 
     SIZE 14 BY 1.43
     FONT 9 NO-UNDO.

DEFINE IMAGE IMAGE-2
     FILENAME "adeicon/blank":U
     STRETCH-TO-FIT
     SIZE 15 BY 2.62.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY DEFAULT-FRAME FOR 
      Articulo SCROLLING.
&ANALYZE-RESUME

/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Articulo.IdArticulo AT ROW 1.95 COL 17 COLON-ALIGNED
          LABEL "No. Articulo"
          VIEW-AS FILL-IN 
          SIZE 20 BY 1
     Articulo.Nombre AT ROW 3.38 COL 17 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 86 BY 1.43
          FONT 9
     COMBO-BOX-1 AT ROW 3.14 COL 114 COLON-ALIGNED
     Articulo.Variedad AT ROW 5.29 COL 17 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 86 BY 1.43
          FONT 9
     COMBO-BOX-5 AT ROW 7.19 COL 17 COLON-ALIGNED
     Articulo.CodBar AT ROW 7.19 COL 75 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 48 BY 1.48
          FONT 9
     FPrecio AT ROW 9.1 COL 17 COLON-ALIGNED
     FMayoreo AT ROW 11.24 COL 17 COLON-ALIGNED
     BtnImagen AT ROW 9.57 COL 101
     BtnImagen-2 AT ROW 9.57 COL 114
     BtnGuardar AT ROW 23.14 COL 6
     Btn-1 AT ROW 13.38 COL 6
     Btn-2 AT ROW 13.38 COL 18
     Btn-3 AT ROW 13.38 COL 30
     Btn-4 AT ROW 13.38 COL 42
     Btn-5 AT ROW 13.38 COL 54
     Btn-6 AT ROW 13.38 COL 66
     Btn-7 AT ROW 13.38 COL 78
     Btn-8 AT ROW 13.38 COL 90
     Btn-9 AT ROW 13.38 COL 102
     Btn-0 AT ROW 13.38 COL 114
     Btn-retro AT ROW 13.38 COL 126
     Btn-Q AT ROW 15.76 COL 9
     Btn-W AT ROW 15.76 COL 21
     Btn-E AT ROW 15.76 COL 33
     Btn-R AT ROW 15.76 COL 45
     Btn-T AT ROW 15.76 COL 57
     Btn-Y AT ROW 15.76 COL 69
     Btn-U AT ROW 15.76 COL 81
     Btn-I AT ROW 15.76 COL 93
     Btn-O AT ROW 15.76 COL 105
     Btn-P AT ROW 15.76 COL 117
     Btn-A AT ROW 18.14 COL 10
     Btn-S AT ROW 18.14 COL 22
     Btn-D AT ROW 18.14 COL 34
     Btn-F AT ROW 18.14 COL 46
     Btn-G AT ROW 18.14 COL 58
     Btn-H AT ROW 18.14 COL 70
     Btn-J AT ROW 18.14 COL 82
     Btn-K AT ROW 18.14 COL 94
     Btn-L AT ROW 18.14 COL 106
     Btn-N2 AT ROW 18.14 COL 118
     Btn-Z AT ROW 20.52 COL 12
     Btn-X AT ROW 20.52 COL 24
     Btn-C AT ROW 20.52 COL 36
     Btn-V AT ROW 20.52 COL 48
     Btn-B AT ROW 20.52 COL 60
     Btn-N AT ROW 20.52 COL 72
     Btn-M AT ROW 20.52 COL 84
     Btn-coma AT ROW 20.52 COL 96
     Btn-punto AT ROW 20.52 COL 108
     Btn-diag AT ROW 20.52 COL 120
     BtnElimina AT ROW 20.52 COL 133
     Btn-esp AT ROW 22.91 COL 36
     BtnSalir-2 AT ROW 23.14 COL 113
     IMAGE-2 AT ROW 9.33 COL 82
     "Imagen:" VIEW-AS TEXT
          SIZE 10 BY .71 AT ROW 10.05 COL 71
          FONT 6
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 144.6 BY 26.52.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: BArt B "?" ? base Articulo
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Inserta Articulo"
         COLUMN             = 16.4
         ROW                = 4.43
         HEIGHT             = 26.52
         WIDTH              = 144.6
         MAX-HEIGHT         = 37.76
         MAX-WIDTH          = 307.2
         VIRTUAL-HEIGHT     = 37.76
         VIRTUAL-WIDTH      = 307.2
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
   Custom                                                               */
/* SETTINGS FOR COMBO-BOX COMBO-BOX-1 IN FRAME DEFAULT-FRAME
   NO-DISPLAY                                                           */
/* SETTINGS FOR FILL-IN Articulo.IdArticulo IN FRAME DEFAULT-FRAME
   NO-ENABLE EXP-LABEL                                                  */
ASSIGN 
       Articulo.IdArticulo:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.Articulo"
     _Query            is NOT OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Inserta Articulo */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Inserta Articulo */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-0
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-0 C-Win
ON CHOOSE OF Btn-0 IN FRAME DEFAULT-FRAME /* 0 */
DO:
    RUN Escribe ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-1 C-Win
ON CHOOSE OF Btn-1 IN FRAME DEFAULT-FRAME /* 1 */
DO:
    RUN Escribe ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-2 C-Win
ON CHOOSE OF Btn-2 IN FRAME DEFAULT-FRAME /* 2 */
DO:
    RUN Escribe ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-3 C-Win
ON CHOOSE OF Btn-3 IN FRAME DEFAULT-FRAME /* 3 */
DO:
    RUN Escribe ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-4 C-Win
ON CHOOSE OF Btn-4 IN FRAME DEFAULT-FRAME /* 4 */
DO:
    RUN Escribe ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-5 C-Win
ON CHOOSE OF Btn-5 IN FRAME DEFAULT-FRAME /* 5 */
DO:
    RUN Escribe ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-6 C-Win
ON CHOOSE OF Btn-6 IN FRAME DEFAULT-FRAME /* 6 */
DO:
    RUN Escribe ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-7
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-7 C-Win
ON CHOOSE OF Btn-7 IN FRAME DEFAULT-FRAME /* 7 */
DO:
    RUN Escribe ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-8
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-8 C-Win
ON CHOOSE OF Btn-8 IN FRAME DEFAULT-FRAME /* 8 */
DO:
    RUN Escribe ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-9
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-9 C-Win
ON CHOOSE OF Btn-9 IN FRAME DEFAULT-FRAME /* 9 */
DO:
    RUN Escribe ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-A
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-A C-Win
ON CHOOSE OF Btn-A IN FRAME DEFAULT-FRAME /* A */
DO:
    RUN Escribe ("A").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-B
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-B C-Win
ON CHOOSE OF Btn-B IN FRAME DEFAULT-FRAME /* B */
DO:
    RUN Escribe ("B").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-C
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-C C-Win
ON CHOOSE OF Btn-C IN FRAME DEFAULT-FRAME /* C */
DO:
    RUN Escribe ("C").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-coma
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-coma C-Win
ON CHOOSE OF Btn-coma IN FRAME DEFAULT-FRAME /* , */
DO:
   RUN Escribe (",").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-D
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-D C-Win
ON CHOOSE OF Btn-D IN FRAME DEFAULT-FRAME /* D */
DO:
    RUN Escribe ("D").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-diag
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-diag C-Win
ON CHOOSE OF Btn-diag IN FRAME DEFAULT-FRAME /* / */
DO:
   RUN Escribe ("/").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-E
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-E C-Win
ON CHOOSE OF Btn-E IN FRAME DEFAULT-FRAME /* E */
DO:
    RUN Escribe ("E").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-esp
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-esp C-Win
ON CHOOSE OF Btn-esp IN FRAME DEFAULT-FRAME /* ESPACIO */
DO:
    RUN Escribe (" ").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-F
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-F C-Win
ON CHOOSE OF Btn-F IN FRAME DEFAULT-FRAME /* F */
DO:
    RUN Escribe ("F").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-G
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-G C-Win
ON CHOOSE OF Btn-G IN FRAME DEFAULT-FRAME /* G */
DO:
    RUN Escribe ("G").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-H
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-H C-Win
ON CHOOSE OF Btn-H IN FRAME DEFAULT-FRAME /* H */
DO:
    RUN Escribe ("H").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-I
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-I C-Win
ON CHOOSE OF Btn-I IN FRAME DEFAULT-FRAME /* I */
DO:
    RUN Escribe ("I").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-J
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-J C-Win
ON CHOOSE OF Btn-J IN FRAME DEFAULT-FRAME /* J */
DO:
    RUN Escribe ("J").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-K
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-K C-Win
ON CHOOSE OF Btn-K IN FRAME DEFAULT-FRAME /* K */
DO:
    RUN Escribe ("K").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-L
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-L C-Win
ON CHOOSE OF Btn-L IN FRAME DEFAULT-FRAME /* L */
DO:
    RUN Escribe ("L").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-M
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-M C-Win
ON CHOOSE OF Btn-M IN FRAME DEFAULT-FRAME /* M */
DO:
    RUN Escribe ("M").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-N
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-N C-Win
ON CHOOSE OF Btn-N IN FRAME DEFAULT-FRAME /* N */
DO:
    RUN Escribe ("N").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-N2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-N2 C-Win
ON CHOOSE OF Btn-N2 IN FRAME DEFAULT-FRAME /* Ñ */
DO:
    RUN Escribe ("Ñ").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-O
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-O C-Win
ON CHOOSE OF Btn-O IN FRAME DEFAULT-FRAME /* O */
DO:
    RUN Escribe ("O").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-P
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-P C-Win
ON CHOOSE OF Btn-P IN FRAME DEFAULT-FRAME /* P */
DO:
    RUN Escribe ("P").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-punto
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-punto C-Win
ON CHOOSE OF Btn-punto IN FRAME DEFAULT-FRAME /* . */
DO:
    RUN Escribe (".").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Q
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Q C-Win
ON CHOOSE OF Btn-Q IN FRAME DEFAULT-FRAME /* Q */
DO:
    RUN Escribe ("Q").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-R
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-R C-Win
ON CHOOSE OF Btn-R IN FRAME DEFAULT-FRAME /* R */
DO:
    RUN Escribe ("R").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-retro
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-retro C-Win
ON CHOOSE OF Btn-retro IN FRAME DEFAULT-FRAME /* << */
DO:
    cCadena = SUBSTRING(cCadena, 1 ,LENGTH(cCadena) - 1,"CHARACTER").
    CASE iCampo:
        WHEN 1 THEN
            DISPLAY cCadena @ Articulo.Nombre WITH FRAME {&FRAME-NAME}.
        WHEN 2 THEN
            DISPLAY cCadena @ Articulo.Variedad WITH FRAME {&FRAME-NAME}.
        WHEN 3 THEN
            DISPLAY cCadena @ Articulo.CodBar WITH FRAME {&FRAME-NAME}.
        WHEN 4 THEN
            DISPLAY DECIMAL(cCadena) @ FPrecio WITH FRAME {&FRAME-NAME}.
        WHEN 5 THEN
            DISPLAY DECIMAL(cCadena) @ FMayoreo WITH FRAME {&FRAME-NAME}.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-S
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-S C-Win
ON CHOOSE OF Btn-S IN FRAME DEFAULT-FRAME /* S */
DO:
    RUN Escribe ("S").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-T
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-T C-Win
ON CHOOSE OF Btn-T IN FRAME DEFAULT-FRAME /* T */
DO:
    RUN Escribe ("T").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-U
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-U C-Win
ON CHOOSE OF Btn-U IN FRAME DEFAULT-FRAME /* U */
DO:
    RUN Escribe ("U").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-V
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-V C-Win
ON CHOOSE OF Btn-V IN FRAME DEFAULT-FRAME /* V */
DO:
    RUN Escribe ("V").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-W
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-W C-Win
ON CHOOSE OF Btn-W IN FRAME DEFAULT-FRAME /* W */
DO:
    RUN Escribe ("W").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-X
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-X C-Win
ON CHOOSE OF Btn-X IN FRAME DEFAULT-FRAME /* X */
DO:
    RUN Escribe ("X").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Y
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Y C-Win
ON CHOOSE OF Btn-Y IN FRAME DEFAULT-FRAME /* Y */
DO:
    RUN Escribe ("Y").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Z
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Z C-Win
ON CHOOSE OF Btn-Z IN FRAME DEFAULT-FRAME /* Z */
DO:
    RUN Escribe ("Z").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnElimina
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnElimina C-Win
ON CHOOSE OF BtnElimina IN FRAME DEFAULT-FRAME /* Eliminar */
DO:
    FIND CURRENT Articulo SHARE-LOCK NO-ERROR.
    IF AVAILABLE Articulo THEN DO:
        UPDATE base.Articulo.Stat = 0.
        APPLY "CLOSE":U TO THIS-PROCEDURE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    DEFINE VARIABLE sigueE AS INTEGER    NO-UNDO.
    IF base.Articulo.Nombre:SCREEN-VALUE = "" THEN DO:
        MESSAGE "Escriba un nombre para el artículo"
            VIEW-AS ALERT-BOX ERROR BUTTONS OK.
        iCampo = 1.
        APPLY "ENTRY" TO Articulo.Nombre IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
    IF iCatego = 0 THEN DO:
        MESSAGE "Seleccione una categoria"
            VIEW-AS ALERT-BOX ERROR BUTTONS OK.
        iCampo = 1.
        APPLY "ENTRY" TO COMBO-BOX-5 IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.

    cDest = "".
    RUN CopiaImg (v_imgFile).

    FIND FIRST Articulo WHERE Articulo.IdArticulo = INTEGER(base.Articulo.IdArticulo:SCREEN-VALUE) SHARE-LOC NO-ERROR.
    IF NOT AVAILABLE Articulo THEN DO:
        CREATE Articulo.
        ASSIGN Articulo.IdArticulo = INTEGER(base.Articulo.IdArticulo:SCREEN-VALUE)
            Articulo.Nombre = base.Articulo.Nombre:SCREEN-VALUE
            Articulo.Unidad = COMBO-BOX-1:SCREEN-VALUE
            Articulo.CodBar = Articulo.CodBar:SCREEN-VALUE
            Articulo.Variedad = Articulo.Variedad:SCREEN-VALUE
            Articulo.IdCategoria = iCatego
            Articulo.orden = iOrden
            Articulo.Precio = DECIMAL(FPrecio:SCREEN-VALUE)
            Articulo.Mayoreo = DECIMAL(FMayoreo:SCREEN-VALUE)
            Articulo.Stat = 1.
        IF v_imgFile <> ""  THEN
            UPDATE Articulo.Imagen = cDest.
        RUN IncrementaSiguiente.p (INPUT "Articulo").
    END.
    ELSE DO:
        UPDATE Articulo.Nombre = base.Articulo.Nombre:SCREEN-VALUE
            Articulo.Unidad = COMBO-BOX-1:SCREEN-VALUE
            Articulo.CodBar = Articulo.CodBar:SCREEN-VALUE
            Articulo.Variedad = Articulo.Variedad:SCREEN-VALUE
            Articulo.IdCategoria = iCatego
            Articulo.Precio = DECIMAL(FPrecio:SCREEN-VALUE)
            Articulo.Mayoreo = DECIMAL(FMayoreo:SCREEN-VALUE)
            Articulo.Stat = 1.
        UPDATE Articulo.Imagen = v_imgFile.
    END.
    
    MESSAGE "GUARDADO"
        VIEW-AS ALERT-BOX INFO BUTTONS OK.
    APPLY "CLOSE":U TO THIS-PROCEDURE.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnImagen
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImagen C-Win
ON CHOOSE OF BtnImagen IN FRAME DEFAULT-FRAME /* Cambiar */
DO:
    

    SYSTEM-DIALOG GET-FILE v_imgFile        
        TITLE      "Seleecione una Imagen para Cargar..."        
        FILTERS    "JPG Files "   "*.JPG",
                   "TIFF Files "   "*.tiff",        
                   "ICON Files "   "*.ico"
        MUST-EXIST        
        USE-FILENAME .
    IF v_imgFile <> "" THEN DO:
        IMAGE-2:LOAD-IMAGE(v_imgFile).
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnImagen-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnImagen-2 C-Win
ON CHOOSE OF BtnImagen-2 IN FRAME DEFAULT-FRAME /* Borrar */
DO:
    IMAGE-2:LOAD-IMAGE("adeicon/blank").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSalir-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir-2 C-Win
ON CHOOSE OF BtnSalir-2 IN FRAME DEFAULT-FRAME /* Salir */
DO:
    APPLY "CLOSE":U TO THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Articulo.CodBar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Articulo.CodBar C-Win
ON MOUSE-SELECT-CLICK OF Articulo.CodBar IN FRAME DEFAULT-FRAME /* Código */
DO:
    cCadena = "".
    iCampo = 3.
    RUN SelCampo.
    IF SELF:SCREEN-VALUE <> "" THEN DO:
        cCadena = SELF:SCREEN-VALUE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME COMBO-BOX-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL COMBO-BOX-5 C-Win
ON VALUE-CHANGED OF COMBO-BOX-5 IN FRAME DEFAULT-FRAME /* Categoría */
DO:
    FIND FIRST Categoria WHERE Categoria.Descripcion = COMBO-BOX-5:SCREEN-VALUE NO-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        iCatego = Categoria.IdCategoria.
    END.

    FIND LAST BArt WHERE Articulo.IdCategoria = iCatego USE-INDEX IdxArtCate NO-ERROR.
    IF AVAILABLE BArt THEN
        iOrden = BArt.orden + 1.
    ELSE
        iOrden = (iCatego * 100) + 1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FMayoreo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FMayoreo C-Win
ON MOUSE-SELECT-CLICK OF FMayoreo IN FRAME DEFAULT-FRAME /* Mayoreo */
DO:
   cCadena = "".
    iCampo = 5.
    RUN SelCampo.
    IF DECIMAL(SELF:SCREEN-VALUE) <> 0 THEN DO:
        cCadena = SELF:SCREEN-VALUE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FPrecio
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPrecio C-Win
ON MOUSE-SELECT-CLICK OF FPrecio IN FRAME DEFAULT-FRAME /* Precio */
DO:
    cCadena = "".
    iCampo = 4.
    RUN SelCampo.
    IF DECIMAL(SELF:SCREEN-VALUE) <> 0 THEN DO:
        cCadena = SELF:SCREEN-VALUE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Articulo.Nombre
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Articulo.Nombre C-Win
ON MOUSE-SELECT-CLICK OF Articulo.Nombre IN FRAME DEFAULT-FRAME /* Nombre */
DO:
    cCadena = "".
    iCampo = 1.
    RUN SelCampo.
    IF SELF:SCREEN-VALUE <> "" THEN DO:
        cCadena = SELF:SCREEN-VALUE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Articulo.Variedad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Articulo.Variedad C-Win
ON MOUSE-SELECT-CLICK OF Articulo.Variedad IN FRAME DEFAULT-FRAME /* Variedad */
DO:
    cCadena = "".
    iCampo = 2.
    RUN SelCampo.
    IF SELF:SCREEN-VALUE <> "" THEN DO:
        cCadena = SELF:SCREEN-VALUE.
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
  
  ASSIGN {&WINDOW-NAME}:X = (SESSION:WIDTH-PIXELS - {&WINDOW-NAME}:WIDTH-PIXELS) / 2    
          {&WINDOW-NAME}:Y = ((SESSION:HEIGHT-PIXELS - {&WINDOW-NAME}:HEIGHT-PIXELS) - 50)  / 2. 
  
  RUN CargaCombo.
  RUN ObtenSiguiente.p (INPUT "Articulo", OUTPUT sigue).
  DISPLAY (sigue + 1) @ base.Articulo.IdArticulo WITH FRAME {&FRAME-NAME}.

  FIND LAST Articulo NO-LOCK NO-ERROR.
  IF NOT AVAILABLE Articulo THEN
      iSigOrd =  1.    
  ELSE
      iSigOrd = Articulo.orden + 1.
  
  iCampo = 1.
  APPLY "ENTRY" TO base.Articulo.Nombre IN FRAME {&FRAME-NAME}.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaArt C-Win 
PROCEDURE CargaArt :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipArt AS INTEGER    NO-UNDO.

FIND FIRST Articulo WHERE Articulo.IdArticulo = ipArt NO-LOCK NO-ERROR.
IF AVAILABLE Articulo THEN DO:
    DISPLAY Articulo.IdArticulo 
        Articulo.CodBar 
        Articulo.Nombre 
        Articulo.Variedad 
        Articulo.Precio @ FPrecio
        Articulo.Mayoreo @ FMayoreo WITH FRAME {&FRAME-NAME}.
    COMBO-BOX-1:SCREEN-VALUE = Articulo.Unidad.
    FIND FIRST Categoria WHERE Categoria.IdCategoria = Articulo.IdCategoria NO-LOCK NO-ERROR.
    IF AVAILABLE categoria THEN DO:
        COMBO-BOX-5:SCREEN-VALUE = Categoria.Descripcion.
    END.
    iCatego = base.Articulo.IdCategoria.
    iOrden = Articulo.orden.
    IF Articulo.Imagen <> "" THEN DO:
        v_imgFile = Articulo.Imagen.
        IMAGE-2:LOAD-IMAGE(v_imgFile).
    END.
    iCampo = 1.
END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCod C-Win 
PROCEDURE CargaCod :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipCodB AS CHARACTER  NO-UNDO.

DISPLAY ipCodB @  base.Articulo.CodBar WITH FRAME {&FRAME-NAME}.
APPLY "ENTRY" TO base.Articulo.Nombre IN FRAME {&FRAME-NAME}.

FPrecio:HIDDEN = FALSE.

lGuardaI = TRUE.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCombo C-Win 
PROCEDURE CargaCombo :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
FOR EACH Categoria NO-LOCK BY Categoria.Orden:
    COMBO-BOX-5:ADD-LAST (Categoria.Descripcion) IN FRAME {&FRAME-NAME}.
END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CopiaImg C-Win 
PROCEDURE CopiaImg :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/

    DEFINE INPUT  PARAMETER ipRuta AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE cArcExt AS CHARACTER  NO-UNDO.

    IF LENGTH(ipRuta) > 1 THEN DO:
        cArcExt = BsqExt(ipRuta).
        cDest = "c:\pos\imagenes\" + (Articulo.Nombre:SCREEN-VALUE IN FRAME DEFAULT-FRAME) + "_" + (Articulo.Variedad:SCREEN-VALUE IN FRAME DEFAULT-FRAME) + cArcExt.
        OS-COPY VALUE(ipRuta) VALUE(cDest). 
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
  DISPLAY COMBO-BOX-5 FPrecio FMayoreo 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  IF AVAILABLE Articulo THEN 
    DISPLAY Articulo.IdArticulo Articulo.Nombre Articulo.Variedad Articulo.CodBar 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE Articulo.Nombre COMBO-BOX-1 Articulo.Variedad COMBO-BOX-5 
         Articulo.CodBar FPrecio FMayoreo BtnImagen BtnImagen-2 BtnGuardar 
         Btn-1 Btn-2 Btn-3 Btn-4 Btn-5 Btn-6 Btn-7 Btn-8 Btn-9 Btn-0 Btn-retro 
         Btn-Q Btn-W Btn-E Btn-R Btn-T Btn-Y Btn-U Btn-I Btn-O Btn-P Btn-A 
         Btn-S Btn-D Btn-F Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 Btn-Z Btn-X 
         Btn-C Btn-V Btn-B Btn-N Btn-M Btn-coma Btn-punto Btn-diag BtnElimina 
         Btn-esp BtnSalir-2 IMAGE-2 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Escribe C-Win 
PROCEDURE Escribe :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER Ipletra AS CHARACTER  NO-UNDO.
    
    cCadena = cCadena + IPLetra.
    CASE iCampo:
        WHEN 1 THEN
            DISPLAY cCadena @ base.Articulo.Nombre WITH FRAME {&FRAME-NAME}.
        WHEN 2 THEN
            DISPLAY cCadena @ Articulo.Variedad WITH FRAME {&FRAME-NAME}.
        WHEN 3 THEN
            DISPLAY cCadena @ Articulo.CodBar WITH FRAME {&FRAME-NAME}.
        WHEN 4 THEN
            DISPLAY DECIMAL(cCadena) @ FPrecio WITH FRAME {&FRAME-NAME}.
        WHEN 5 THEN
            DISPLAY DECIMAL(cCadena) @ FMayoreo WITH FRAME {&FRAME-NAME}.
    END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE SelCampo C-Win 
PROCEDURE SelCampo :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/

    base.Articulo.CodBar:FGCOLOR IN FRAME DEFAULT-FRAME = 0.
    base.Articulo.Nombre:FGCOLOR = 0.
    base.Articulo.Variedad:FGCOLOR = 0. 
    FMayoreo:FGCOLOR = 0.
    FPrecio:FGCOLOR = 0.

    CASE iCampo:
        WHEN 1 THEN
            base.Articulo.Nombre:FGCOLOR = 9.
        WHEN 2 THEN
            base.Articulo.Variedad:FGCOLOR = 9. 
        WHEN 3 THEN
            base.Articulo.CodBar:FGCOLOR  = 9.
        WHEN 4 THEN
            FPrecio:FGCOLOR = 9.
        WHEN 5 THEN
            FMayoreo:FGCOLOR = 9.
    END CASE.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

/* ************************  Function Implementations ***************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION BsqExt C-Win 
FUNCTION BsqExt RETURNS CHARACTER
( INPUT pcString AS CHARACTER ) :
/*------------------------------------------------------------------------------
  Purpose: extraer la extencion del archivo 
    Notes:  
------------------------------------------------------------------------------*/
    DEFINE VARIABLE iChar AS INTEGER    NO-UNDO.
    DEFINE VARIABLE iPos AS INTEGER    NO-UNDO.
    DEFINE VARIABLE cChar AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE lPunto AS LOGICAL INITIAL FALSE    NO-UNDO.
    DEFINE VARIABLE cExte AS CHARACTER INITIAL ""  NO-UNDO.

    /* busca el último punto recorre la cadena desde atras */
    DO iChar = 0 TO LENGTH(pcString):

        IF NOT lPunto THEN DO:
            iPos = LENGTH(pcString) - iChar.
            cChar = SUBSTRING(pcString, iPos, 1). 
            IF ASC(cChar) <> 46 THEN 
                cExte = cChar + cExte.
            ELSE DO:
                cExte = cChar + cExte.
                lPunto = TRUE.
            END.
        END.
    END.

    RETURN cExte.   /* Function return value. */

END FUNCTION.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

