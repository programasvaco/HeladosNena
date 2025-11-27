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
DEFINE SHARED VARIABLE iUsuario AS INTEGER    NO-UNDO.
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
DEFINE VARIABLE cCadena AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cadena1 AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cadena2 AS CHARACTER  NO-UNDO.
DEFINE VARIABLE pass AS CHARACTER  NO-UNDO.

DEFINE VARIABLE iCampo AS INTEGER    NO-UNDO.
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

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Usuarios

/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME Usuarios.IdUsuario ~
Usuarios.Nombre Usuarios.Passwd 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME Usuarios.IdUsuario ~
Usuarios.Nombre Usuarios.Passwd 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME Usuarios
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME Usuarios
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH Usuarios SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH Usuarios SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME Usuarios
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME Usuarios


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS Usuarios.IdUsuario Usuarios.Nombre ~
Usuarios.Passwd 
&Scoped-define ENABLED-TABLES Usuarios
&Scoped-define FIRST-ENABLED-TABLE Usuarios
&Scoped-Define ENABLED-OBJECTS Btn-1 Btn-2 Btn-3 Btn-4 Btn-5 Btn-6 Btn-7 ~
Btn-8 Btn-9 Btn-0 Btn-retro Btn-Q Btn-W Btn-E Btn-R Btn-T Btn-Y Btn-U Btn-I ~
Btn-O Btn-P Btn-A Btn-S Btn-D Btn-F Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 ~
Btn-Z Btn-X Btn-C Btn-V Btn-B Btn-N Btn-M Btn-coma Btn-punto Btn-esp ~
BtnSalir BtnAceptar 
&Scoped-Define DISPLAYED-FIELDS Usuarios.IdUsuario Usuarios.Nombre ~
Usuarios.Passwd 
&Scoped-define DISPLAYED-TABLES Usuarios
&Scoped-define FIRST-DISPLAYED-TABLE Usuarios


/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */
&Scoped-define List-1 Btn-1 Btn-2 Btn-3 Btn-4 Btn-5 Btn-6 Btn-7 Btn-8 Btn-9 ~
Btn-0 
&Scoped-define List-2 Btn-Q Btn-W Btn-E Btn-R Btn-T Btn-Y Btn-U Btn-I Btn-O ~
Btn-P Btn-A Btn-S Btn-D Btn-F Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 Btn-Z ~
Btn-X Btn-C Btn-V Btn-B Btn-N Btn-M Btn-coma 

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
     LABEL "&Aceptar" 
     SIZE 11 BY 2.14.

DEFINE BUTTON BtnSalir 
     LABEL "&Sallir" 
     SIZE 11 BY 2.14.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY DEFAULT-FRAME FOR 
      Usuarios SCROLLING.
&ANALYZE-RESUME

