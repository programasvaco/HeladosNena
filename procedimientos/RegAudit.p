DEFINE INPUT  PARAMETER ipAccion AS CHARACTER    NO-UNDO. 
DEFINE INPUT  PARAMETER ipUsuario AS INTEGER  NO-UNDO.  
DEFINE INPUT  PARAMETER ipEmpresa AS INTEGER  NO-UNDO.  
DEFINE INPUT  PARAMETER ipRef AS CHARACTER  NO-UNDO.  
DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
DEFINE VARIABLE cHora AS CHARACTER  NO-UNDO.

/* RUN RegAudit.p (INPUT accion, idusuario, idempresa, referencia). */

cHora = STRING(TIME,"HH:MM:SS").

RUN ObtenSiguiente.p (INPUT "AuditU", OUTPUT sigue).

CREATE AuditUsu.
UPDATE AuditUsu.IdAudit = sigue + 1
    AuditUsu.Accion = ipAccion
    AuditUsu.Fecha = TODAY
    AuditUsu.Hora = cHora
    AuditUsu.IdEmp = ipEmpresa
    AuditUsu.IdUsuario = ipUsuario
    AuditUsu.Referencia = ipRef.

RUN IncrementaSiguiente.p (INPUT "AuditU").

