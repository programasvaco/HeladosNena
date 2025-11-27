&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME ioC-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpArt NO-UNDO LIKE Articulo.
DEFINE TEMP-TABLE TmpDetEnt NO-UNDO LIKE DetEntrada
       FIELD NomArt LIKE Articulo.Nombre
       FIELD Impo AS DECIMAL
       FIELD CanAnt AS DECIMAL.


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _DEFINITIONS ioC-Win 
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
DEFINE VARIABLE CtrlF AS COM-HANDLE     NO-UNDO.
DEFINE VARIABLE Calend1 AS COM-HANDLE     NO-UNDO.
/* Local Variable Definitions ---                                       */
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
DEFINE VARIABLE iArt AS INTEGER    NO-UNDO.
DEFINE VARIABLE iCate AS INTEGER    NO-UNDO.
DEFINE VARIABLE iCampo AS INTEGER    NO-UNDO.
DEFINE VARIABLE cCadena AS CHARACTER  NO-UNDO.
DEFINE VARIABLE dCadena AS DECIMAL    NO-UNDO.
DEFINE VARIABLE dTota AS DECIMAL    NO-UNDO.
DEFINE VARIABLE dAntCan AS DECIMAL    NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Entrada

/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME Entrada.Referencia ~
Entrada.IdEntrada Entrada.Proveedor Entrada.Total 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME Entrada.Referencia ~
Entrada.Proveedor Entrada.Total 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME Entrada
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME Entrada
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH Entrada SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH Entrada SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME Entrada
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME Entrada


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS Entrada.Referencia Entrada.Proveedor ~
Entrada.Total 
&Scoped-define ENABLED-TABLES Entrada
&Scoped-define FIRST-ENABLED-TABLE Entrada
&Scoped-Define ENABLED-OBJECTS COMBO-BOX-6 COMBO-BOX-1 BUTTON-40 FVariedad ~
FCant FCost FprecioL FPrecoM Btn-1 Btn-2 Btn-3 Btn-4 Btn-5 Btn-6 Btn-7 ~
Btn-8 Btn-9 Btn-0 Btn-retro Btn-Q Btn-W Btn-E Btn-R Btn-T Btn-Y Btn-U Btn-I ~
Btn-O Btn-P Btn-A Btn-S Btn-D Btn-F Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 ~
Btn-Z Btn-X Btn-C Btn-V Btn-B Btn-N Btn-M Btn-coma Btn-punto Btn-esp ~
BtnAceptar BtnSalir 
&Scoped-Define DISPLAYED-FIELDS Entrada.Referencia Entrada.IdEntrada ~
Entrada.Proveedor Entrada.Total 
&Scoped-define DISPLAYED-TABLES Entrada
&Scoped-define FIRST-DISPLAYED-TABLE Entrada
&Scoped-Define DISPLAYED-OBJECTS COMBO-BOX-6 COMBO-BOX-1 FVariedad FCant ~
FCost FprecioL FPrecoM 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR ioC-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of handles for OCX Containers                            */
DEFINE VARIABLE Dt1 AS WIDGET-HANDLE NO-UNDO.
DEFINE VARIABLE chDt1 AS COMPONENT-HANDLE NO-UNDO.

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
     LABEL "Listo" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BUTTON-40 
     LABEL "Nvo" 
     SIZE 10 BY 1.43 TOOLTIP "Crea Nuevo Articulo"
     FONT 9.

DEFINE VARIABLE COMBO-BOX-1 AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS COMBO-BOX INNER-LINES 5
     DROP-DOWN-LIST
     SIZE 50 BY 1
     FONT 9 NO-UNDO.

DEFINE VARIABLE COMBO-BOX-6 AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS COMBO-BOX INNER-LINES 5
     DROP-DOWN-LIST
     SIZE 50 BY 1
     FONT 9 NO-UNDO.

DEFINE VARIABLE FCant AS DECIMAL FORMAT "->,>>>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 34 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FCost AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 27 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FprecioL AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 34 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FPrecoM AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 34 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FVariedad AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 50 BY 1.43
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY DEFAULT-FRAME FOR 
      Entrada SCROLLING.
&ANALYZE-RESUME

