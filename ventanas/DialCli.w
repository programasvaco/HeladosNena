&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME CURRENT-WINDOW
&Scoped-define FRAME-NAME Dialog-Frame

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpCli NO-UNDO LIKE Cliente.


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _DEFINITIONS Dialog-Frame 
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
/*          This .W file was created with the Progress AppBuilder.       */
/*----------------------------------------------------------------------*/

/* ***************************  Definitions  ************************** */
DEFINE SHARED VARIABLE iCli AS INTEGER    NO-UNDO.
DEFINE OUTPUT PARAMETER iResp AS INTEGER    NO-UNDO.
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */

DEFINE VARIABLE cCadena AS CHARACTER  NO-UNDO.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Dialog-Box
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME Dialog-Frame
&Scoped-define BROWSE-NAME BROWSE-5

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES TmpCli

/* Definitions for BROWSE BROWSE-5                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-5 TmpCli.Nombre TmpCli.Apodo 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-5 
&Scoped-define QUERY-STRING-BROWSE-5 FOR EACH TmpCli NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-5 OPEN QUERY BROWSE-5 FOR EACH TmpCli NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-5 TmpCli
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-5 TmpCli


/* Definitions for DIALOG-BOX Dialog-Frame                              */
&Scoped-define OPEN-BROWSERS-IN-QUERY-Dialog-Frame ~
    ~{&OPEN-QUERY-BROWSE-5}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BROWSE-5 BtnNvo Texto Btn-Q Btn-W Btn-E ~
Btn-R Btn-T Btn-Y Btn-U Btn-I Btn-O Btn-P Btn-retro Btn-A Btn-S Btn-D Btn-F ~
Btn-G Btn-H Btn-J Btn-K Btn-L Btn-N2 Btn-Z Btn-X Btn-C Btn-V Btn-B Btn-N ~
Btn-M Btn-coma Btn-punto Btn-esp Btn_OK Btn_Cancel 
&Scoped-Define DISPLAYED-OBJECTS Texto 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define a dialog box                                                  */

/* Definitions of the field level widgets                               */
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
     SIZE 11 BY 2.14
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

DEFINE BUTTON BtnNvo AUTO-GO 
     LABEL "Nuevo Cliente" 
     SIZE 17 BY 2.14
     BGCOLOR 8 .

DEFINE BUTTON Btn_Cancel AUTO-END-KEY 
     LABEL "Salir" 
     SIZE 15 BY 2.14
     BGCOLOR 8 .

DEFINE BUTTON Btn_OK AUTO-GO 
     LABEL "Listo" 
     SIZE 15 BY 2.14
     BGCOLOR 8 .

DEFINE VARIABLE Texto AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 89 BY 1.19
     FONT 9 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-5 FOR 
      TmpCli SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-5 Dialog-Frame _STRUCTURED
  QUERY BROWSE-5 NO-LOCK DISPLAY
      TmpCli.Nombre FORMAT "X(80)":U WIDTH 32.2
      TmpCli.Apodo FORMAT "X(40)":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 64 BY 12.38
         FONT 9 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME Dialog-Frame
     BROWSE-5 AT ROW 1.48 COL 3
     BtnNvo AT ROW 1.71 COL 165
     Texto AT ROW 2.91 COL 69 COLON-ALIGNED NO-LABEL
     Btn-Q AT ROW 4.57 COL 72
     Btn-W AT ROW 4.57 COL 84
     Btn-E AT ROW 4.57 COL 96
     Btn-R AT ROW 4.57 COL 108
     Btn-T AT ROW 4.57 COL 120
     Btn-Y AT ROW 4.57 COL 132
     Btn-U AT ROW 4.57 COL 144
     Btn-I AT ROW 4.57 COL 156
     Btn-O AT ROW 4.57 COL 168
     Btn-P AT ROW 4.57 COL 180
     Btn-retro AT ROW 4.57 COL 192
     Btn-A AT ROW 6.95 COL 73
     Btn-S AT ROW 6.95 COL 85
     Btn-D AT ROW 6.95 COL 97
     Btn-F AT ROW 6.95 COL 109
     Btn-G AT ROW 6.95 COL 121
     Btn-H AT ROW 6.95 COL 133
     Btn-J AT ROW 6.95 COL 145
     Btn-K AT ROW 6.95 COL 157
     Btn-L AT ROW 6.95 COL 169
     Btn-N2 AT ROW 6.95 COL 181
     Btn-Z AT ROW 9.33 COL 75
     Btn-X AT ROW 9.33 COL 87
     Btn-C AT ROW 9.33 COL 99
     Btn-V AT ROW 9.33 COL 111
     Btn-B AT ROW 9.33 COL 123
     Btn-N AT ROW 9.33 COL 135
     Btn-M AT ROW 9.33 COL 147
     Btn-coma AT ROW 9.33 COL 159
     Btn-punto AT ROW 9.33 COL 171
     Btn-esp AT ROW 11.71 COL 99
     Btn_OK AT ROW 11.95 COL 75
     Btn_Cancel AT ROW 11.95 COL 170
     SPACE(20.19) SKIP(1.61)
    WITH VIEW-AS DIALOG-BOX KEEP-TAB-ORDER 
         SIDE-LABELS NO-UNDERLINE THREE-D  SCROLLABLE 
         TITLE "Busca Cliente"
         DEFAULT-BUTTON Btn_OK CANCEL-BUTTON BtnNvo.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Dialog-Box
   Allow: Basic,Browse,DB-Fields,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpCli T "?" NO-UNDO base Cliente
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS



/* ***********  Runtime Attributes and AppBuilder Settings  *********** */

&ANALYZE-SUSPEND _RUN-TIME-ATTRIBUTES
/* SETTINGS FOR DIALOG-BOX Dialog-Frame
                                                                        */
/* BROWSE-TAB BROWSE-5 1 Dialog-Frame */
ASSIGN 
       FRAME Dialog-Frame:SCROLLABLE       = FALSE
       FRAME Dialog-Frame:HIDDEN           = TRUE.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-5
/* Query rebuild information for BROWSE BROWSE-5
     _TblList          = "Temp-Tables.TmpCli"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   > Temp-Tables.TmpCli.Nombre
"TmpCli.Nombre" ? ? "character" ? ? ? ? ? ? no ? no no "32.2" yes no no "U" "" ""
     _FldNameList[2]   = Temp-Tables.TmpCli.Apodo
     _Query            is OPENED
*/  /* BROWSE BROWSE-5 */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME Dialog-Frame
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Dialog-Frame Dialog-Frame
ON WINDOW-CLOSE OF FRAME Dialog-Frame /* Busca Cliente */
DO:
  APPLY "END-ERROR":U TO SELF.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-5
&Scoped-define SELF-NAME BROWSE-5
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-5 Dialog-Frame
ON MOUSE-SELECT-DBLCLICK OF BROWSE-5 IN FRAME Dialog-Frame
DO:
    APPLY "CHOOSE" TO Btn_OK IN FRAME {&FRAME-NAME}.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-A
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-A Dialog-Frame
ON CHOOSE OF Btn-A IN FRAME Dialog-Frame /* A */
DO:
    RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-B
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-B Dialog-Frame
ON CHOOSE OF Btn-B IN FRAME Dialog-Frame /* B */
DO:
   RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-C
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-C Dialog-Frame
ON CHOOSE OF Btn-C IN FRAME Dialog-Frame /* C */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-coma
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-coma Dialog-Frame
ON CHOOSE OF Btn-coma IN FRAME Dialog-Frame /* , */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-D
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-D Dialog-Frame
ON CHOOSE OF Btn-D IN FRAME Dialog-Frame /* D */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-E
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-E Dialog-Frame
ON CHOOSE OF Btn-E IN FRAME Dialog-Frame /* E */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-esp
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-esp Dialog-Frame
ON CHOOSE OF Btn-esp IN FRAME Dialog-Frame /* ESPACIO */
DO:
  RUN Escribe (" ").
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-F
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-F Dialog-Frame
ON CHOOSE OF Btn-F IN FRAME Dialog-Frame /* F */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-G
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-G Dialog-Frame
ON CHOOSE OF Btn-G IN FRAME Dialog-Frame /* G */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-H
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-H Dialog-Frame
ON CHOOSE OF Btn-H IN FRAME Dialog-Frame /* H */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-I
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-I Dialog-Frame
ON CHOOSE OF Btn-I IN FRAME Dialog-Frame /* I */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-J
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-J Dialog-Frame
ON CHOOSE OF Btn-J IN FRAME Dialog-Frame /* J */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-K
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-K Dialog-Frame
ON CHOOSE OF Btn-K IN FRAME Dialog-Frame /* K */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-L
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-L Dialog-Frame
ON CHOOSE OF Btn-L IN FRAME Dialog-Frame /* L */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-M
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-M Dialog-Frame
ON CHOOSE OF Btn-M IN FRAME Dialog-Frame /* M */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-N
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-N Dialog-Frame
ON CHOOSE OF Btn-N IN FRAME Dialog-Frame /* N */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-N2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-N2 Dialog-Frame
ON CHOOSE OF Btn-N2 IN FRAME Dialog-Frame /* Ñ */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-O
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-O Dialog-Frame
ON CHOOSE OF Btn-O IN FRAME Dialog-Frame /* O */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-P
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-P Dialog-Frame
ON CHOOSE OF Btn-P IN FRAME Dialog-Frame /* P */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-punto
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-punto Dialog-Frame
ON CHOOSE OF Btn-punto IN FRAME Dialog-Frame /* . */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Q
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Q Dialog-Frame
ON CHOOSE OF Btn-Q IN FRAME Dialog-Frame /* Q */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-R
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-R Dialog-Frame
ON CHOOSE OF Btn-R IN FRAME Dialog-Frame /* R */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-retro
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-retro Dialog-Frame
ON CHOOSE OF Btn-retro IN FRAME Dialog-Frame /* << */
DO:
    cCadena = SUBSTRING(cCadena, 1 ,LENGTH(cCadena) - 1,"CHARACTER").
    DISPLAY cCadena @ Texto WITH FRAME {&FRAME-NAME}.

    RUN CargaBro.

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-S
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-S Dialog-Frame
ON CHOOSE OF Btn-S IN FRAME Dialog-Frame /* S */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-T
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-T Dialog-Frame
ON CHOOSE OF Btn-T IN FRAME Dialog-Frame /* T */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-U
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-U Dialog-Frame
ON CHOOSE OF Btn-U IN FRAME Dialog-Frame /* U */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-V
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-V Dialog-Frame
ON CHOOSE OF Btn-V IN FRAME Dialog-Frame /* V */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-W
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-W Dialog-Frame
ON CHOOSE OF Btn-W IN FRAME Dialog-Frame /* W */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-X
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-X Dialog-Frame
ON CHOOSE OF Btn-X IN FRAME Dialog-Frame /* X */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Y
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Y Dialog-Frame
ON CHOOSE OF Btn-Y IN FRAME Dialog-Frame /* Y */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn-Z
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn-Z Dialog-Frame
ON CHOOSE OF Btn-Z IN FRAME Dialog-Frame /* Z */
DO:
  RUN Escribe (SELF:LABEL).
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnNvo
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnNvo Dialog-Frame
ON CHOOSE OF BtnNvo IN FRAME Dialog-Frame /* Nuevo Cliente */
DO:
    iCli = ?.
    iResp = ?.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn_Cancel
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn_Cancel Dialog-Frame
ON CHOOSE OF Btn_Cancel IN FRAME Dialog-Frame /* Salir */
DO:
    iCli = ?.
    iResp = 0.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Btn_OK
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Btn_OK Dialog-Frame
ON CHOOSE OF Btn_OK IN FRAME Dialog-Frame /* Listo */
DO:
    FIND CURRENT TmpCli.
    iCli = TmpCli.IdCliente.
    iResp = 1.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&UNDEFINE SELF-NAME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _MAIN-BLOCK Dialog-Frame 


