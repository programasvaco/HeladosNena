DEFINE INPUT  PARAMETER IpCxc AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER IpFec AS DATE       NO-UNDO.
DEFINE INPUT  PARAMETER IpCon AS CHARACTER  NO-UNDO.
DEFINE INPUT  PARAMETER IpRef AS CHARACTER  NO-UNDO.
DEFINE INPUT  PARAMETER IpImp AS DECIMAL    NO-UNDO.
DEFINE INPUT  PARAMETER IpTip AS INTEGER    NO-UNDO.

/*RUN RegDetCxc.p (cxc, fecha, concepto, referencia, importe, TipoMov (1 = cargo, 2= abono)).*/

FIND FIRST Cxc WHERE Cxc.IdCxc = IpCxc SHARE-LOCK NO-ERROR.
IF AVAILABLE Cxc THEN DO:
    CREATE DetCxc.
    ASSIGN DetCxc.IdCxc = IpCxc
        DetCxc.Fecha = IpFec
        DetCxc.Concepto = IpCon
        
        DetCxc.Importe = IpImp
        DetCxc.Tipo = IpTip.
    IF SUBSTRING(IpRef, 1,5) = "Pago:" THEN
        UPDATE DetCxc.IdPago = INTEGER(SUBSTRING(IpRef, 6, 13)).
    ELSE
        UPDATE DetCxc.Referencia = IpRef.
    CASE IpTip:
        WHEN 1 THEN
            UPDATE Cxc.Saldo = Cxc.Saldo + IpImp.
        WHEN 2 THEN
            UPDATE Cxc.Saldo = Cxc.Saldo - IpImp.
    END CASE.
    IF Cxc.Saldo = 0 THEN 
        UPDATE Cxc.Stat = 2.
    FIND FIRST Cliente WHERE Cliente.IdCli = Cxc.IdCli SHARE-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        CASE IpTip:
            WHEN 1 THEN
                UPDATE Cliente.Saldo = Cliente.Saldo + IpImp.
            WHEN 2 THEN
                UPDATE Cliente.Saldo = Cliente.Saldo - IpImp.
        END CASE.
    END.
END.
ELSE DO:
    MESSAGE "No se Encontro"
        VIEW-AS ALERT-BOX INFO BUTTONS OK.
END.