/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Entrada.Referencia AT ROW 1.71 COL 71 COLON-ALIGNED NO-LABEL
          VIEW-AS FILL-IN 
          SIZE 32 BY 1.43
          FONT 9
     Entrada.IdEntrada AT ROW 1.95 COL 22 COLON-ALIGNED NO-LABEL
          VIEW-AS FILL-IN 
          SIZE 16 BY 1
          FONT 6
     Entrada.Proveedor AT ROW 3.62 COL 22 COLON-ALIGNED NO-LABEL
          VIEW-AS FILL-IN 
          SIZE 96 BY 1.43
          FONT 9
     COMBO-BOX-6 AT ROW 5.52 COL 22 COLON-ALIGNED NO-LABEL
     COMBO-BOX-1 AT ROW 7.43 COL 22 COLON-ALIGNED NO-LABEL
     BUTTON-40 AT ROW 7.43 COL 76
     FVariedad AT ROW 7.43 COL 106 COLON-ALIGNED NO-LABEL
     FCant AT ROW 9.1 COL 22 COLON-ALIGNED NO-LABEL
     FCost AT ROW 9.1 COL 81 COLON-ALIGNED NO-LABEL
     Entrada.Total AT ROW 9.1 COL 129 COLON-ALIGNED NO-LABEL
          VIEW-AS FILL-IN 
          SIZE 27 BY 1.43
          FONT 9
     FprecioL AT ROW 11 COL 22 COLON-ALIGNED NO-LABEL
     FPrecoM AT ROW 11 COL 81 COLON-ALIGNED NO-LABEL
     Btn-1 AT ROW 13.14 COL 10
     Btn-2 AT ROW 13.14 COL 22
     Btn-3 AT ROW 13.14 COL 34
     Btn-4 AT ROW 13.14 COL 46
     Btn-5 AT ROW 13.14 COL 58
     Btn-6 AT ROW 13.14 COL 70
     Btn-7 AT ROW 13.14 COL 82
     Btn-8 AT ROW 13.14 COL 94
     Btn-9 AT ROW 13.14 COL 106
     Btn-0 AT ROW 13.14 COL 118
     Btn-retro AT ROW 13.14 COL 130
     Btn-Q AT ROW 15.52 COL 13
     Btn-W AT ROW 15.52 COL 25
     Btn-E AT ROW 15.52 COL 37
     Btn-R AT ROW 15.52 COL 49
     Btn-T AT ROW 15.52 COL 61
     Btn-Y AT ROW 15.52 COL 73
     Btn-U AT ROW 15.52 COL 85
     Btn-I AT ROW 15.52 COL 97
     Btn-O AT ROW 15.52 COL 109
     Btn-P AT ROW 15.52 COL 121
     Btn-A AT ROW 17.91 COL 14
     Btn-S AT ROW 17.91 COL 26
     Btn-D AT ROW 17.91 COL 38
     Btn-F AT ROW 17.91 COL 50
     Btn-G AT ROW 17.91 COL 62
     Btn-H AT ROW 17.91 COL 74
     Btn-J AT ROW 17.91 COL 86
     Btn-K AT ROW 17.91 COL 98
     Btn-L AT ROW 17.91 COL 110
     Btn-N2 AT ROW 17.91 COL 122
     Btn-Z AT ROW 20.29 COL 16
     Btn-X AT ROW 20.29 COL 28
     Btn-C AT ROW 20.29 COL 40
     Btn-V AT ROW 20.29 COL 52
     Btn-B AT ROW 20.29 COL 64
     Btn-N AT ROW 20.29 COL 76
     Btn-M AT ROW 20.29 COL 88
     Btn-coma AT ROW 20.29 COL 100
     Btn-punto AT ROW 20.29 COL 112
     Btn-esp AT ROW 22.67 COL 40
     BtnAceptar AT ROW 23.38 COL 11
     BtnSalir AT ROW 23.38 COL 113
     "Fecha:" VIEW-AS TEXT
          SIZE 13 BY .95 AT ROW 1.95 COL 114
          FONT 9
     "Mayoreo:" VIEW-AS TEXT
          SIZE 18 BY .95 AT ROW 11.24 COL 65
          FONT 9
     "Costo:" VIEW-AS TEXT
          SIZE 13 BY .95 AT ROW 9.33 COL 69
          FONT 9
     "Cantidad:" VIEW-AS TEXT
          SIZE 19 BY .95 AT ROW 9.33 COL 5
          FONT 9
     "Menudeo:" VIEW-AS TEXT
          SIZE 20 BY .95 AT ROW 11.24 COL 3.4
          FONT 9
     "Artículo:" VIEW-AS TEXT
          SIZE 17 BY .95 AT ROW 7.67 COL 6
          FONT 9
     "Proveedor:" VIEW-AS TEXT
          SIZE 22 BY .95 AT ROW 3.86 COL 2
          FONT 9
     "Referencia:" VIEW-AS TEXT
          SIZE 22 BY .95 AT ROW 1.95 COL 48
          FONT 9
     "Entrada:" VIEW-AS TEXT
          SIZE 17 BY .95 AT ROW 1.95 COL 6
          FONT 9
     "Categoría:" VIEW-AS TEXT
          SIZE 20 BY .95 AT ROW 5.76 COL 3
          FONT 9
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 173.2 BY 26.38.

