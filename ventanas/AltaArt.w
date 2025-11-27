&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE BUFFER BufArt FOR Articulo.
DEFINE BUFFER BufInv FOR Inventario.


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
DEFINE VARIABLE lModif AS LOGICAL    NO-UNDO.
DEFINE VARIABLE iArti AS INTEGER    NO-UNDO.
DEFINE VARIABLE iLote AS INTEGER    NO-UNDO.
DEFINE VARIABLE iCampo AS INTEGER    NO-UNDO.
DEFINE VARIABLE cCadena AS CHARACTER  NO-UNDO.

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
&Scoped-define INTERNAL-TABLES BufInv BufArt Articulo Inventario

/* Definitions for BROWSE BROWSE-1                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-1 BufArt.CodBar BufArt.Nombre ~
BufInv.Variedad BufArt.Unidad BufInv.PrecioLista BufInv.PrecioMin 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-1 
&Scoped-define QUERY-STRING-BROWSE-1 FOR EACH BufInv NO-LOCK, ~
      EACH BufArt OF BufInv ~
      WHERE BufArt.CodBar <> "" NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-1 OPEN QUERY BROWSE-1 FOR EACH BufInv NO-LOCK, ~
      EACH BufArt OF BufInv ~
      WHERE BufArt.CodBar <> "" NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-1 BufInv BufArt
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-1 BufInv
&Scoped-define SECOND-TABLE-IN-QUERY-BROWSE-1 BufArt


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME Articulo.CodBar ~
Articulo.Nombre Articulo.Unidad Inventario.Variedad Inventario.PrecioLista ~
Inventario.PrecioMin 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME Articulo.CodBar ~
Articulo.Nombre Articulo.Unidad Inventario.Variedad Inventario.PrecioLista ~
Inventario.PrecioMin 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME Articulo Inventario
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME Articulo
&Scoped-define SECOND-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME Inventario
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-1}
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH Articulo SHARE-LOCK, ~
      EACH Inventario OF Articulo SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH Articulo SHARE-LOCK, ~
      EACH Inventario OF Articulo SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME Articulo Inventario
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME Articulo
&Scoped-define SECOND-TABLE-IN-QUERY-DEFAULT-FRAME Inventario


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS Articulo.CodBar Articulo.Nombre ~
Articulo.Unidad Inventario.Variedad Inventario.PrecioLista ~
Inventario.PrecioMin 
&Scoped-define ENABLED-TABLES Articulo Inventario
&Scoped-define FIRST-ENABLED-TABLE Articulo
&Scoped-define SECOND-ENABLED-TABLE Inventario
&Scoped-Define ENABLED-OBJECTS BtnGuarda BROWSE-1 
&Scoped-Define DISPLAYED-FIELDS Articulo.CodBar Articulo.Nombre ~
Articulo.Unidad Inventario.Variedad Inventario.PrecioLista ~
Inventario.PrecioMin 
&Scoped-define DISPLAYED-TABLES Articulo Inventario
&Scoped-define FIRST-DISPLAYED-TABLE Articulo
&Scoped-define SECOND-DISPLAYED-TABLE Inventario


/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnGuarda 
     LABEL "Guardar" 
     SIZE 17 BY 2.14.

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

DEFINE BUTTON BtnAceptar 
     LABEL "Aceptar" 
     SIZE 15 BY 2.14.

DEFINE BUTTON BtnCancelar 
     LABEL "Cerrar" 
     SIZE 15 BY 2.14.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-1 FOR 
      BufInv, 
      BufArt SCROLLING.

DEFINE QUERY DEFAULT-FRAME FOR 
      Articulo, 
      Inventario SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-1 C-Win _STRUCTURED
  QUERY BROWSE-1 NO-LOCK DISPLAY
      BufArt.CodBar FORMAT "X(20)":U
      BufArt.Nombre FORMAT "X(50)":U WIDTH 58.4
      BufInv.Variedad FORMAT "X(50)":U WIDTH 52.2
      BufArt.Unidad FORMAT "X(8)":U WIDTH 12.2
      BufInv.PrecioLista FORMAT "->,>>>,>>9.99":U WIDTH 17.2
      BufInv.PrecioMin FORMAT "->>,>>9.99":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 192 BY 26.67 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Articulo.CodBar AT ROW 2 COL 10 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 22 BY 1
     Articulo.Nombre AT ROW 1.95 COL 41 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 52 BY 1
     Articulo.Unidad AT ROW 1.95 COL 103 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 13.6 BY 1
     Inventario.Variedad AT ROW 3.14 COL 41 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 52 BY 1
     Inventario.PrecioLista AT ROW 3.14 COL 114 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 20.2 BY 1
     Inventario.PrecioMin AT ROW 3.14 COL 149 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 16 BY 1
     BtnGuarda AT ROW 1.95 COL 176
     BROWSE-1 AT ROW 4.81 COL 3
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 202.2 BY 31.91.

DEFINE FRAME FRAME-D
     Btn-1 AT ROW 1.24 COL 3
     Btn-2 AT ROW 1.24 COL 15
     Btn-3 AT ROW 1.24 COL 27
     Btn-4 AT ROW 1.24 COL 39
     Btn-5 AT ROW 1.24 COL 51
     Btn-6 AT ROW 1.24 COL 63
     Btn-7 AT ROW 1.24 COL 75
     Btn-8 AT ROW 1.24 COL 87
     Btn-9 AT ROW 1.24 COL 99
     Btn-0 AT ROW 1.24 COL 111
     Btn-retro AT ROW 1.24 COL 123
     Btn-Q AT ROW 3.62 COL 6
     Btn-W AT ROW 3.62 COL 18
     Btn-E AT ROW 3.62 COL 30
     Btn-R AT ROW 3.62 COL 42
     Btn-T AT ROW 3.62 COL 54
     Btn-Y AT ROW 3.62 COL 66
     Btn-U AT ROW 3.62 COL 78
     Btn-I AT ROW 3.62 COL 90
     Btn-O AT ROW 3.62 COL 102
     Btn-P AT ROW 3.62 COL 114
     Btn-A AT ROW 6 COL 8
     Btn-S AT ROW 6 COL 20
     Btn-D AT ROW 6 COL 32
     Btn-F AT ROW 6 COL 44
     Btn-G AT ROW 6 COL 56
     Btn-H AT ROW 6 COL 68
     Btn-J AT ROW 6 COL 80
     Btn-K AT ROW 6 COL 92
     Btn-L AT ROW 6 COL 104
     Btn-N2 AT ROW 6 COL 116
     Btn-Z AT ROW 8.38 COL 9
     Btn-X AT ROW 8.38 COL 21
     Btn-C AT ROW 8.38 COL 33
     Btn-V AT ROW 8.38 COL 45
     Btn-B AT ROW 8.38 COL 57
     Btn-N AT ROW 8.38 COL 69
     Btn-M AT ROW 8.38 COL 81
     Btn-coma AT ROW 8.38 COL 93
     Btn-punto AT ROW 8.38 COL 105
     BtnAceptar AT ROW 10.76 COL 12
     Btn-esp AT ROW 10.76 COL 32
     BtnCancelar AT ROW 10.76 COL 94
    WITH 1 DOWN KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 63 ROW 4.33
         SIZE 139 BY 13.33
         TITLE "Frame D".


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: BufArt B "?" ? base Articulo
      TABLE: BufInv B "?" ? base Inventario
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Lista de artículos con código"
         HEIGHT             = 31.91
         WIDTH              = 202.2
         MAX-HEIGHT         = 31.91
         MAX-WIDTH          = 202.2
         VIRTUAL-HEIGHT     = 31.91
         VIRTUAL-WIDTH      = 202.2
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
/* BROWSE-TAB BROWSE-1 BtnGuarda DEFAULT-FRAME */
/* SETTINGS FOR FRAME FRAME-D
                                                                        */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-1
