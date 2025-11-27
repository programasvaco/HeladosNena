&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v9r12 GUI
&ANALYZE-RESUME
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
/* variable globales */
DEFINE NEW GLOBAL SHARED VARIABLE Empresa AS INTEGER    NO-UNDO.
DEFINE NEW GLOBAL SHARED VARIABLE giCajon AS INTEGER   NO-UNDO.
DEFINE NEW GLOBAL SHARED VARIABLE iUsuario AS INTEGER    NO-UNDO.

DEFINE NEW SHARED VARIABLE DirReg AS RECID      NO-UNDO.
DEFINE NEW SHARED VARIABLE cPass AS CHARACTER    NO-UNDO.
/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */
DEFINE VARIABLE cadena1 AS CHARACTER  NO-UNDO.
DEFINE VARIABLE cadena2 AS CHARACTER  NO-UNDO.

DEFINE VARIABLE hPrograma AS HANDLE NO-UNDO.

DEFINE VARIABLE whModu AS WIDGET-HANDLE.
DEFINE VARIABLE whVent AS WIDGET-HANDLE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK 

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE Window
&Scoped-define DB-AWARE no

/* Name of first Frame and/or Browse and/or first Query                 */
&Scoped-define FRAME-NAME DEFAULT-FRAME

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS FUsuario Bsq_Usr BtnSair FContra BtnContra ~
CBCaja 
&Scoped-Define DISPLAYED-OBJECTS FUsuario FContra CBCaja 

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME


/* ************************  Function Prototypes ********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION-FORWARD compruebaVentana C-Win 
FUNCTION compruebaVentana RETURNS LOGICAL
(INPUT cProg AS CHARACTER,
   INPUT cSource AS CHARACTER,
   OUTPUT phand AS HANDLE )  FORWARD.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VAR C-Win AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON Bsq_Usr 
     LABEL "F2" 
     SIZE 9.6 BY 1.33.

DEFINE BUTTON BtnContra 
     LABEL "123" 
     SIZE 9.6 BY 1.33.

DEFINE BUTTON BtnSair 
     LABEL "Salir" 
     SIZE 17 BY 2.38
     FONT 6.

DEFINE VARIABLE CBCaja AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS COMBO-BOX INNER-LINES 5
     DROP-DOWN-LIST
     SIZE 27 BY 1
     FONT 9 NO-UNDO.

DEFINE VARIABLE FContra AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 27 BY 1.43
     FONT 9 NO-UNDO.

DEFINE VARIABLE FUsuario AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 27 BY 1.43
     FONT 9 NO-UNDO.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     FUsuario AT ROW 1.48 COL 1 COLON-ALIGNED NO-LABEL
     Bsq_Usr AT ROW 1.48 COL 31
     BtnSair AT ROW 1.71 COL 225
     FContra AT ROW 3.14 COL 1 COLON-ALIGNED NO-LABEL
     BtnContra AT ROW 3.19 COL 31
     CBCaja AT ROW 4.81 COL 1 COLON-ALIGNED NO-LABEL
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1
         SIZE 246.6 BY 6.76.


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
         TITLE              = "Menú"
         COLUMN             = 2.2
         ROW                = 1.33
         HEIGHT             = 6.76
         WIDTH              = 246.6
         MAX-HEIGHT         = 33.52
         MAX-WIDTH          = 246.6
         VIRTUAL-HEIGHT     = 33.52
         VIRTUAL-WIDTH      = 246.6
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
/* SETTINGS FOR FRAME DEFAULT-FRAME
                                                                        */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(C-Win)
THEN C-Win:HIDDEN = no.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME

 



