&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
/* Connected Databases 
          base             PROGRESS
*/
&Scoped-define WINDOW-NAME C-Win

/* Temp-Table and Buffer definitions                                    */
DEFINE TEMP-TABLE TmpAccMod NO-UNDO LIKE AccesoMod
       FIELD NomMod LIKE CatModulos.Nombre.
DEFINE TEMP-TABLE TmpAccVen NO-UNDO LIKE AccesoVen
       FIELD NomVen LIKE CatVentana.Nombre
       FIELD ModuloId LIKE CatModulos.IdModulo
       FIELD stat AS INTEGER.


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
DEFINE SHARED VARIABLE iUsuario AS INTEGER    NO-UNDO.
DEFINE NEW SHARED VARIABLE DirReg AS RECID      NO-UNDO.
DEFINE VARIABLE iUsu AS INTEGER    NO-UNDO.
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
&Scoped-define BROWSE-NAME BROWSE-1

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES CatModulos CatVentanas TmpAccMod TmpAccVen ~
Usuarios

/* Definitions for BROWSE BROWSE-1                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-1 CatModulos.Nombre 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-1 
&Scoped-define QUERY-STRING-BROWSE-1 FOR EACH CatModulos NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-1 OPEN QUERY BROWSE-1 FOR EACH CatModulos NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-1 CatModulos
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-1 CatModulos


/* Definitions for BROWSE BROWSE-2                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-2 CatVentanas.Nombre 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-2 
&Scoped-define QUERY-STRING-BROWSE-2 FOR EACH CatVentanas ~
      WHERE CatVentanas.IdModulo = CatModulos.IdModulo NO-LOCK ~
    BY CatVentanas.Nombre INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-2 OPEN QUERY BROWSE-2 FOR EACH CatVentanas ~
      WHERE CatVentanas.IdModulo = CatModulos.IdModulo NO-LOCK ~
    BY CatVentanas.Nombre INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-2 CatVentanas
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-2 CatVentanas


/* Definitions for BROWSE BROWSE-3                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-3 TmpAccMod.NomMod 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-3 
&Scoped-define QUERY-STRING-BROWSE-3 FOR EACH TmpAccMod OF Usuarios NO-LOCK ~
    BY TmpAccMod.IdModulo INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-3 OPEN QUERY BROWSE-3 FOR EACH TmpAccMod OF Usuarios NO-LOCK ~
    BY TmpAccMod.IdModulo INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-3 TmpAccMod
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-3 TmpAccMod


/* Definitions for BROWSE BROWSE-4                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-4 TmpAccVen.NomVen 
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-4 
&Scoped-define QUERY-STRING-BROWSE-4 FOR EACH TmpAccVen OF Usuarios ~
      WHERE TmpAccVen.ModuloId = TmpAccMod.IdModulo ~
 AND TmpAccVen.stat > 0 NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-4 OPEN QUERY BROWSE-4 FOR EACH TmpAccVen OF Usuarios ~
      WHERE TmpAccVen.ModuloId = TmpAccMod.IdModulo ~
 AND TmpAccVen.stat > 0 NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-4 TmpAccVen
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-4 TmpAccVen


/* Definitions for FRAME DEFAULT-FRAME                                  */
&Scoped-define FIELDS-IN-QUERY-DEFAULT-FRAME Usuarios.Nombre 
&Scoped-define ENABLED-FIELDS-IN-QUERY-DEFAULT-FRAME Usuarios.Nombre 
&Scoped-define ENABLED-TABLES-IN-QUERY-DEFAULT-FRAME Usuarios
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-DEFAULT-FRAME Usuarios
&Scoped-define OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME ~
    ~{&OPEN-QUERY-BROWSE-1}~
    ~{&OPEN-QUERY-BROWSE-2}~
    ~{&OPEN-QUERY-BROWSE-3}~
    ~{&OPEN-QUERY-BROWSE-4}
&Scoped-define QUERY-STRING-DEFAULT-FRAME FOR EACH Usuarios SHARE-LOCK
&Scoped-define OPEN-QUERY-DEFAULT-FRAME OPEN QUERY DEFAULT-FRAME FOR EACH Usuarios SHARE-LOCK.
&Scoped-define TABLES-IN-QUERY-DEFAULT-FRAME Usuarios
&Scoped-define FIRST-TABLE-IN-QUERY-DEFAULT-FRAME Usuarios


/* Standard List Definitions                                            */
&Scoped-Define ENABLED-FIELDS Usuarios.Nombre 
&Scoped-define ENABLED-TABLES Usuarios
&Scoped-define FIRST-ENABLED-TABLE Usuarios
&Scoped-Define ENABLED-OBJECTS BtnGuardar BtnSalir BROWSE-1 BROWSE-2 ~
BROWSE-3 BROWSE-4 
&Scoped-Define DISPLAYED-FIELDS Usuarios.Nombre 
&Scoped-define DISPLAYED-TABLES Usuarios
&Scoped-define FIRST-DISPLAYED-TABLE Usuarios