/* Query rebuild information for BROWSE BROWSE-1
     _TblList          = "BufInv,BufArt OF BufInv"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[2]         = "BufArt.CodBar <> """""
     _FldNameList[1]   = Temp-Tables.BufArt.CodBar
     _FldNameList[2]   > Temp-Tables.BufArt.Nombre
"BufArt.Nombre" ? ? "character" ? ? ? ? ? ? no ? no no "58.4" yes no no "U" "" ""
     _FldNameList[3]   > Temp-Tables.BufInv.Variedad
"BufInv.Variedad" ? ? "character" ? ? ? ? ? ? no ? no no "52.2" yes no no "U" "" ""
     _FldNameList[4]   > Temp-Tables.BufArt.Unidad
"BufArt.Unidad" ? ? "character" ? ? ? ? ? ? no ? no no "12.2" yes no no "U" "" ""
     _FldNameList[5]   > Temp-Tables.BufInv.PrecioLista
"BufInv.PrecioLista" ? ? "decimal" ? ? ? ? ? ? no ? no no "17.2" yes no no "U" "" ""
     _FldNameList[6]   = Temp-Tables.BufInv.PrecioMin
     _Query            is OPENED
*/  /* BROWSE BROWSE-1 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.Articulo,base.Inventario OF base.Articulo"
     _Query            is NOT OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Lista de artículos con código */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Lista de artículos con código */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME FRAME-D