/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME C-Win
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON END-ERROR OF C-Win /* Menú */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Menú */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Bsq_Usr
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Bsq_Usr C-Win
ON CHOOSE OF Bsq_Usr IN FRAME DEFAULT-FRAME /* F2 */
DO:
    DirReg = ?.
    RUN BroUsuarios.w.
    IF DirReg <> ? THEN DO:
        FIND FIRST Usuarios WHERE RECID(Usuarios) = DirReg NO-LOCK NO-ERROR.
        IF AVAILABLE Usuarios THEN DO:
            iUsuario = Usuarios.IdUsuario.
            DISPLAY Usuarios.Nombre @ FUsuario WITH FRAME {&FRAME-NAME}.
            APPLY "ENTRY" TO FContra IN FRAME {&FRAME-NAME}.
            RETURN NO-APPLY.
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnContra
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnContra C-Win
ON CHOOSE OF BtnContra IN FRAME DEFAULT-FRAME /* 123 */
DO:
    cPass = ?.

    RUN DialPas.w.

    IF cPass <> ? THEN DO:
        cadena1 = "****".
        cadena2 = cPass.
        DISPLAY cadena1 @ FContra WITH FRAME {&FRAME-NAME}.
        APPLY "RETURN" TO FContra IN FRAME DEFAULT-FRAME.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSair
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSair C-Win
ON CHOOSE OF BtnSair IN FRAME DEFAULT-FRAME /* Salir */
DO:
    APPLY "CLOSE":U TO THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME CBCaja
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL CBCaja C-Win
ON VALUE-CHANGED OF CBCaja IN FRAME DEFAULT-FRAME
DO:
    FIND FIRST Cajon WHERE base.Cajon.Detalles = CBCaja:SCREEN-VALUE NO-LOCK NO-ERROR.
    IF AVAILABLE Cajon THEN DO:
        giCajon = Cajon.IdCajon.

        RUN CargaMod.
        DISABLE CBCaja WITH FRAME DEFAULT-FRAME.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FContra
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FContra C-Win
ON ANY-PRINTABLE OF FContra IN FRAME DEFAULT-FRAME
DO:
    IF LENGTH(cadena1) < 10 THEN
        cadena1 = cadena1 + "*".
    IF LENGTH(cadena2) < 10 THEN
        cadena2 = cadena2 + KEYFUNCTION(LASTKEY).
    DISPLAY cadena1 @ FContra WITH FRAME {&FRAME-NAME}.
    APPLY "END" TO FContra.
    RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FContra C-Win
ON BACKSPACE OF FContra IN FRAME DEFAULT-FRAME
DO:
    cadena1  = SUBSTRING(cadena1,1,LENGTH(cadena1) - 1).
    cadena2 = SUBSTRING(cadena2,1,LENGTH(cadena2) - 1).
    DISPLAY cadena1 @ FContra WITH FRAME {&FRAME-NAME}.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FContra C-Win
ON RETURN OF FContra IN FRAME DEFAULT-FRAME
DO:
    IF iUsuario <> 0 THEN DO:
        FIND CURRENT Usuarios NO-LOCK NO-ERROR.
        IF AVAILABLE Usuarios THEN DO:
            IF ENCODE(cadena2) = Usuarios.Passwd THEN DO:
                RUN EstadoCampos (FALSE).
                RUN RegAudit.p (INPUT "Acceso", iUsuario, 0, ""). 
                APPLY "ENTRY" TO CBCaja IN FRAME DEFAULT-FRAME.
                RETURN NO-APPLY.
            END.
            ELSE DO:
                MESSAGE "Contraseña incorrecta."
                    VIEW-AS ALERT-BOX INFO BUTTONS OK.
                RETURN NO-APPLY.
            END.
        END.
    END.
    ELSE DO:
        MESSAGE "Seleccione un usuario"
            VIEW-AS ALERT-BOX INFO BUTTONS OK.
        APPLY "ENTRY" TO FUsuario IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME FUsuario
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL FUsuario C-Win
ON RETURN OF FUsuario IN FRAME DEFAULT-FRAME
DO:
    IF SELF:SCREEN-VALUE = "" THEN DO:
        /* llama la busqueda */
        APPLY "CHOOSE" TO Bsq_Usr IN FRAME DEFAULT-FRAME.
        RETURN NO-APPLY.
    END.
    ELSE DO:
        /* busca el usuario capturado */
        FIND FIRST Usuarios WHERE  Usuarios.Nombre = SELF:SCREEN-VALUE NO-LOCK NO-ERROR.
        IF AVAILABLE Usuarios AND Usuarios.stat <> 0 THEN DO:
            iUsuario = Usuarios.IdUsuario.
            APPLY "ENTRY" TO FContra IN FRAME {&FRAME-NAME}.
            RETURN NO-APPLY.
        END.
        ELSE DO:
            MESSAGE "No se encuentra el usuario capturado o se encuentra deshabilitado"
                VIEW-AS ALERT-BOX INFO BUTTONS OK.
            RETURN NO-APPLY.
        END.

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

  /* valida empresa */
  RUN ValidaEmpresa.
  /* Carga los cajones */
  RUN CargaCajon.
  /* habilita los campos */
  RUN EstadoCampos (TRUE).

  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE AbreVen C-Win 