/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Usuarios.IdUsuario AT ROW 2 COL 17 COLON-ALIGNED
          LABEL "Clave"
          VIEW-AS FILL-IN 
          SIZE 16 BY 1
     Usuarios.Nombre AT ROW 3.38 COL 17 COLON-ALIGNED
          VIEW-AS FILL-IN 
          SIZE 52 BY 1.43
          FONT 9
     Usuarios.Passwd AT ROW 3.38 COL 88 COLON-ALIGNED
          LABEL "Contraseña"
          VIEW-AS FILL-IN 
          SIZE 25 BY 1.19
          FONT 6
     Btn-1 AT ROW 5.29 COL 5
     Btn-2 AT ROW 5.29 COL 17
     Btn-3 AT ROW 5.29 COL 29
     Btn-4 AT ROW 5.29 COL 41
     Btn-5 AT ROW 5.29 COL 53
     Btn-6 AT ROW 5.29 COL 65
     Btn-7 AT ROW 5.29 COL 77
     Btn-8 AT ROW 5.29 COL 89
     Btn-9 AT ROW 5.29 COL 101
     Btn-0 AT ROW 5.29 COL 113
     Btn-retro AT ROW 5.29 COL 125
     Btn-Q AT ROW 7.67 COL 8
     Btn-W AT ROW 7.67 COL 20
     Btn-E AT ROW 7.67 COL 32
     Btn-R AT ROW 7.67 COL 44
     Btn-T AT ROW 7.67 COL 56
     Btn-Y AT ROW 7.67 COL 68
     Btn-U AT ROW 7.67 COL 80
     Btn-I AT ROW 7.67 COL 92
     Btn-O AT ROW 7.67 COL 104
     Btn-P AT ROW 7.67 COL 116
     Btn-A AT ROW 10.05 COL 9
     Btn-S AT ROW 10.05 COL 21
     Btn-D AT ROW 10.05 COL 33
     Btn-F AT ROW 10.05 COL 45
     Btn-G AT ROW 10.05 COL 57
     Btn-H AT ROW 10.05 COL 69
     Btn-J AT ROW 10.05 COL 81
     Btn-K AT ROW 10.05 COL 93
     Btn-L AT ROW 10.05 COL 105
     Btn-N2 AT ROW 10.05 COL 117
     Btn-Z AT ROW 12.43 COL 11
     Btn-X AT ROW 12.43 COL 23
     Btn-C AT ROW 12.43 COL 35
     Btn-V AT ROW 12.43 COL 47
     Btn-B AT ROW 12.43 COL 59
     Btn-N AT ROW 12.43 COL 71
     Btn-M AT ROW 12.43 COL 83
     Btn-coma AT ROW 12.43 COL 95
     Btn-punto AT ROW 12.43 COL 107
     Btn-esp AT ROW 14.81 COL 35
     BtnSalir AT ROW 14.81 COL 98
     BtnAceptar AT ROW 15.05 COL 16
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 144.2 BY 17.52.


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
         TITLE              = "Datos de Usuario"
         HEIGHT             = 17.52
         WIDTH              = 144.2
         MAX-HEIGHT         = 21.57
         MAX-WIDTH          = 180.2
         VIRTUAL-HEIGHT     = 21.57
         VIRTUAL-WIDTH      = 180.2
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
/* SETTINGS FOR BUTTON Btn-0 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-1 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-2 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-3 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-4 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-5 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-6 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-7 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-8 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-9 IN FRAME DEFAULT-FRAME
   1                                                                    */
/* SETTINGS FOR BUTTON Btn-A IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-B IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-C IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-coma IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-D IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-E IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-F IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-G IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-H IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-I IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-J IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-K IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-L IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-M IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-N IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-N2 IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-O IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-P IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-Q IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-R IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-S IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-T IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-U IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-V IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-W IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-X IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-Y IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR BUTTON Btn-Z IN FRAME DEFAULT-FRAME
   2                                                                    */
/* SETTINGS FOR FILL-IN Usuarios.IdUsuario IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
ASSIGN 
       Usuarios.IdUsuario:READ-ONLY IN FRAME DEFAULT-FRAME        = TRUE.

/* SETTINGS FOR FILL-IN Usuarios.Passwd IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.Usuarios"
     _Query            is NOT OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Datos de Usuario */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Datos de Usuario */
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
    RUN Escribe (SELF:LABEL).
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
            DISPLAY cCadena @ Usuarios.Nombre WITH FRAME DEFAULT-FRAME.
        WHEN 2 THEN DO:
            cadena1  = SUBSTRING(cadena1,1,LENGTH(cadena1) - 1).
            cadena2 = SUBSTRING(cadena2,1,LENGTH(cadena2) - 1).
            DISPLAY cadena1 @ Usuarios.Passwd WITH FRAME {&FRAME-NAME}.
        END.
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
ON CHOOSE OF BtnAceptar IN FRAME DEFAULT-FRAME /* Aceptar */
DO:
    IF Usuarios.Nombre:SCREEN-VALUE = "" THEN DO:
        MESSAGE "Escriba un nombre para el usuario"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        RETURN NO-APPLY.
    END.
    IF LENGTH(cadena2) = 0 THEN DO:
        MESSAGE "No se ha escrito una contraseña"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        RETURN NO-APPLY.
    END.
    MESSAGE "¿Guardar Usuario?"
        VIEW-AS ALERT-BOX INFO BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp = YES THEN DO:
        pass = ENCODE(cadena2).
        CREATE Usuarios.
        ASSIGN Usuarios.IdUsuario = (sigue + 1)
            Usuarios.Nombre = Usuarios.Nombre:SCREEN-VALUE
            Usuarios.Passwd = pass
            Usuarios.stat = 1.

        RUN IncrementaSiguiente.p (INPUT "Usuarios").

        APPLY "CLOSE":U TO THIS-PROCEDURE.
    END.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir C-Win