&Scoped-define SELF-NAME Btn-0
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-0 C-Win
ON CHOOSE OF Btn-0 IN FRAME FRAME-D /* 0 */
DO:
    RUN Escribe ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-1 C-Win
ON CHOOSE OF Btn-1 IN FRAME FRAME-D /* 1 */
DO:
    RUN Escribe ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-2 C-Win
ON CHOOSE OF Btn-2 IN FRAME FRAME-D /* 2 */
DO:
    RUN Escribe ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-3 C-Win
ON CHOOSE OF Btn-3 IN FRAME FRAME-D /* 3 */
DO:
    RUN Escribe ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-4 C-Win
ON CHOOSE OF Btn-4 IN FRAME FRAME-D /* 4 */
DO:
    RUN Escribe ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-5 C-Win
ON CHOOSE OF Btn-5 IN FRAME FRAME-D /* 5 */
DO:
    RUN Escribe ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-6 C-Win
ON CHOOSE OF Btn-6 IN FRAME FRAME-D /* 6 */
DO:
    RUN Escribe ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-7
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-7 C-Win
ON CHOOSE OF Btn-7 IN FRAME FRAME-D /* 7 */
DO:
    RUN Escribe ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-8
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-8 C-Win
ON CHOOSE OF Btn-8 IN FRAME FRAME-D /* 8 */
DO:
    RUN Escribe ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-9
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-9 C-Win
ON CHOOSE OF Btn-9 IN FRAME FRAME-D /* 9 */
DO:
    RUN Escribe ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-A
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-A C-Win
ON CHOOSE OF Btn-A IN FRAME FRAME-D /* A */
DO:
    RUN Escribe ("A").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-B
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-B C-Win
ON CHOOSE OF Btn-B IN FRAME FRAME-D /* B */
DO:
    RUN Escribe ("B").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-C
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-C C-Win
ON CHOOSE OF Btn-C IN FRAME FRAME-D /* C */
DO:
    RUN Escribe ("C").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-coma
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-coma C-Win
ON CHOOSE OF Btn-coma IN FRAME FRAME-D /* , */
DO:
   RUN Escribe (",").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-D
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-D C-Win
ON CHOOSE OF Btn-D IN FRAME FRAME-D /* D */
DO:
    RUN Escribe ("D").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-E
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-E C-Win
ON CHOOSE OF Btn-E IN FRAME FRAME-D /* E */
DO:
    RUN Escribe ("E").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-esp
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-esp C-Win
ON CHOOSE OF Btn-esp IN FRAME FRAME-D /* ESPACIO */
DO:
    RUN Escribe (" ").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-F
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-F C-Win
ON CHOOSE OF Btn-F IN FRAME FRAME-D /* F */
DO:
    RUN Escribe ("F").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-G
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-G C-Win
ON CHOOSE OF Btn-G IN FRAME FRAME-D /* G */
DO:
    RUN Escribe ("G").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-H
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-H C-Win
ON CHOOSE OF Btn-H IN FRAME FRAME-D /* H */
DO:
    RUN Escribe ("H").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-I
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-I C-Win
ON CHOOSE OF Btn-I IN FRAME FRAME-D /* I */
DO:
    RUN Escribe ("I").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-J
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-J C-Win
ON CHOOSE OF Btn-J IN FRAME FRAME-D /* J */
DO:
    RUN Escribe ("J").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-K
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-K C-Win
ON CHOOSE OF Btn-K IN FRAME FRAME-D /* K */
DO:
    RUN Escribe ("K").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-L
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-L C-Win
ON CHOOSE OF Btn-L IN FRAME FRAME-D /* L */
DO:
    RUN Escribe ("L").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-M
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-M C-Win
ON CHOOSE OF Btn-M IN FRAME FRAME-D /* M */
DO:
    RUN Escribe ("M").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-N
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-N C-Win
ON CHOOSE OF Btn-N IN FRAME FRAME-D /* N */
DO:
    RUN Escribe ("N").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-N2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-N2 C-Win