PROCEDURE AbreVen :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE hVentana AS HANDLE     NO-UNDO.
    
    IF NOT DYNAMIC-FUNCTION('compruebaVentana',
                            INPUT SELF:NAME,
                            INPUT THIS-PROCEDURE:FILE-NAME,
                            OUTPUT hVentana)
        
    THEN DO:
        RUN VALUE(SELF:NAME) PERSISTENT SET hPrograma.
        
        hPrograma:PRIVATE-DATA = THIS-PROCEDURE:FILE-NAME.
        
    END.
    ELSE DO:
        hVentana = hVentana:CURRENT-WINDOW.
        hVentana:WINDOW-STATE = 3.
        hVentana:MOVE-TO-TOP().
        APPLY "ENTRY" TO hVentana.
    END.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaCajon C-Win 
PROCEDURE CargaCajon :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    
    FOR EACH Cajon WHERE Cajon.IdEmpresa = Empresa NO-LOCK:
        CBCaja:ADD-LAST(Cajon.Detalles) IN FRAME DEFAULT-FRAME.
    END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaMod C-Win 
PROCEDURE CargaMod :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE iRow AS DECIMAL    NO-UNDO.
    DEFINE VARIABLE iCol AS DECIMAL    NO-UNDO.
    
    iRow = 1.48.
    iCol = 23.
    
    DELETE WIDGET-POOL "Modulos" NO-ERROR.
    CREATE WIDGET-POOL "Modulos" PERSISTENT NO-ERROR.

    FOR EACH AccesoMod WHERE AccesoMod.IdUsuario = iUsuario NO-LOCK, EACH CatModulos OF AccesoMod NO-LOCK BY CatModulos.IdModulo:
        iCol = iCol + 23.
        CREATE BUTTON whModu IN WIDGET-POOL "Modulos"
          ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
          ROW = iRow
          COLUMN = iCol
          WIDTH = 19
          HEIGHT = 2.38
          LABEL = CatModulos.Nombre
          NAME = STRING(CatModulos.IdModulo)
          FONT = 6
          SENSITIVE = TRUE
          VISIBLE = TRUE
          TAB-STOP = FALSE
          TRIGGERS:
              ON CHOOSE PERSISTEN RUN CargaVen IN THIS-PROCEDURE.
          END.
      RUN Multiline.p (INPUT whModu, ",").
      
      /*IF iCol > 140 THEN DO:
          iCol = 5.
          iRow = iRow + 2.4.
      END.*/
    END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE CargaVen C-Win 
