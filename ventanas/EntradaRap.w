&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE tmpArt NO-UNDO LIKE Articulo.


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
DEFINE VARIABLE cCadena AS CHARACTER  NO-UNDO.
DEFINE VARIABLE iCampo AS INTEGER    NO-UNDO.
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
&Scoped-Define ENABLED-OBJECTS COMBO-BOX-2 FVariedad FLista FMin Btn-1 ~
Btn-2 Btn-3 Btn-4 Btn-5 Btn-6 Btn-7 Btn-8 Btn-9 Btn-0 Btn-retro Btn-Q Btn-W ~
Btn-E Btn-R Btn-T Btn-Y Btn-U Btn-I Btn-O Btn-P Btn-A Btn-S Btn-D Btn-F ~
Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 Btn-Z Btn-X Btn-C Btn-V Btn-B Btn-N ~
Btn-M Btn-coma Btn-punto Btn-esp BtnAceptar BtnSalir 
&Scoped-Define DISPLAYED-OBJECTS COMBO-BOX-2 FVariedad FLista FMin 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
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

DEFINE BUTTON Btn-E 
     LABEL "E" 
     SIZE 11 BY 2.14
     FONT 9.

DEFINE BUTTON Btn-esp 
     LABEL "ESPACIO" 
     SIZE 67 BY 2.14.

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

DEFINE VARIABLE COMBO-BOX-2 AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS COMBO-BOX INNER-LINES 10
     DROP-DOWN-LIST
     SIZE 37 BY 1
     FONT 9 NO-UNDO.

DEFINE VARIABLE FLista AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 22 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FMin AS DECIMAL FORMAT "->>,>>9.99":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 22 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FVariedad AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 47 BY 1.43
     FONT 9 NO-UNDO.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     COMBO-BOX-2 AT ROW 2.67 COL 6 COLON-ALIGNED NO-LABEL
     FVariedad AT ROW 2.67 COL 47 COLON-ALIGNED NO-LABEL
     FLista AT ROW 2.67 COL 97 COLON-ALIGNED NO-LABEL
     FMin AT ROW 2.67 COL 121 COLON-ALIGNED NO-LABEL
     Btn-1 AT ROW 5.29 COL 6
     Btn-2 AT ROW 5.29 COL 18
     Btn-3 AT ROW 5.29 COL 30
     Btn-4 AT ROW 5.29 COL 42
     Btn-5 AT ROW 5.29 COL 54
     Btn-6 AT ROW 5.29 COL 66
     Btn-7 AT ROW 5.29 COL 78
     Btn-8 AT ROW 5.29 COL 90
     Btn-9 AT ROW 5.29 COL 102
     Btn-0 AT ROW 5.29 COL 114
     Btn-retro AT ROW 5.29 COL 127
     Btn-Q AT ROW 7.67 COL 9
     Btn-W AT ROW 7.67 COL 21
     Btn-E AT ROW 7.67 COL 33
     Btn-R AT ROW 7.67 COL 45
     Btn-T AT ROW 7.67 COL 57
     Btn-Y AT ROW 7.67 COL 69
     Btn-U AT ROW 7.67 COL 81
     Btn-I AT ROW 7.67 COL 93
     Btn-O AT ROW 7.67 COL 105
     Btn-P AT ROW 7.67 COL 117
     Btn-A AT ROW 10.05 COL 10
     Btn-S AT ROW 10.05 COL 22
     Btn-D AT ROW 10.05 COL 34
     Btn-F AT ROW 10.05 COL 46
     Btn-G AT ROW 10.05 COL 58
     Btn-H AT ROW 10.05 COL 70
     Btn-J AT ROW 10.05 COL 82
     Btn-K AT ROW 10.05 COL 94
     Btn-L AT ROW 10.05 COL 106
     Btn-N2 AT ROW 10.05 COL 118
     Btn-Z AT ROW 12.43 COL 12
     Btn-X AT ROW 12.43 COL 24
     Btn-C AT ROW 12.43 COL 36
     Btn-V AT ROW 12.43 COL 48
     Btn-B AT ROW 12.43 COL 60
     Btn-N AT ROW 12.43 COL 72
     Btn-M AT ROW 12.43 COL 84
     Btn-coma AT ROW 12.43 COL 96
     Btn-punto AT ROW 12.43 COL 108
     Btn-esp AT ROW 14.81 COL 34
     BtnAceptar AT ROW 15.05 COL 8
     BtnSalir AT ROW 15.05 COL 125
     "Variedad:" VIEW-AS TEXT
          SIZE 11 BY .62 AT ROW 1.95 COL 49
          FONT 6
     "Artículo:" VIEW-AS TEXT
          SIZE 10 BY .62 AT ROW 1.95 COL 8
          FONT 6
     "Precio Lista:" VIEW-AS TEXT
          SIZE 16 BY .62 AT ROW 1.95 COL 99
          FONT 6
     "Precio Min:" VIEW-AS TEXT
          SIZE 14 BY .62 AT ROW 1.95 COL 123
          FONT 6
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 146.6 BY 17.57.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: tmpArt T "?" NO-UNDO base Articulo
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Entrada Rapida"
         COLUMN             = 42.4
         ROW                = 10.67
         HEIGHT             = 17.57
         WIDTH              = 146.6
         MAX-HEIGHT         = 23.05
         MAX-WIDTH          = 187
         VIRTUAL-HEIGHT     = 23.05
         VIRTUAL-WIDTH      = 187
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
ON END-ERROR OF C-Win /* Entrada Rapida */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Entrada Rapida */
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
            DISPLAY cCadena @ FVariedad WITH FRAME DEFAULT-FRAME.
        WHEN 2 THEN
            DISPLAY DECIMAL(cCadena) @ FLista WITH FRAME {&FRAME-NAME}.
        WHEN 3 THEN
            DISPLAY DECIMAL(cCadena) @ FMin WITH FRAME {&FRAME-NAME}.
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