ON CHOOSE OF Btn-N2 IN FRAME FRAME-D /* Ñ */
DO:
    RUN Escribe ("Ñ").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-O
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-O C-Win
ON CHOOSE OF Btn-O IN FRAME FRAME-D /* O */
DO:
    RUN Escribe ("O").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-P
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-P C-Win
ON CHOOSE OF Btn-P IN FRAME FRAME-D /* P */
DO:
    RUN Escribe ("P").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-punto
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-punto C-Win
ON CHOOSE OF Btn-punto IN FRAME FRAME-D /* . */
DO:
    RUN Escribe (".").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Q
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Q C-Win
ON CHOOSE OF Btn-Q IN FRAME FRAME-D /* Q */
DO:
    RUN Escribe ("Q").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-R
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-R C-Win
ON CHOOSE OF Btn-R IN FRAME FRAME-D /* R */
DO:
    RUN Escribe ("R").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-retro
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-retro C-Win
ON CHOOSE OF Btn-retro IN FRAME FRAME-D /* << */
DO:
    cCadena = SUBSTRING(cCadena, 1 ,LENGTH(cCadena) - 1,"CHARACTER").
    CASE iCampo:
        WHEN 1 THEN
            DISPLAY cCadena @ Articulo.Nombre WITH FRAME DEFAULT-FRAME.
        WHEN 2 THEN
            DISPLAY cCadena @ Articulo.Unidad WITH FRAME DEFAULT-FRAME.
        WHEN 3 THEN
            DISPLAY cCadena @ Inventario.Variedad WITH FRAME DEFAULT-FRAME.
        WHEN 4 THEN
            DISPLAY DECIMAL(cCadena) @ Inventario.PrecioLista WITH FRAME DEFAULT-FRAME.
        WHEN 5 THEN
            DISPLAY DECIMAL(cCadena) @ Inventario.PrecioMin WITH FRAME DEFAULT-FRAME.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-S
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-S C-Win
ON CHOOSE OF Btn-S IN FRAME FRAME-D /* S */
DO:
    RUN Escribe ("S").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-T
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-T C-Win
ON CHOOSE OF Btn-T IN FRAME FRAME-D /* T */
DO:
    RUN Escribe ("T").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-U
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-U C-Win
ON CHOOSE OF Btn-U IN FRAME FRAME-D /* U */
DO:
    RUN Escribe ("U").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-V
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-V C-Win
ON CHOOSE OF Btn-V IN FRAME FRAME-D /* V */
DO:
    RUN Escribe ("V").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-W
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-W C-Win
ON CHOOSE OF Btn-W IN FRAME FRAME-D /* W */
DO:
    RUN Escribe ("W").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-X
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-X C-Win
ON CHOOSE OF Btn-X IN FRAME FRAME-D /* X */
DO:
    RUN Escribe ("X").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Y
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Y C-Win
ON CHOOSE OF Btn-Y IN FRAME FRAME-D /* Y */
DO:
    RUN Escribe ("Y").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Z
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Z C-Win
ON CHOOSE OF Btn-Z IN FRAME FRAME-D /* Z */
DO:
    RUN Escribe ("Z").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnAceptar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAceptar C-Win