/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BtnGuardar 
     LABEL "&Guardar" 
     SIZE 15 BY 1.14.

DEFINE BUTTON BtnSalir 
     LABEL "&Salir" 
     SIZE 15 BY 1.14.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-1 FOR 
      CatModulos SCROLLING.

DEFINE QUERY BROWSE-2 FOR 
      CatVentanas SCROLLING.

DEFINE QUERY BROWSE-3 FOR 
      TmpAccMod SCROLLING.

DEFINE QUERY BROWSE-4 FOR 
      TmpAccVen SCROLLING.

DEFINE QUERY DEFAULT-FRAME FOR 
      Usuarios SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-1 C-Win _STRUCTURED
  QUERY BROWSE-1 NO-LOCK DISPLAY
      CatModulos.Nombre FORMAT "X(20)":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 37 BY 9.29 EXPANDABLE.

DEFINE BROWSE BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-2 C-Win _STRUCTURED
  QUERY BROWSE-2 NO-LOCK DISPLAY
      CatVentanas.Nombre FORMAT "X(20)":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 82 BY 9.29 EXPANDABLE.

DEFINE BROWSE BROWSE-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-3 C-Win _STRUCTURED
  QUERY BROWSE-3 NO-LOCK DISPLAY
      TmpAccMod.NomMod COLUMN-LABEL "Modulos"
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 37 BY 9.76 EXPANDABLE.

DEFINE BROWSE BROWSE-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-4 C-Win _STRUCTURED
  QUERY BROWSE-4 NO-LOCK DISPLAY
      TmpAccVen.NomVen COLUMN-LABEL "Nombre"
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 82 BY 9.76 EXPANDABLE.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Usuarios.Nombre AT ROW 1.71 COL 14 COLON-ALIGNED
          LABEL "Usuario"
          VIEW-AS FILL-IN 
          SIZE 19 BY 1
     BtnGuardar AT ROW 1.71 COL 83
     BtnSalir AT ROW 1.71 COL 106
     BROWSE-1 AT ROW 3.38 COL 6
     BROWSE-2 AT ROW 3.38 COL 44
     BROWSE-3 AT ROW 12.91 COL 6
     BROWSE-4 AT ROW 12.91 COL 44
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 130.4 BY 23.05.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: Window
   Allow: Basic,Browse,DB-Fields,Window,Query
   Other Settings: COMPILE
   Temp-Tables and Buffers:
      TABLE: TmpAccMod T "?" NO-UNDO base AccesoMod
      ADDITIONAL-FIELDS:
          FIELD NomMod LIKE CatModulos.Nombre
      END-FIELDS.
      TABLE: TmpAccVen T "?" NO-UNDO base AccesoVen
      ADDITIONAL-FIELDS:
          FIELD NomVen LIKE CatVentana.Nombre
          FIELD ModuloId LIKE CatModulos.IdModulo
          FIELD stat AS INTEGER
      END-FIELDS.
   END-TABLES.
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW C-Win ASSIGN
         HIDDEN             = YES
         TITLE              = "Control de Usuarios"
         HEIGHT             = 23.05
         WIDTH              = 130.4
         MAX-HEIGHT         = 23.05
         MAX-WIDTH          = 172.6
         VIRTUAL-HEIGHT     = 23.05
         VIRTUAL-WIDTH      = 172.6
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
/* BROWSE-TAB BROWSE-1 BtnSalir DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-2 BROWSE-1 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-3 BROWSE-2 DEFAULT-FRAME */
/* BROWSE-TAB BROWSE-4 BROWSE-3 DEFAULT-FRAME */
/* SETTINGS FOR FILL-IN Usuarios.Nombre IN FRAME DEFAULT-FRAME
   EXP-LABEL                                                            */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-1