/* ***************************  Main Block  *************************** */

/* Parent the dialog-box to the ACTIVE-WINDOW, if there is no parent.   */
IF VALID-HANDLE(ACTIVE-WINDOW) AND FRAME {&FRAME-NAME}:PARENT eq ?
THEN FRAME {&FRAME-NAME}:PARENT = ACTIVE-WINDOW.


/* Now enable the interface and wait for the exit condition.            */
/* (NOTE: handle ERROR and END-KEY so cleanup code will always fire.    */
MAIN-BLOCK:
DO ON ERROR   UNDO MAIN-BLOCK, LEAVE MAIN-BLOCK
   ON END-KEY UNDO MAIN-BLOCK, LEAVE MAIN-BLOCK:
  RUN enable_UI.

  RUN CargaBro.

  WAIT-FOR GO OF FRAME {&FRAME-NAME}.
END.
RUN disable_UI.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaBro Dialog-Frame 
PROCEDURE CargaBro :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE VARIABLE cuenta AS INTEGER    NO-UNDO.
    IF cCadena = "" THEN DO:
        EMPTY TEMP-TABLE TmpCli.
        FOR EACH Cliente WHERE Cliente.Stat > 0 NO-LOCK:
            FIND FIRST TmpCli WHERE TmpCli.IdCliente = Cliente.IdCliente NO-ERROR.
            IF NOT AVAILABLE Tmpcli THEN DO:
                CREATE TmpCli.
                ASSIGN TmpCli.Apodo = Cliente.Apodo  
                    TmpCli.IdCliente = Cliente.IdCliente
                    TmpCli.Nombre = Cliente.Nombre.
            END.
        END.
        {&OPEN-QUERY-{&BROWSE-NAME}}
    END.
    ELSE DO:
        cuenta = 0.
        EMPTY TEMP-TABLE TmpCli.
        FOR EACH Cliente WHERE Cliente.Nombre BEGINS (cCadena) AND Cliente.Stat > 0 NO-LOCK:
            FIND FIRST TmpCli WHERE TmpCli.IdCliente = Cliente.IdCliente NO-ERROR.
            IF NOT AVAILABLE Tmpcli THEN DO:
                CREATE TmpCli.
                ASSIGN TmpCli.Apodo = Cliente.Apodo  
                    TmpCli.IdCliente = Cliente.IdCliente
                    TmpCli.Nombre = Cliente.Nombre.
                cuenta = cuenta + 1.
            END.
        END. 
        FOR EACH Cliente WHERE Cliente.Apodo BEGINS (cCadena) AND Cliente.Stat > 0 NO-LOCK:
            FIND FIRST TmpCli WHERE TmpCli.IdCliente = Cliente.IdCliente NO-ERROR.
            IF NOT AVAILABLE Tmpcli THEN DO:
                CREATE TmpCli.
                ASSIGN TmpCli.Apodo = Cliente.Apodo  
                    TmpCli.IdCliente = Cliente.IdCliente
                    TmpCli.Nombre = Cliente.Nombre.
                cuenta = cuenta + 1.
            END.
        END.
        IF cuenta <> 0 THEN DO:
            {&OPEN-QUERY-BROWSE-5}
        END.
        ELSE DO:
            EMPTY TEMP-TABLE TmpCli.
            {&OPEN-QUERY-{&BROWSE-NAME}}
        END.
    END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE disable_UI Dialog-Frame  _DEFAULT-DISABLE