ON CHOOSE OF BtnAceptar IN FRAME FRAME-D /* Aceptar */
DO:
    FRAME FRAME-D:HIDDEN = TRUE.
    cCadena = "".
    iCampo = 0.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnCancelar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnCancelar C-Win
ON CHOOSE OF BtnCancelar IN FRAME FRAME-D /* Cerrar */
DO:
    FRAME FRAME-D:HIDDEN = TRUE.
    cCadena = "".
    iCampo = 0.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define FRAME-NAME DEFAULT-FRAME
&Scoped-define SELF-NAME BtnGuarda
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuarda C-Win
ON CHOOSE OF BtnGuarda IN FRAME DEFAULT-FRAME /* Guardar */
DO:
    DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
    DEFINE VARIABLE sigueE AS INTEGER    NO-UNDO.
    DEFINE VARIABLE lUlti AS LOGICAL INITIAL FALSE   NO-UNDO.

    APPLY "CHOOSE" TO BtnAceptar IN FRAME FRAME-D.

    IF Articulo.Nombre:SCREEN-VALUE = "" THEN DO:
        MESSAGE "El articulo no tiene nombre"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        RETURN NO-APPLY.
    END.

    MESSAGE "¿Guardar el artículo?"
        VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp THEN DO:
        IF lModif THEN DO:
            FIND FIRST Articulo WHERE Articulo.IdArticulo = iArti SHARE-LOCK.
            UPDATE Articulo.Nombre = Articulo.Nombre:SCREEN-VALUE 
                Articulo.Unidad = Articulo.Unidad:SCREEN-VALUE.
            FIND FIRST Inventario WHERE Inventario.IdLote = iLote SHARE-LOCK.
            UPDATE Inventario.PrecioLista = DECIMAL(Inventario.PrecioLista:SCREEN-VALUE)
                Inventario.PrecioMin = DECIMAL(Inventario.PrecioMin:SCREEN-VALUE)
                Inventario.Variedad = Inventario.Variedad:SCREEN-VALUE.
        END.
        ELSE DO:
            /* busca el ultimo registro */
            REPEAT WHILE lUlti = FALSE:
                RUN ObtenSiguiente.p (INPUT "Articulo", OUTPUT sigue).
                FIND FIRST Articulo WHERE Articulo.IdArticulo = sigue + 1 NO-LOCK NO-ERROR.
                IF AVAILABLE Articulo THEN DO:
                    RUN IncrementaSiguiente.p (INPUT "Articulo").
                END.
                ELSE DO:
                    lUlti = TRUE.
                END.
            END.
            RELEASE Articulo.

            CREATE Articulo.
            ASSIGN Articulo.IdArticulo = sigue + 1
                Articulo.Nombre = Articulo.Nombre:SCREEN-VALUE
                Articulo.Unidad = base.Articulo.Unidad:SCREEN-VALUE
                Articulo.CodBar = Articulo.CodBar:SCREEN-VALUE
                Articulo.Stat = 1.
            RUN IncrementaSiguiente.p (INPUT "Articulo").

            /* busca el ultimo registro */
            lUlti = FALSE.
            REPEAT WHILE lUlti = FALSE:
                RUN ObtenSiguiente.p (INPUT "Entrada", OUTPUT sigueE).
                FIND FIRST Entrada WHERE Entrada.IdEntrada = sigueE + 1 NO-LOCK NO-ERROR.
                IF AVAILABLE Entrada THEN DO:
                    RUN IncrementaSiguiente.p (INPUT "Entrada").
                END.
                ELSE DO:
                    RELEASE Entrada.
                    lUlti = TRUE.
                END.
            END.
            

            CREATE Inventario.
            ASSIGN Inventario.IdLote = sigueE + 1
                Inventario.IdArticulo = Articulo.IdArticulo
                Inventario.PrecioLista = DECIMAL(base.Inventario.PrecioLista:SCREEN-VALUE)
                Inventario.PrecioMin = DECIMAL(base.Inventario.PrecioMin:SCREEN-VALUE)
                Inventario.Variedad = Inventario.Variedad:SCREEN-VALUE
                Inventario.Stat = 1.
            RUN IncrementaSiguiente.p (INPUT "Entrada").
        END.

        lModif = FALSE.
        CLEAR FRAME DEFAULT-FRAME ALL NO-PAUSE.
        {&OPEN-QUERY-BROWSE-1}
        APPLY "ENTRY" TO base.Articulo.CodBar IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Articulo.CodBar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Articulo.CodBar C-Win