/* DEFINE FRAME statement is approaching 4K Bytes.  Breaking it up   */
DEFINE FRAME DEFAULT-FRAME
     "Variedad:" VIEW-AS TEXT
          SIZE 18 BY .95 AT ROW 7.67 COL 88
          FONT 9
     "Total:" VIEW-AS TEXT
          SIZE 11 BY .95 AT ROW 9.33 COL 118
          FONT 9
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 173.2 BY 26.38.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpArt T "?" NO-UNDO base Articulo
      TABLE: TmpDetEnt T "?" NO-UNDO base DetEntrada
      ADDITIONAL-FIELDS:
          FIELD NomArt LIKE Articulo.Nombre
          FIELD Impo AS DECIMAL
          FIELD CanAnt AS DECIMAL
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW ioC-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Captura Entrada"
         COLUMN             = 31.8
         ROW                = 7.38
         HEIGHT             = 26.38
         WIDTH              = 173.2
         MAX-HEIGHT         = 35.14
         MAX-WIDTH          = 256
         VIRTUAL-HEIGHT     = 35.14
         VIRTUAL-WIDTH      = 256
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
/* SETTINGS FOR WINDOW ioC-Win
  VISIBLE,,RUN-PERSISTENT                                               */
/* SETTINGS FOR FRAME DEFAULT-FRAME
                                                                        */
/* SETTINGS FOR FILL-IN Entrada.IdEntrada IN FRAME DEFAULT-FRAME
   NO-ENABLE EXP-LABEL                                                  */
ASSIGN 
       Entrada.IdEntrada:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

ASSIGN 
       Entrada.Total:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(ioC-Win)
THEN ioC-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.Entrada"
     _Query            is NOT OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 


/* **********************  Create OCX Containers  ********************** */

&ANALYZE-SUSPEND _CREATE-DYNAMIC

&IF "{&OPSYS}" = "WIN32":U AND "{&WINDOW-SYSTEM}" NE "TTY":U &THEN

CREATE CONTROL-FRAME Dt1 ASSIGN
       FRAME           = FRAME DEFAULT-FRAME:HANDLE
       ROW             = 1.71
       COLUMN          = 129
       HEIGHT          = 1.43
       WIDTH           = 27
       HIDDEN          = no
       SENSITIVE       = yes.
      Dt1:NAME = "Dt1":U .
/* Dt1 OCXINFO:CREATE-CONTROL from: {20DD1B9E-87C4-11D1-8BE3-0000F8754DA1} type: DT1 */
      Dt1:MOVE-AFTER(Entrada.Referencia:HANDLE IN FRAME DEFAULT-FRAME).

&ENDIF

&ANALYZE-RESUME /* End of _CREATE-DYNAMIC */


/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME ioC-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL ioC-Win ioC-Win
ON END-ERROR OF ioC-Win /* Captura Entrada */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL ioC-Win ioC-Win
ON WINDOW-CLOSE OF ioC-Win /* Captura Entrada */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-0
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-0 ioC-Win
ON CHOOSE OF Btn-0 IN FRAME DEFAULT-FRAME /* 0 */
DO:
    RUN Escribe ("0").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-1 ioC-Win
ON CHOOSE OF Btn-1 IN FRAME DEFAULT-FRAME /* 1 */
DO:
    RUN Escribe ("1").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-2 ioC-Win
ON CHOOSE OF Btn-2 IN FRAME DEFAULT-FRAME /* 2 */
DO:
    RUN Escribe ("2").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-3 ioC-Win
ON CHOOSE OF Btn-3 IN FRAME DEFAULT-FRAME /* 3 */
DO:
    RUN Escribe ("3").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-4 ioC-Win
ON CHOOSE OF Btn-4 IN FRAME DEFAULT-FRAME /* 4 */
DO:
    RUN Escribe ("4").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-5 ioC-Win
ON CHOOSE OF Btn-5 IN FRAME DEFAULT-FRAME /* 5 */
DO:
    RUN Escribe ("5").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-6 ioC-Win
