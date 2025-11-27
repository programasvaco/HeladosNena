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
DEFINE NEW GLOBAL SHARED VARIABLE giCajon AS INTEGER    NO-UNDO.
DEFINE NEW GLOBAL SHARED VARIABLE Empresa AS INTEGER    NO-UNDO.
DEFINE NEW GLOBAL SHARED VARIABLE iUsuario AS INTEGER    NO-UNDO.

DEFINE NEW SHARED VARIABLE DirReg AS RECID      NO-UNDO.
DEFINE VARIABLE hPrograma AS HANDLE     NO-UNDO.
DEFINE VARIABLE HMenu AS HANDLE     NO-UNDO.
DEFINE VARIABLE iMenu AS INTEGER    NO-UNDO.
/* Parameters Definitions ---                                           */
DEFINE NEW SHARED VARIABLE iPass AS INTEGER    NO-UNDO.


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
&Scoped-Define ENABLED-OBJECTS Fusuario MnuClientes MnuInventario MnuVentas ~
MnuReportes MnuConfig BtnSalir COMBO-BOX-3 
&Scoped-Define DISPLAYED-OBJECTS Fusuario COMBO-BOX-3 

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
DEFINE BUTTON BtnSalir 
     LABEL "Salir" 
     SIZE 17 BY 2.14.

DEFINE BUTTON MnuClientes 
     LABEL "Clientes" 
     SIZE 17 BY 2.14.

DEFINE BUTTON MnuConfig 
     LABEL "Configuracion" 
     SIZE 17 BY 2.14.

DEFINE BUTTON MnuInventario 
     LABEL "Inventario" 
     SIZE 17 BY 2.14.

DEFINE BUTTON MnuReportes 
     LABEL "Reportes" 
     SIZE 17 BY 2.14.

DEFINE BUTTON MnuVentas 
     LABEL "Ventas" 
     SIZE 17 BY 2.14.

DEFINE VARIABLE COMBO-BOX-3 AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS COMBO-BOX INNER-LINES 3
     DROP-DOWN-LIST
     SIZE 29 BY 1
     FONT 9 NO-UNDO.

DEFINE VARIABLE Fusuario AS CHARACTER FORMAT "X(256)":U 
     VIEW-AS FILL-IN 
     SIZE 22 BY 1.43
     FGCOLOR 8 FONT 9 NO-UNDO.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME DEFAULT-FRAME
     Fusuario AT ROW 1.24 COL 11 COLON-ALIGNED NO-LABEL
     MnuClientes AT ROW 1.71 COL 51
     MnuInventario AT ROW 1.71 COL 72
     MnuVentas AT ROW 1.71 COL 93
     MnuReportes AT ROW 1.71 COL 114
     MnuConfig AT ROW 1.71 COL 135
     BtnSalir AT ROW 1.71 COL 156
     COMBO-BOX-3 AT ROW 2.91 COL 11 COLON-ALIGNED NO-LABEL
     "Cajon:" VIEW-AS TEXT
          SIZE 8 BY .62 AT ROW 3.38 COL 5
          FONT 6
     "Usuario:" VIEW-AS TEXT
          SIZE 10 BY .62 AT ROW 1.71 COL 3
          FONT 6
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1.05
         SIZE 218.2 BY 4.71.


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
         TITLE              = "Punto de Venta"
         COLUMN             = 19
         ROW                = 1.19
         HEIGHT             = 4.24
         WIDTH              = 176
         MAX-HEIGHT         = 16
         MAX-WIDTH          = 253.6
         VIRTUAL-HEIGHT     = 16
         VIRTUAL-WIDTH      = 253.6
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
ON END-ERROR OF C-Win /* Punto de Venta */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL C-Win C-Win
ON WINDOW-CLOSE OF C-Win /* Punto de Venta */
DO:
  /* This event will close the window and terminate the procedure.  */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BtnSalir
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BtnSalir C-Win
ON CHOOSE OF BtnSalir IN FRAME DEFAULT-FRAME /* Salir */
DO:
    IF VALID-HANDLE(HMenu) THEN DO:
        APPLY "CLOSE":U TO HMenu.
    END.
    APPLY "CLOSE":U TO THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME COMBO-BOX-3
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL COMBO-BOX-3 C-Win
ON VALUE-CHANGED OF COMBO-BOX-3 IN FRAME DEFAULT-FRAME
DO:
    FIND FIRST Cajon WHERE Cajon.Detalles = SELF:SCREEN-VALUE NO-LOCK NO-ERROR.
    IF AVAILABLE Cajon THEN DO:
        giCajon = Cajon.IdCajon.
        RUN pBotones(1).
        /*RUN Permisos. */
    END.
    ELSE DO:
        MESSAGE "Error de Seleccion"
            VIEW-AS ALERT-BOX ERROR BUTTONS OK.
        RETURN NO-APPLY.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME Fusuario
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL Fusuario C-Win
ON MOUSE-SELECT-CLICK OF Fusuario IN FRAME DEFAULT-FRAME
DO:
    DirReg = ?.
    RUN BroUsuarios.w.
    IF DirReg <> ? THEN DO:
        FIND FIRST Usuarios WHERE RECID(Usuarios) = DirReg NO-LOCK NO-ERROR.
        IF AVAILABLE Usuarios THEN DO:
            DISPLAY Usuarios.Nombre @ Fusuario WITH FRAME {&FRAME-NAME}.

            RUN DialPas.w.
            IF iPass = 0 THEN DO:
                MESSAGE "Escriba una contraseña"
                    VIEW-AS ALERT-BOX ERROR BUTTONS OK.
                RETURN NO-APPLY.
            END.
            ELSE DO:
                IF Usuarios.Passwd = ENCODE(String(iPass)) THEN DO:
                    APPLY "ENTRY" TO COMBO-BOX-3 IN FRAME {&FRAME-NAME}.
                    RUN Permisos.
                    RETURN NO-APPLY.
                END.
                ELSE DO:
                    MESSAGE "La contraseña no coicide"
                        VIEW-AS ALERT-BOX ERROR BUTTONS OK.
                END.
            END.
        END.
    END.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME MnuClientes
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL MnuClientes C-Win
ON CHOOSE OF MnuClientes IN FRAME DEFAULT-FRAME /* Clientes */
DO:
    RUN abreMenu (1).  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME MnuConfig
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL MnuConfig C-Win
ON CHOOSE OF MnuConfig IN FRAME DEFAULT-FRAME /* Configuracion */
DO:
    RUN abreMenu (5).  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME MnuInventario
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL MnuInventario C-Win
ON CHOOSE OF MnuInventario IN FRAME DEFAULT-FRAME /* Inventario */
DO:
    RUN abreMenu (2).  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME MnuReportes
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL MnuReportes C-Win
ON CHOOSE OF MnuReportes IN FRAME DEFAULT-FRAME /* Reportes */
DO:
    RUN abreMenu (4).  
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME MnuVentas
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL MnuVentas C-Win
ON CHOOSE OF MnuVentas IN FRAME DEFAULT-FRAME /* Ventas */
DO:
    RUN abreMenu (3).  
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

  RUN pBotones(0).

  RUN CargaCombo.

  FIND FIRST Empresa NO-LOCK NO-ERROR.
  IF AVAILABLE Empresa THEN
      Empresa = Empresa.IdEmpresa.


  IF NOT THIS-PROCEDURE:PERSISTENT THEN
    WAIT-FOR CLOSE OF THIS-PROCEDURE.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE abreMenu C-Win 