PROCEDURE disable_UI :
/*------------------------------------------------------------------------------
  Purpose:     DISABLE the User Interface
  Parameters:  <none>
  Notes:       Here we clean-up the user-interface by deleting
               dynamic widgets we have created and/or hide 
               frames.  This procedure is usually called when
               we are ready to "clean-up" after running.
------------------------------------------------------------------------------*/
  /* Hide all frames. */
  HIDE FRAME Dialog-Frame.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE enable_UI Dialog-Frame  _DEFAULT-ENABLE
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
  DISPLAY Texto 
      WITH FRAME Dialog-Frame.
  ENABLE BROWSE-5 BtnNvo Texto Btn-Q Btn-W Btn-E Btn-R Btn-T Btn-Y Btn-U Btn-I 
         Btn-O Btn-P Btn-retro Btn-A Btn-S Btn-D Btn-F Btn-G Btn-H Btn-J Btn-K 
         Btn-L Btn-N2 Btn-Z Btn-X Btn-C Btn-V Btn-B Btn-N Btn-M Btn-coma 
         Btn-punto Btn-esp Btn_OK Btn_Cancel 
      WITH FRAME Dialog-Frame.
  VIEW FRAME Dialog-Frame.
  {&OPEN-BROWSERS-IN-QUERY-Dialog-Frame}
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Escribe Dialog-Frame 
PROCEDURE Escribe :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE INPUT  PARAMETER Ipletra AS CHARACTER  NO-UNDO.

  cCadena = cCadena + IPLetra.

  DISPLAY cCadena @ Texto WITH FRAME {&FRAME-NAME}.

  RUN CargaBro.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