ON CHOOSE OF Btn-6 IN FRAME DEFAULT-FRAME /* 6 */
DO:
    RUN Escribe ("6").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-7
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-7 ioC-Win
ON CHOOSE OF Btn-7 IN FRAME DEFAULT-FRAME /* 7 */
DO:
    RUN Escribe ("7").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-8
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-8 ioC-Win
ON CHOOSE OF Btn-8 IN FRAME DEFAULT-FRAME /* 8 */
DO:
    RUN Escribe ("8").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-9
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-9 ioC-Win
ON CHOOSE OF Btn-9 IN FRAME DEFAULT-FRAME /* 9 */
DO:
    RUN Escribe ("9").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-A
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-A ioC-Win
ON CHOOSE OF Btn-A IN FRAME DEFAULT-FRAME /* A */
DO:
    RUN Escribe ("A").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-B
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-B ioC-Win
ON CHOOSE OF Btn-B IN FRAME DEFAULT-FRAME /* B */
DO:
    RUN Escribe ("B").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-C
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-C ioC-Win
ON CHOOSE OF Btn-C IN FRAME DEFAULT-FRAME /* C */
DO:
    RUN Escribe ("C").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-coma
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-coma ioC-Win
ON CHOOSE OF Btn-coma IN FRAME DEFAULT-FRAME /* , */
DO:
   RUN Escribe (",").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-D
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-D ioC-Win
ON CHOOSE OF Btn-D IN FRAME DEFAULT-FRAME /* D */
DO:
    RUN Escribe ("D").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-E
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-E ioC-Win
ON CHOOSE OF Btn-E IN FRAME DEFAULT-FRAME /* E */
DO:
    RUN Escribe ("E").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-esp
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-esp ioC-Win
ON CHOOSE OF Btn-esp IN FRAME DEFAULT-FRAME /* ESPACIO */
DO:
    RUN Escribe (" ").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-F
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-F ioC-Win
ON CHOOSE OF Btn-F IN FRAME DEFAULT-FRAME /* F */
DO:
    RUN Escribe ("F").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-G
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-G ioC-Win
ON CHOOSE OF Btn-G IN FRAME DEFAULT-FRAME /* G */
DO:
    RUN Escribe ("G").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-H
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-H ioC-Win
ON CHOOSE OF Btn-H IN FRAME DEFAULT-FRAME /* H */
DO:
    RUN Escribe ("H").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-I
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-I ioC-Win
ON CHOOSE OF Btn-I IN FRAME DEFAULT-FRAME /* I */
DO:
    RUN Escribe ("I").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-J
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-J ioC-Win
ON CHOOSE OF Btn-J IN FRAME DEFAULT-FRAME /* J */
DO:
    RUN Escribe ("J").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-K
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-K ioC-Win
ON CHOOSE OF Btn-K IN FRAME DEFAULT-FRAME /* K */
DO:
    RUN Escribe ("K").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-L
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-L ioC-Win
ON CHOOSE OF Btn-L IN FRAME DEFAULT-FRAME /* L */
DO:
    RUN Escribe ("L").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-M
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-M ioC-Win
ON CHOOSE OF Btn-M IN FRAME DEFAULT-FRAME /* M */
DO:
    RUN Escribe ("M").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-N
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-N ioC-Win
ON CHOOSE OF Btn-N IN FRAME DEFAULT-FRAME /* N */
DO:
    RUN Escribe ("N").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-N2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-N2 ioC-Win