PROCEDURE abreMenu :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipMenu AS INTEGER    NO-UNDO.
    
    IF iMenu = ipMenu THEN DO:
        APPLY "CLOSE":U TO HMenu.
        iMenu = 0.
    END.
    ELSE DO:
        IF VALID-HANDLE(HMenu) THEN DO:
            APPLY "CLOSE":U TO HMenu.
        END.
        CASE ipMenu:
            WHEN 1 THEN DO:
                RUN MCliente.w PERSISTEN SET HMenu.
                iMenu = 1.
            END.
            WHEN 2 THEN DO:
                RUN MInventario.w PERSISTEN SET HMenu.
                iMenu = 2.
            END.
            WHEN 3 THEN DO:
                RUN MVentas.w PERSISTEN SET HMenu.
                iMenu = 3.
            END.
            WHEN 4 THEN DO:
                RUN MRepo.w PERSISTEN SET HMenu.
                iMenu = 4.
            END.
            WHEN 5 THEN DO:
                RUN MConfig.w PERSISTEN SET HMenu.
                iMenu = 5.
            END.
        END CASE.
    END.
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
FOR EACH Cajon BY Cajon.IdCajon:
    COMBO-BOX-3:ADD-LAST(Cajon.Detalles) IN FRAME {&FRAME-NAME}.
END.

DISABLE Fusuario WITH FRAME {&FRAME-NAME}.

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
  DISPLAY Fusuario COMBO-BOX-3 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  ENABLE Fusuario MnuClientes MnuInventario MnuVentas MnuReportes MnuConfig 
         BtnSalir COMBO-BOX-3 
      WITH FRAME DEFAULT-FRAME IN WINDOW C-Win.
  {&OPEN-BROWSERS-IN-QUERY-DEFAULT-FRAME}
  VIEW C-Win.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE pBotones C-Win 
PROCEDURE pBotones :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
DEFINE INPUT  PARAMETER ipEstado AS INTEGER    NO-UNDO.

CASE ipEstado:
    WHEN 0 THEN DO:
        DISABLE MnuClientes MnuConfig MnuInventario MnuReportes MnuVentas WITH FRAME {&FRAME-NAME}.
        ENABLE COMBO-BOX-3 Fusuario WITH FRAME {&FRAME-NAME}.
    END.
    WHEN 1 THEN DO:
        ENABLE MnuClientes MnuConfig MnuInventario MnuReportes MnuVentas WITH FRAME {&FRAME-NAME}.
        DISABLE COMBO-BOX-3 Fusuario WITH FRAME {&FRAME-NAME}.
    END.
END CASE.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE Permisos C-Win 
PROCEDURE Permisos :
/*------------------------------------------------------------------------------
  Purpose:     
  Parameters:  <none>
  Notes:       
------------------------------------------------------------------------------*/
CASE Usuarios.Nivel:
    WHEN 0 THEN DO:
        DISABLE MnuConfig MnuReportes WITH FRAME {&FRAME-NAME}.
    END.
    WHEN 1 THEN DO:
        ENABLE MnuClientes MnuConfig MnuInventario MnuReportes MnuVentas WITH FRAME {&FRAME-NAME}.
    END.
END CASE.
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
    IF phand:FILE-NAME = cProg THEN 
        IF phand:PRIVATE-DATA = cSource THEN 
            RETURN TRUE.
    phand = nhand.
END.
RETURN FALSE.
END FUNCTION.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