ON RETURN OF Articulo.CodBar IN FRAME DEFAULT-FRAME /* Código */
DO:
    FIND FIRST Articulo WHERE Articulo.CodBar = SELF:SCREEN-VALUE NO-ERROR.
    IF AVAILABLE Articulo THEN DO:
        MESSAGE "El codigo ya se encuentra registrado" SKIP "¿Desea modificarlo?"
            VIEW-AS ALERT-BOX QUESTION BUTTONS YES-NO UPDATE res AS LOG.
        IF res THEN DO:
            FIND FIRST Inventario WHERE Inventario.IdArticulo = Articulo.IdArticulo NO-LOCK NO-ERROR.
            IF AVAILABLE Inventario THEN DO:
                lModif = TRUE.
                iArti = Articulo.IdArticulo.
                iLote = Inventario.IdLote.
                DISPLAY {&DISPLAYED-FIELDS} WITH FRAME {&FRAME-NAME}.
            END.
        END.
    END.
    APPLY "ENTRY" TO base.Articulo.Nombre IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Articulo.Nombre
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Articulo.Nombre C-Win
ON MOUSE-SELECT-CLICK OF Articulo.Nombre IN FRAME DEFAULT-FRAME /* Nombre */
DO:
    FRAME FRAME-D:COLUMN = 28.
    FRAME FRAME-D:ROW = 3.05.
    FRAME FRAME-D:HIDDEN = FALSE.
    cCadena = SELF:SCREEN-VALUE.
    icampo = 1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Articulo.Nombre C-Win
ON RETURN OF Articulo.Nombre IN FRAME DEFAULT-FRAME /* Nombre */
DO:
    APPLY "ENTRY" TO base.Articulo.Unidad IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Inventario.PrecioLista
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Inventario.PrecioLista C-Win
ON MOUSE-SELECT-CLICK OF Inventario.PrecioLista IN FRAME DEFAULT-FRAME /* PrecioLista */
DO:
    FRAME FRAME-D:COLUMN = 55.
    FRAME FRAME-D:ROW = 4.33.
    FRAME FRAME-D:HIDDEN = FALSE.
    cCadena = "".
    icampo = 4.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Inventario.PrecioLista C-Win
ON RETURN OF Inventario.PrecioLista IN FRAME DEFAULT-FRAME /* PrecioLista */
DO:
    APPLY "ENTRY" TO base.Inventario.PrecioMin IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Inventario.PrecioMin
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Inventario.PrecioMin C-Win
ON MOUSE-SELECT-CLICK OF Inventario.PrecioMin IN FRAME DEFAULT-FRAME /* PrecioMin */
DO:
    FRAME FRAME-D:COLUMN = 63.
    FRAME FRAME-D:ROW = 4.33.
    FRAME FRAME-D:HIDDEN = FALSE.
    cCadena = "".
    icampo = 5.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Inventario.PrecioMin C-Win
ON RETURN OF Inventario.PrecioMin IN FRAME DEFAULT-FRAME /* PrecioMin */
DO:
    APPLY "CHOOSE" TO BtnGuarda IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Articulo.Unidad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Articulo.Unidad C-Win