/* Query rebuild information for BROWSE BROWSE-1
     _TblList          = "base.CatModulos"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   = base.CatModulos.Nombre
     _Query            is OPENED
*/  /* BROWSE BROWSE-1 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-2
/* Query rebuild information for BROWSE BROWSE-2
     _TblList          = "base.CatVentanas"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "base.CatVentanas.Nombre|yes"
     _Where[1]         = "CatVentanas.IdModulo = CatModulos.IdModulo"
     _FldNameList[1]   = base.CatVentanas.Nombre
     _Query            is OPENED
*/  /* BROWSE BROWSE-2 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-3
/* Query rebuild information for BROWSE BROWSE-3
     _TblList          = "Temp-Tables.TmpAccMod OF base.Usuarios"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _OrdList          = "Temp-Tables.TmpAccMod.IdModulo|yes"
     _FldNameList[1]   > "_<CALC>"
"TmpAccMod.NomMod" "Modulos" ? ? ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-3 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-4
/* Query rebuild information for BROWSE BROWSE-4
     _TblList          = "Temp-Tables.TmpAccVen OF base.Usuarios"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _Where[1]         = "Temp-Tables.TmpAccVen.ModuloId = Temp-Tables.TmpAccMod.IdModulo
 AND Temp-Tables.TmpAccVen.stat > 0"
     _FldNameList[1]   > "_<CALC>"
"TmpAccVen.NomVen" "Nombre" ? ? ? ? ? ? ? ? no ? no no ? yes no no "U" "" ""
     _Query            is OPENED
*/  /* BROWSE BROWSE-4 */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME DEFAULT-FRAME
/* Query rebuild information for FRAME DEFAULT-FRAME
     _TblList          = "base.Usuarios"
     _Query            is NOT OPENED
*/  /* FRAME DEFAULT-FRAME */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Control de Usuarios */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Control de Usuarios */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-1
&Scoped-define SELF-NAME BROWSE-1
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-1 C-Win
ON VALUE-CHANGED OF BROWSE-1 IN FRAME DEFAULT-FRAME
DO:
    {&OPEN-QUERY-BROWSE-2}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-2
&Scoped-define SELF-NAME BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-2 C-Win
ON MOUSE-SELECT-DBLCLICK OF BROWSE-2 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT CatVentanas.
    FIND FIRST TmpAccVen WHERE TmpAccVen.IdUsuario = iUsu AND TmpAccVen.IdVentana = CatVentanas.IdVentana NO-LOCK NO-ERROR.
    IF NOT AVAILABLE TmpAccVen THEN DO:
        FIND FIRST TmpAccMod WHERE TmpAccMod.IdUsuario = iUsu AND TmpAccMod.IdModulo = CatVentanas.IdModulo NO-LOCK NO-ERROR.
        IF NOT AVAILABLE TmpAccMod THEN DO:
            FIND FIRST CatModulos WHERE CatModulos.IdModulo = CatVentanas.IdModulo NO-LOCK NO-ERROR.
            CREATE TmpAccMod.
            ASSIGN TmpAccMod.IdModulo = CatVentanas.IdModulo
                TmpAccMod.IdUsuario = iUsu
                TmpAccMod.NomMod = CatModulos.Nombre.
        END.
        CREATE TmpAccVen.
        ASSIGN TmpAccVen.IdUsuario = iUsu
            TmpAccVen.IdVentana = CatVentanas.IdVentana
            TmpAccVen.NomVen = CatVentanas.Nombre
            TmpAccVen.ModuloId = CatVentanas.IdModulo
            TmpAccVen.stat = 1.

        {&OPEN-QUERY-BROWSE-3}
        {&OPEN-QUERY-BROWSE-4}
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-3
&Scoped-define SELF-NAME BROWSE-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-3 C-Win
ON VALUE-CHANGED OF BROWSE-3 IN FRAME DEFAULT-FRAME
DO:
    {&OPEN-QUERY-BROWSE-4}

END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-4
&Scoped-define SELF-NAME BROWSE-4
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BROWSE-4 C-Win
ON MOUSE-SELECT-DBLCLICK OF BROWSE-4 IN FRAME DEFAULT-FRAME
DO:
    FIND CURRENT TmpAccVen.
    UPDATE TmpAccVen.stat = 0.
    {&OPEN-QUERY-BROWSE-4}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnGuardar
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnGuardar C-Win
ON CHOOSE OF BtnGuardar IN FRAME DEFAULT-FRAME /* Guardar */
DO:
     MESSAGE "¿Guardar Cambios a Usuario?"
        VIEW-AS ALERT-BOX INFO BUTTONS YES-NO UPDATE resp AS LOG.
    IF resp = YES THEN DO:
        FOR EACH TmpAccMod:
            FIND FIRST AccesoMod WHERE AccesoMod.IdModulo = TmpAccMod.IdModulo AND AccesoMod.IdUsuario = TmpAccMod.IdUsuario NO-LOCK NO-ERROR.
            IF NOT AVAILABLE AccesoMod THEN DO:
                CREATE AccesoMod.
                ASSIGN AccesoMod.IdModulo = TmpAccMod.IdModulo
                    AccesoMod.IdUsuario = TmpAccMod.IdUsuario.
            END.
        END.
        FOR EACH TmpAccVen:
            IF TmpAccVen.stat = 1 THEN DO:
                FIND FIRST AccesoVen WHERE AccesoVen.IdVentana = TmpAccVen.IdVentana AND AccesoVen.IdUsuario = TmpAccVen.IdUsuario NO-LOCK NO-ERROR.
                IF NOT AVAILABLE AccesoVen THEN DO:
                    CREATE AccesoVen.
                    ASSIGN AccesoVen.IdUsuario = TmpAccVen.IdUsuario
                         AccesoVen.IdVentana = TmpAccVen.IdVentana.
                END.
            END.
            ELSE DO:
                FIND FIRST AccesoVen WHERE AccesoVen.IdVentana = TmpAccVen.IdVentana AND AccesoVen.IdUsuario = TmpAccVen.IdUsuario SHARE-LOCK NO-ERROR.
                IF AVAILABLE AccesoVen THEN DO:
                    DELETE AccesoVen.
                END.
            END.
            
        END.
        
        RUN RegAudit.p (INPUT "Modifica Control de Usuarios", iUsuario, Empresa, iUsu).

        APPLY "CLOSE":U TO THIS-PROCEDURE.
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