ON CHOOSE OF Btn-N2 IN FRAME DEFAULT-FRAME /* Ñ */
DO:
    RUN Escribe ("Ñ").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-O
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-O ioC-Win
ON CHOOSE OF Btn-O IN FRAME DEFAULT-FRAME /* O */
DO:
    RUN Escribe ("O").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-P
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-P ioC-Win
ON CHOOSE OF Btn-P IN FRAME DEFAULT-FRAME /* P */
DO:
    RUN Escribe ("P").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-punto
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-punto ioC-Win
ON CHOOSE OF Btn-punto IN FRAME DEFAULT-FRAME /* . */
DO:
    RUN Escribe (".").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Q
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Q ioC-Win
ON CHOOSE OF Btn-Q IN FRAME DEFAULT-FRAME /* Q */
DO:
    RUN Escribe ("Q").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-R
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-R ioC-Win
ON CHOOSE OF Btn-R IN FRAME DEFAULT-FRAME /* R */
DO:
    RUN Escribe ("R").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-retro
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-retro ioC-Win
ON CHOOSE OF Btn-retro IN FRAME DEFAULT-FRAME /* << */
DO:
    cCadena = SUBSTRING(cCadena, 1 ,LENGTH(cCadena) - 1,"CHARACTER").
    CASE iCampo:
        WHEN 1 THEN
            DISPLAY cCadena @ Entrada.Proveedor WITH FRAME DEFAULT-FRAME.
        WHEN 2 THEN
            DISPLAY cCadena @ base.Entrada.Referencia WITH FRAME DEFAULT-FRAME.
        WHEN 3 THEN
            DISPLAY cCadena @ FVariedad WITH FRAME {&FRAME-NAME}.
        WHEN 4 THEN
            DISPLAY DECIMAL(cCadena) @ FCant WITH FRAME {&FRAME-NAME}.
        WHEN 6 THEN
            DISPLAY DECIMAL(cCadena) @ FprecioL WITH FRAME {&FRAME-NAME}.
        WHEN 7 THEN
            DISPLAY DECIMAL(cCadena) @ FPrecoM WITH FRAME {&FRAME-NAME}.
    END CASE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-S
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-S ioC-Win
ON CHOOSE OF Btn-S IN FRAME DEFAULT-FRAME /* S */
DO:
    RUN Escribe ("S").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-T
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-T ioC-Win
ON CHOOSE OF Btn-T IN FRAME DEFAULT-FRAME /* T */
DO:
    RUN Escribe ("T").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-U
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-U ioC-Win
ON CHOOSE OF Btn-U IN FRAME DEFAULT-FRAME /* U */
DO:
    RUN Escribe ("U").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-V
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-V ioC-Win
ON CHOOSE OF Btn-V IN FRAME DEFAULT-FRAME /* V */
DO:
    RUN Escribe ("V").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-W
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-W ioC-Win
ON CHOOSE OF Btn-W IN FRAME DEFAULT-FRAME /* W */
DO:
    RUN Escribe ("W").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-X
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-X ioC-Win
ON CHOOSE OF Btn-X IN FRAME DEFAULT-FRAME /* X */
DO:
    RUN Escribe ("X").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Y
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Y ioC-Win
ON CHOOSE OF Btn-Y IN FRAME DEFAULT-FRAME /* Y */
DO:
    RUN Escribe ("Y").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Z
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Z ioC-Win
ON CHOOSE OF Btn-Z IN FRAME DEFAULT-FRAME /* Z */
DO:
    RUN Escribe ("Z").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnAceptar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAceptar ioC-Win