ON MOUSE-SELECT-CLICK OF Articulo.Unidad IN FRAME DEFAULT-FRAME /* Unidad */
DO:
    FRAME FRAME-D:COLUMN = 53.
    FRAME FRAME-D:ROW = 3.05.
    FRAME FRAME-D:HIDDEN = FALSE.
    cCadena = SELF:SCREEN-VALUE.
    icampo = 2.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Inventario.Variedad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Inventario.Variedad C-Win
ON MOUSE-SELECT-CLICK OF Inventario.Variedad IN FRAME DEFAULT-FRAME /* Variedad */
DO:
    FRAME FRAME-D:COLUMN = 26.
    FRAME FRAME-D:ROW = 4.33.
    FRAME FRAME-D:HIDDEN = FALSE.
    cCadena = SELF:SCREEN-VALUE.
    icampo = 3.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Inventario.Variedad C-Win
ON RETURN OF Inventario.Variedad IN FRAME DEFAULT-FRAME /* Variedad */
DO:
    APPLY "ENTRY" TO base.Inventario.PrecioLista IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-1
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

  /*CENTRANDO LA VENTANA*/
   ASSIGN {&WINDOW-NAME}:X = (SESSION:WIDTH-PIXELS - {&WINDOW-NAME}:WIDTH-PIXELS) / 2    
          {&WINDOW-NAME}:Y = ((SESSION:HEIGHT-PIXELS - {&WINDOW-NAME}:HEIGHT-PIXELS) - 50)  / 2. 

  FRAME FRAME-D:HIDDEN = TRUE.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCod C-Win 
PROCEDURE CargaCod :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE INPUT  PARAMETER ipCodi AS CHARACTER  NO-UNDO.

    DISPLAY ipCodi @ base.Articulo.CodBar WITH FRAME DEFAULT-FRAME.

    FRAME FRAME-D:COLUMN = 28.
    FRAME FRAME-D:ROW = 3.05.
    FRAME FRAME-D:HIDDEN = FALSE.
    cCadena = SELF:SCREEN-VALUE.
    icampo = 1.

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
  IF AVAILABLE Articulo THEN 
    DISPLAY Articulo.CodBar Articulo.Nombre Articulo.Unidad 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  IF AVAILABLE Inventario THEN 
    DISPLAY Inventario.Variedad Inventario.PrecioLista Inventario.PrecioMin 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE Articulo.CodBar Articulo.Nombre Articulo.Unidad Inventario.Variedad 
         Inventario.PrecioLista Inventario.PrecioMin BtnGuarda BROWSE-1 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  ENABLE Btn-1 Btn-2 Btn-3 Btn-4 Btn-5 Btn-6 Btn-7 Btn-8 Btn-9 Btn-0 Btn-retro 
         Btn-Q Btn-W Btn-E Btn-R Btn-T Btn-Y Btn-U Btn-I Btn-O Btn-P Btn-A 
         Btn-S Btn-D Btn-F Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 Btn-Z Btn-X 
         Btn-C Btn-V Btn-B Btn-N Btn-M Btn-coma Btn-punto BtnAceptar Btn-esp 
         BtnCancelar 
      WITH FRAME FRAME-D IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-FRAME-D}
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
    
    CASE iCampo:
        WHEN 1 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY cCadena @ Articulo.Nombre WITH FRAME DEFAULT-FRAME.
        END.
        WHEN 2 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY cCadena @ Articulo.Unidad WITH FRAME DEFAULT-FRAME.
        END.
        WHEN 3 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY cCadena @ Inventario.Variedad WITH FRAME DEFAULT-FRAME.
        END.
        WHEN 4 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY DECIMAL(cCadena) @ Inventario.PrecioLista WITH FRAME DEFAULT-FRAME.
        END.
        WHEN 5 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY DECIMAL(cCadena) @ Inventario.PrecioMin WITH FRAME DEFAULT-FRAME.
        END.
    END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