PROCEDURE CargaVen :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE iRow AS DECIMAL    NO-UNDO.
    DEFINE VARIABLE iCol AS DECIMAL    NO-UNDO.
    
    iRow = 4.33.
    iCol = 23.

    DELETE WIDGET-POOL "Ventanas" NO-ERROR.
    CREATE WIDGET-POOL "Ventanas" PERSISTENT NO-ERROR.

    FOR EACH CatVentanas WHERE CatVentanas.IdModulo = INTEGER(SELF:NAME) AND CatVentanas.IdModulo = INTEGER(SELF:NAME) NO-LOCK, EACH AccesoVen OF CatVentanas WHERE AccesoVen.IdUsuario = iUsuario NO-LOCK:
        iCol = iCol + 23.
        CREATE BUTTON whVent IN WIDGET-POOL "Ventanas"
            ASSIGN FRAME = FRAME DEFAULT-FRAME:HANDLE
            ROW = iRow
            COLUMN = iCol
            WIDTH = 19
            HEIGHT = 2.38
            LABEL = CatVentanas.Nombre
            NAME = STRING(CatVentanas.Archivo)
            FONT = 6
            SENSITIVE = TRUE
            VISIBLE = TRUE
            TAB-STOP = FALSE
            TRIGGERS:
                ON CHOOSE PERSISTEN RUN AbreVen IN THIS-PROCEDURE.
        END.
        RUN Multiline.p (INPUT whVent, ",").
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
  DISPLAY FUsuario FContra CBCaja 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE FUsuario Bsq_Usr BtnSair FContra BtnContra CBCaja 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE EstadoCampos C-Win 
PROCEDURE EstadoCampos :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
  DEFINE INPUT  PARAMETER lEstado AS LOGICAL    NO-UNDO.

  CASE lEstado:
      WHEN TRUE THEN DO:
          ENABLE FContra FUsuario Bsq_Usr BtnContra WITH FRAME DEFAULT-FRAME.
          DISABLE CBCaja WITH FRAME DEFAULT-FRAME.
      END.
      WHEN FALSE THEN DO:
          DISABLE FContra FUsuario Bsq_Usr BtnContra WITH FRAME DEFAULT-FRAME.
          ENABLE CBCaja WITH FRAME DEFAULT-FRAME.
      END.
  END CASE.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE ValidaEmpresa C-Win 
PROCEDURE ValidaEmpresa :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
    DEFINE VARIABLE iConta AS INTEGER INITIAL 0   NO-UNDO.

    /* cuenta las empresas activas */
    FOR EACH Empresa WHERE Empresa.Stat > 0 NO-LOCK:
        iConta = iConta + 1.
    END.
    
    /* si solo existe 1 */
    IF iConta = 1 THEN DO:
        FIND FIRST Empresa WHERE Empresa.Stat > 0 NO-LOCK.
        Empresa = Empresa.IdEmp.
        C-Win:TITLE = Empresa.Nombre.
    END.
    ELSE DO:
        /* abre la ventana de seleccion */
        DirReg = ?.

        RUN BroEmpresas1.w.
        IF DirReg <> ? THEN DO:
            FIND FIRST Empresa WHERE RECID(Empresa) = DirReg NO-LOCK NO-ERROR.
            IF AVAILABLE Empresa THEN DO:
                Empresa = Empresa.IdEmp.
                C-Win:TITLE = Empresa.Nombre.
            END.
        END.

    END.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

/* ************************  Function Implementations ***************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION compruebaVentana C-Win 
FUNCTION compruebaVentana RETURNS LOGICAL
(INPUT cProg AS CHARACTER,
   INPUT cSource AS CHARACTER,
   OUTPUT phand AS HANDLE ) :
/*------------------------------------------------------------------------------
  Purpose: comprueba que la ventana que se pasa por parametro no se esté ejecutando
    Notes:  
------------------------------------------------------------------------------*/
DEFINE VARIABLE nhand AS HANDLE NO-UNDO.


phand = SESSION:FIRST-PROCEDURE.
DO WHILE VALID-HANDLE(phand):
    nhand = phand:NEXT-SIBLING.
    IF phand:FILE-NAME = cProg
    THEN IF phand:PRIVATE-DATA = cSource
         THEN RETURN TRUE.
    phand = nhand.
END.
RETURN FALSE.

END FUNCTION.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