ON CHOOSE OF BtnAceptar IN FRAME DEFAULT-FRAME /* Listo */
DO:
    DEFINE VARIABLE fecha1 AS DATE       NO-UNDO.

    fecha1 = calend1:VALUE.
    FIND FIRST Entrada WHERE Entrada.IdEntrada = INTEGER(base.Entrada.IdEntrada:SCREEN-VALUE) SHARE-LOCK NO-ERROR.
    IF NOT AVAILABLE Entrada THEN DO:
        CREATE Entrada.
        ASSIGN Entrada.IdEntrada = INTEGER(base.Entrada.IdEntrada:SCREEN-VALUE)
            Entrada.Referencia = base.Entrada.Referencia:SCREEN-VALUE
            Entrada.Proveedor = base.Entrada.Proveedor:SCREEN-VALUE
            Entrada.Fecha = fecha1
            Entrada.IVA = 0
            Entrada.Total = DECIMAL(base.Entrada.Total:SCREEN-VALUE)
            Entrada.Stat = 1.
        RUN IncrementaSiguiente.p (INPUT "Entrada").
        CREATE DetEntrada.
        ASSIGN DetEntrada.IdEntrada = INTEGER(base.Entrada.IdEntrada:SCREEN-VALUE)
            DetEntrada.IdArticulo = iArt
            DetEntrada.Variedad = FVariedad:SCREEN-VALUE
            DetEntrada.Cantidad = DECIMAL(FCant:SCREEN-VALUE)
            DetEntrada.Costo = DECIMAL(FCost:SCREEN-VALUE).

        CREATE Inventario.
        ASSIGN Inventario.IdLote = INTEGER(base.Entrada.IdEntrada:SCREEN-VALUE)
            Inventario.IdArticulo = iArt
            Inventario.PrecioLista = DECIMAL(FprecioL:SCREEN-VALUE)
            Inventario.PrecioMin = DECIMAL(FPrecoM:SCREEN-VALUE)
            Inventario.Variedad = FVariedad:SCREEN-VALUE
            Inventario.Stat = 1
            Inventario.Costo = DECIMAL(FCost:SCREEN-VALUE).
        
        /*RUN AfectaKardex.p (lote, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
        RUN AfectaKardex.p (Inventario.IdLote, DECIMAL(FCant:SCREEN-VALUE), fecha1, 1, 0, Entrada.Referencia, 0, Inventario.Costo).

        MESSAGE "GUARDADO"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        APPLY "CLOSE":U TO THIS-PROCEDURE.  
    END.
    ELSE DO:
        UPDATE Entrada.Referencia = Entrada.Referencia:SCREEN-VALUE
            Entrada.Proveedor = Entrada.Proveedor:SCREEN-VALUE
            Entrada.IVA = 0
            Entrada.Total = DECIMAL(Entrada.Total:SCREEN-VALUE)
            Entrada.Stat = 1.
        FIND FIRST DetEntrada WHERE DetEntrada.IdEntrada = Entrada.IdEntrada SHARE-LOCK.
        UPDATE DetEntrada.IdArticulo = iArt
            DetEntrada.Variedad = FVariedad:SCREEN-VALUE
            DetEntrada.Cantidad = DECIMAL(FCant:SCREEN-VALUE)
            DetEntrada.Costo = DECIMAL(FCost:SCREEN-VALUE).

        FIND FIRST Inventario WHERE Inventario.IdLote = Entrada.IdEntrada SHARE-LOCK.
        UPDATE Inventario.IdArticulo = iArt
            Inventario.Variedad = FVariedad:SCREEN-VALUE
            Inventario.PrecioLista = DECIMAL(FprecioL:SCREEN-VALUE)
            Inventario.PrecioMin = DECIMAL(FPrecoM:SCREEN-VALUE)
            Inventario.Costo = DECIMAL(FCost:SCREEN-VALUE).

        
        IF dAntCan <> DetEntrada.Cantidad THEN DO:
            DEFINE VARIABLE dDif AS DECIMAL    NO-UNDO.
            dDif = DetEntrada.Cantidad - dAntCan.
            IF dDif > 0 THEN
                /*RUN AfectaKardex.p (lote, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
                RUN AfectaKardex.p (Inventario.IdLote, dDif, fecha1, 1, 0, Entrada.Referencia, 0, Inventario.Costo).
            IF dDif < 0 THEN
                /*RUN AfectaKardex.p (lote, cantidad, fecha, movimiento, clipro, referencia, precio, costo).*/
                RUN AfectaKardex.p (Inventario.IdLote, -(dDif), fecha1, 51, 0, Entrada.Referencia, 0, Inventario.Costo).
        END.

        MESSAGE "MODIFICADO"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        APPLY "CLOSE":U TO THIS-PROCEDURE.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir ioC-Win
ON CHOOSE OF BtnSalir IN FRAME DEFAULT-FRAME /* Salir */
DO:
    APPLY "CLOSE":U TO THIS-PROCEDURE.  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-40
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-40 ioC-Win
ON CHOOSE OF BUTTON-40 IN FRAME DEFAULT-FRAME /* Nvo */
DO:
    FOR EACH Articulo BY Articulo.Nombre:
        COMBO-BOX-1:DELETE(Articulo.Nombre) IN FRAME {&FRAME-NAME}.
    END.
    RUN CArticulos.w.

     RUN cargacombo (INPUT iCate).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME COMBO-BOX-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL COMBO-BOX-1 ioC-Win