&Scoped-define SELF-NAME BtnAceptar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnAceptar C-Win
ON CHOOSE OF BtnAceptar IN FRAME DEFAULT-FRAME /* Listo */
DO:
    DEFINE VARIABLE iEntra AS INTEGER    NO-UNDO.
    FIND LAST Entrada NO-LOCK NO-ERROR.
    IF NOT AVAILABLE Entrada THEN
        iEntra = 1.
    ELSE 
        iEntra = (Entrada.IdEntrada + 1).
    CREATE Entrada.
    ASSIGN Entrada.IdEntrada = iEntra
        Entrada.Fecha = TODAY
        Entrada.IVA = 0
        Entrada.Total = 0
        Entrada.Stat = 1.
    CREATE DetEntrada.
    ASSIGN DetEntrada.IdEntrada = iEntra
        DetEntrada.IdArticulo = iArt
        DetEntrada.Variedad = FVariedad:SCREEN-VALUE
        DetEntrada.Cantidad = 0
        DetEntrada.Costo = 0.

    CREATE Inventario.
    ASSIGN Inventario.IdLote = iEntra
        Inventario.IdArticulo = iArt
        Inventario.Variedad = FVariedad:SCREEN-VALUE
        Inventario.Existencia = 0
        Inventario.PrecioLista = DECIMAL(FLista:SCREEN-VALUE)
        Inventario.PrecioMin = DECIMAL(FMin:SCREEN-VALUE)
        Inventario.Stat = 1
        Inventario.Costo = 0.

    MESSAGE "GUARDADO"
        VIEW-AS ALERT-BOX INFO BUTTONS OK.
    APPLY "CLOSE":U TO THIS-PROCEDURE.  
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
ON VALUE-CHANGED OF COMBO-BOX-2 IN FRAME DEFAULT-FRAME
DO:
    FIND FIRST tmpArt WHERE tmpArt.Nombre = COMBO-BOX-2:SCREEN-VALUE NO-LOCK NO-ERROR.
    IF AVAILABLE tmpArt THEN DO:
        iArt = tmpArt.IdArticulo.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FLista
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FLista C-Win
ON MOUSE-SELECT-CLICK OF FLista IN FRAME DEFAULT-FRAME
DO:
    iCampo = 2.
    cCadena = "".  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FMin
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FMin C-Win
ON MOUSE-SELECT-CLICK OF FMin IN FRAME DEFAULT-FRAME
DO:
    iCampo = 3.
    cCadena = "".
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FVariedad
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FVariedad C-Win
ON MOUSE-SELECT-CLICK OF FVariedad IN FRAME DEFAULT-FRAME
DO:
    iCampo = 1.
    cCadena = FVariedad:SCREEN-VALUE.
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
  DISPLAY COMBO-BOX-2 FVariedad FLista FMin 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE COMBO-BOX-2 FVariedad FLista FMin Btn-1 Btn-2 Btn-3 Btn-4 Btn-5 Btn-6 
         Btn-7 Btn-8 Btn-9 Btn-0 Btn-retro Btn-Q Btn-W Btn-E Btn-R Btn-T Btn-Y 
         Btn-U Btn-I Btn-O Btn-P Btn-A Btn-S Btn-D Btn-F Btn-G Btn-H Btn-J 
         Btn-K Btn-L Btn-N2 Btn-Z Btn-X Btn-C Btn-V Btn-B Btn-N Btn-M Btn-coma 
         Btn-punto Btn-esp BtnAceptar BtnSalir 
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
    
    CASE iCampo:
        WHEN 1 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY cCadena @ FVariedad WITH FRAME DEFAULT-FRAME.
        END.
        WHEN 2 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY DECIMAL(cCadena) @ FLista WITH FRAME {&FRAME-NAME}.
        END.
        WHEN 3 THEN DO:
            cCadena = cCadena + IPLetra.
            DISPLAY DECIMAL(cCadena) @ FMin WITH FRAME {&FRAME-NAME}.
        END.
    END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