&Scoped-define SELF-NAME Usuarios.Nombre
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Nombre C-Win
ON F2 OF Usuarios.Nombre IN FRAME DEFAULT-FRAME /* Usuario */
DO:
    DirReg = ?.
    RUN BroUsuarios.w.
    IF DirReg <> ?  THEN DO:
        FIND FIRST Usuarios WHERE RECID(Usuarios) = DirReg NO-LOCK NO-ERROR.
        IF AVAILABLE Usuarios THEN DO:
            DISPLAY Usuarios.Nombre WITH FRAME {&FRAME-NAME}.
            iUsu = Usuarios.IdUsuario.
            RUN CargaUsu (INPUT Usuarios.IdUsuario).
            APPLY "ENTRY" TO BROWSE-1 IN FRAME {&FRAME-NAME}.
            RETURN NO-APPLY.
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Usuarios.Nombre C-Win
ON RETURN OF Usuarios.Nombre IN FRAME DEFAULT-FRAME /* Usuario */
DO:
    IF SELF:SCREEN-VALUE = "" THEN DO:
        APPLY "F2" TO SELF IN FRAME {&FRAME-NAME}.
        RETURN NO-APPLY.
    END.
    ELSE DO:
        FIND FIRST Usuarios WHERE Usuarios.Nombre = SELF:SCREEN-VALUE NO-LOCK NO-ERROR.
        IF AVAILABLE Usuarios THEN DO:
            iUsu = Usuarios.IdUsuario.
            RUN CargaUsu (INPUT Usuarios.IdUsuario).
            APPLY "ENTRY" TO BROWSE-1 IN FRAME {&FRAME-NAME}.
            RETURN NO-APPLY.
        END.
        ELSE DO:
            MESSAGE "Nombre de usuario incorrecto"
                VIEW-AS ALERT-BOX INFO BUTTONS OK.
            RETURN NO-APPLY.
        END.
    END.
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
  APPLY "F2" TO Usuarios.Nombre IN FRAME {&FRAME-NAME}.
  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaUsu C-Win 
PROCEDURE CargaUsu :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipUsu AS INTEGER    NO-UNDO.

FOR EACH AccesoMod WHERE AccesoMod.IdUsuario = ipUsu NO-LOCK:
    FIND FIRST CatModulos WHERE CatModulos.IdModulo = AccesoMod.IdModulo NO-LOCK.
    CREATE TmpAccMod.
    ASSIGN TmpAccMod.IdModulo = AccesoMod.IdModulo
        TmpAccMod.IdUsuario = AccesoMod.IdUsuario
        TmpAccMod.NomMod = CatModulos.Nombre.
END.

FOR EACH AccesoVen WHERE AccesoVen.IdUsuario = ipUsu NO-LOCK:
    FIND FIRST CatVentanas WHERE CatVentanas.IdVentana = AccesoVen.IdVentana NO-LOCK.
    CREATE TmpAccVen.
    ASSIGN TmpAccVen.IdUsuario = AccesoVen.IdUsuario
        TmpAccVen.IdVentana = AccesoVen.IdVentana
        TmpAccVen.NomVen = CatVentanas.Nombre
        TmpAccVen.ModuloId = CatVentanas.IdModulo
        TmpAccVen.stat = 1.
END.
{&OPEN-QUERY-BROWSE-3}
{&OPEN-QUERY-BROWSE-4}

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
  IF AVAILABLE Usuarios THEN 
    DISPLAY Usuarios.Nombre 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE Usuarios.Nombre BtnGuardar BtnSalir BROWSE-1 BROWSE-2 BROWSE-3 
         BROWSE-4 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