ON VALUE-CHANGED OF COMBO-BOX-1 IN FRAME DEFAULT-FRAME
DO:
    FIND FIRST TmpArt WHERE TmpArt.Nombre = COMBO-BOX-1:SCREEN-VALUE NO-LOCK NO-ERROR.
    IF AVAILABLE TmpArt THEN DO:
        iArt = TmpArt.IdArticulo.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME COMBO-BOX-6
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL COMBO-BOX-6 ioC-Win
ON VALUE-CHANGED OF COMBO-BOX-6 IN FRAME DEFAULT-FRAME
DO: 
    FIND FIRST Categoria WHERE Categoria.Descripcion = COMBO-BOX-6:SCREEN-VALUE NO-LOCK NO-ERROR.
    IF AVAILABLE Categoria THEN DO:
        FOR EACH Articulo BY Articulo.Nombre:
            COMBO-BOX-1:DELETE(Articulo.Nombre) IN FRAME {&FRAME-NAME}.
        END.

        iCate = Categoria.IdCategoria.

        RUN cargacombo (INPUT iCate).
    END.
        

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FCant
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCant ioC-Win
ON MOUSE-SELECT-CLICK OF FCant IN FRAME DEFAULT-FRAME
DO:
    iCampo = 4.
    cCadena = "".
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FCost
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FCost ioC-Win
ON MOUSE-SELECT-CLICK OF FCost IN FRAME DEFAULT-FRAME
DO:
    iCampo = 5.
    cCadena = "".
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FprecioL
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FprecioL ioC-Win
ON MOUSE-SELECT-CLICK OF FprecioL IN FRAME DEFAULT-FRAME
DO:
    iCampo = 6.
    cCadena = "".  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FPrecoM
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FPrecoM ioC-Win
ON MOUSE-SELECT-CLICK OF FPrecoM IN FRAME DEFAULT-FRAME
DO:
    iCampo = 7.
    cCadena = "".
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FVariedad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FVariedad ioC-Win
ON MOUSE-SELECT-CLICK OF FVariedad IN FRAME DEFAULT-FRAME
DO:
  iCampo = 3.
    cCadena = FVariedad:SCREEN-VALUE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Entrada.Proveedor
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Entrada.Proveedor ioC-Win
ON MOUSE-SELECT-CLICK OF Entrada.Proveedor IN FRAME DEFAULT-FRAME /* Proveedor */
DO:
    iCampo = 1.
    cCadena = base.Entrada.Proveedor:SCREEN-VALUE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Entrada.Referencia
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Entrada.Referencia ioC-Win
ON MOUSE-SELECT-CLICK OF Entrada.Referencia IN FRAME DEFAULT-FRAME /* Referencia */
DO:
    iCampo = 2.
    cCadena = base.Entrada.Referencia:SCREEN-VALUE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&UNDEFINE SELF-NAME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _MAIN-BLOCK ioC-Win 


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

  CtrlF = Dt1:COM-HANDLE.
  Calend1 = CtrlF:controls:ITEM(1).
  Calend1:VALUE = TODAY.

  RUN ObtenSiguiente.p (INPUT "Entrada", OUTPUT sigue).
  DISPLAY sigue + 1 @ base.Entrada.IdEntrada WITH FRAME DEFAULT-FRAME.
  
  RUN CargaCate.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCate ioC-Win 
PROCEDURE CargaCate :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE VARIABLE iCuenta AS INTEGER    NO-UNDO.
iCuenta = 0.
FOR EACH Categoria WHERE Categoria.Stat > 0 NO-LOCK BY base.Categoria.Orden:
    COMBO-BOX-6:ADD-LAST(base.Categoria.Descripcion) IN FRAME {&FRAME-NAME}.
    iCuenta = iCuenta + 1.
END.

COMBO-BOX-6:INNER-LINES = iCuenta.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCombo ioC-Win 
PROCEDURE CargaCombo :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipCate AS INTEGER    NO-UNDO.
DEFINE VARIABLE iCuenta AS INTEGER    NO-UNDO.

EMPTY TEMP-TABLE TmpArt.
iCuenta = 0.
FOR EACH Articulo WHERE Articulo.Stat > 0 AND Articulo.CodBar = "" AND Articulo.IdCategoria = ipCate  NO-LOCK BY Articulo.Nombre:
    CREATE TmpArt.
    ASSIGN TmpArt.Nombre = Articulo.Nombre
        TmpArt.IdArticulo = Articulo.IdArticulo.
END.

FOR EACH TmpArt:
    COMBO-BOX-1:ADD-LAST(TmpArt.Nombre) IN FRAME {&FRAME-NAME}.
    iCuenta = iCuenta + 1.
END.

COMBO-BOX-1:INNER-LINES = iCuenta.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaEnt ioC-Win 
PROCEDURE CargaEnt :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipEntra AS INTEGER    NO-UNDO.