ON CHOOSE OF BtnSalir IN FRAME DEFAULT-FRAME /* Sallir */
DO:
    APPLY "CLOSE":U TO THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Usuarios.Nombre
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Nombre C-Win
ON MOUSE-SELECT-CLICK OF Usuarios.Nombre IN FRAME DEFAULT-FRAME /* Nombre */
DO:
    iCampo = 1.
    ENABLE {&List-2} WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Nombre C-Win
ON RETURN OF Usuarios.Nombre IN FRAME DEFAULT-FRAME /* Nombre */
DO:
    APPLY "ENTRY" TO Usuarios.Passwd IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Usuarios.Passwd
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Passwd C-Win
ON ANY-PRINTABLE OF Usuarios.Passwd IN FRAME DEFAULT-FRAME /* Contraseña */
DO:
    IF LENGTH(cadena1) < 10 THEN
        cadena1 = cadena1 + "*".
    IF LENGTH(cadena2) < 10 THEN
        cadena2 = cadena2 + KEYFUNCTION(LASTKEY).
    DISPLAY cadena1 @ Usuarios.Passwd WITH FRAME {&FRAME-NAME}.
    APPLY "END" TO Usuarios.Passwd.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Passwd C-Win
ON BACKSPACE OF Usuarios.Passwd IN FRAME DEFAULT-FRAME /* Contraseña */
DO:
    cadena1  = SUBSTRING(cadena1,1,LENGTH(cadena1) - 1).
    cadena2 = SUBSTRING(cadena2,1,LENGTH(cadena2) - 1).
    DISPLAY cadena1 @ Usuarios.Passwd WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Passwd C-Win
ON MOUSE-SELECT-CLICK OF Usuarios.Passwd IN FRAME DEFAULT-FRAME /* Contraseña */
DO:
    iCampo = 2.
    cCadena = "".
    DISABLE {&List-2} WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Passwd C-Win
ON RETURN OF Usuarios.Passwd IN FRAME DEFAULT-FRAME /* Contraseña */
DO:
    APPLY "CHOOSE" TO BtnAceptar IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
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

  RUN ObtenSiguiente.p (INPUT "Usuarios", OUTPUT sigue).
  DISPLAY (sigue + 1) @ Usuarios.IdUsuario WITH FRAME {&FRAME-NAME}.
  APPLY "ENTRY" TO Usuarios.Nombre IN FRAME {&FRAME-NAME}.
  iCampo = 1.

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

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
  IF AVAILABLE Usuarios THEN 
    DISPLAY Usuarios.IdUsuario Usuarios.Nombre Usuarios.Passwd 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE Usuarios.IdUsuario Usuarios.Nombre Usuarios.Passwd Btn-1 Btn-2 Btn-3 
         Btn-4 Btn-5 Btn-6 Btn-7 Btn-8 Btn-9 Btn-0 Btn-retro Btn-Q Btn-W Btn-E 
         Btn-R Btn-T Btn-Y Btn-U Btn-I Btn-O Btn-P Btn-A Btn-S Btn-D Btn-F 
         Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 Btn-Z Btn-X Btn-C Btn-V Btn-B 
         Btn-N Btn-M Btn-coma Btn-punto Btn-esp BtnSalir BtnAceptar 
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
            DISPLAY cCadena @ Usuarios.Nombre WITH FRAME DEFAULT-FRAME.
        END.
        WHEN 2 THEN DO:
            IF LENGTH(cadena1) < 10 THEN
                cadena1 = cadena1 + "*".
            IF LENGTH(cadena2) < 10 THEN
                cadena2 = cadena2 + IpLetra.
            DISPLAY cadena1 @ Usuarios.Passwd WITH FRAME {&FRAME-NAME}.
        END.
    END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