FIND FIRST Entrada WHERE Entrada.IdEntrada = ipEntra NO-LOCK NO-ERROR.
IF AVAILABLE Entrada THEN DO:
    DISPLAY Entrada.IdEntrada Entrada.Proveedor 
        Entrada.Referencia Entrada.TOTAL WITH FRAME {&FRAME-NAME}.
    calend1:VALUE = Entrada.Fecha.
    FIND FIRST DetEntrada WHERE DetEntrada.IdEntrada = Entrada.IdEntrada NO-LOCK NO-ERROR.
    IF AVAILABLE DetEntrada THEN DO:
        dAntCan = DetEntrada.Cantidad.
        DISPLAY DetEntrada.Variedad @ FVariedad
            DetEntrada.Cantidad @ FCant
            DetEntrada.Costo @ FCost 
            (DetEntrada.Cantidad * DetEntrada.Costo) @ Entrada.TOTAL WITH FRAME {&FRAME-NAME}.
        FIND FIRST Articulo WHERE Articulo.IdArticulo = DetEntrada.IdArticulo NO-LOCK NO-ERROR.
        IF AVAILABLE Articulo THEN DO:
            iArt = Articulo.IdArticulo.
            FIND FIRST Categoria WHERE Categoria.IdCategoria = Articulo.IdCategoria NO-LOCK NO-ERROR.
            IF AVAILABLE Categoria THEN DO:
                iCate = Categoria.IdCategoria.
                COMBO-BOX-6:SCREEN-VALUE = Categoria.Descripcion.
                RUN CargaCombo (INPUT iCate).
            END.
            FIND FIRST Articulo WHERE Articulo.IdArticulo = iArt NO-LOCK NO-ERROR.
            COMBO-BOX-1:SCREEN-VALUE = Articulo.Nombre.
        END.
    END.
    FIND FIRST Inventario WHERE Inventario.IdLote = Entrada.IdEntrada NO-LOCK NO-ERROR.
    IF AVAILABLE Inventario THEN DO:
        DISPLAY Inventario.PrecioLista @ FprecioL
            Inventario.PrecioMin @ FPrecoM WITH FRAME {&FRAME-NAME}.
    END.
    APPLY "mouse-select-click" TO base.Entrada.Referencia IN FRAME {&FRAME-NAME}.
END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE control_load ioC-Win  _CONTROL-LOAD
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

OCXFile = SEARCH( "Entrada.wrx":U ).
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
ELSE MESSAGE "Entrada.wrx":U SKIP(1)
             "The binary control file could not be found. The controls cannot be loaded."
             VIEW-AS ALERT-BOX TITLE "Controls Not Loaded".

&ENDIF

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE disable_UI ioC-Win  _DEFAULT-DISABLE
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
  IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(ioC-Win)
  THEN DELETE WIDGET ioC-Win.
  IF THIS-PROCEDURE:PERSISTENT THEN DELETE PROCEDURE THIS-PROCEDURE.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE enable_UI ioC-Win  _DEFAULT-ENABLE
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
  DISPLAY COMBO-BOX-6 COMBO-BOX-1 FVariedad FCant FCost FprecioL FPrecoM 
      WITH FRAME DEFAULT-FRAME IN WINDOW ioC-Win.
  IF AVAILABLE Entrada THEN 
    DISPLAY Entrada.Referencia Entrada.IdEntrada Entrada.Proveedor Entrada.Total 
      WITH FRAME DEFAULT-FRAME IN WINDOW ioC-Win.
  ENABLE Entrada.Referencia Entrada.Proveedor COMBO-BOX-6 COMBO-BOX-1 BUTTON-40 
         FVariedad FCant FCost Entrada.Total FprecioL FPrecoM Btn-1 Btn-2 Btn-3 
         Btn-4 Btn-5 Btn-6 Btn-7 Btn-8 Btn-9 Btn-0 Btn-retro Btn-Q Btn-W Btn-E 
         Btn-R Btn-T Btn-Y Btn-U Btn-I Btn-O Btn-P Btn-A Btn-S Btn-D Btn-F 
         Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 Btn-Z Btn-X Btn-C Btn-V Btn-B 
         Btn-N Btn-M Btn-coma Btn-punto Btn-esp BtnAceptar BtnSalir 
      WITH FRAME DEFAULT-FRAME IN WINDOW ioC-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW ioC-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Escribe ioC-Win 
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
            DISPLAY cCadena @ Entrada.Proveedor WITH FRAME DEFAULT-FRAME.
        END.
        WHEN 2 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY cCadena @ base.Entrada.Referencia WITH FRAME DEFAULT-FRAME.
        END.
        WHEN 3 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY cCadena @ FVariedad WITH FRAME {&FRAME-NAME}.
        END.
        WHEN 4 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY DECIMAL(cCadena) @ FCant WITH FRAME {&FRAME-NAME}.
        END.
        WHEN 5 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY DECIMAL(cCadena) @ FCost WITH FRAME {&FRAME-NAME}.
        END.
        WHEN 6 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY DECIMAL(cCadena) @ FprecioL WITH FRAME {&FRAME-NAME}.
        END.
        WHEN 7 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY DECIMAL(cCadena) @ FPrecoM WITH FRAME {&FRAME-NAME}.
        END.
    END.
    IF iCampo = 4 OR iCampo = 5 THEN DO:
        dTota = DECIMAL(FCant:SCREEN-VALUE) * DECIMAL(FCost:SCREEN-VALUE).
        DISPLAY dTota @ base.Entrada.TOTAL WITH FRAME {&FRAME-NAME}.
    END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

