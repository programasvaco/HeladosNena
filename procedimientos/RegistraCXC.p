DEFINE INPUT  PARAMETER ipCliCl AS INTEGER  NO-UNDO.
DEFINE INPUT  PARAMETER ipFEla AS DATE       NO-UNDO.
DEFINE INPUT  PARAMETER ipFVen AS DATE       NO-UNDO.
DEFINE INPUT  PARAMETER ipRefFol AS CHARACTER  NO-UNDO.
DEFINE INPUT  PARAMETER ipSal AS DECIMAL    NO-UNDO.
DEFINE INPUT  PARAMETER ipTip AS INTEGER    NO-UNDO.
DEFINE INPUT  PARAMETER ipConce AS CHARACTER  NO-UNDO.
 

DEFINE VARIABLE sigue AS INTEGER    NO-UNDO.
/*Run RegistraCxc.p (Cliente, FEleab, FecVenta, Referencia, importe, tipo(cargo 1-Abobo 2), Concepto)*/ 

    RUN ObtenSiguiente.p (INPUT "Cxc", OUTPUT sigue).

    CREATE CxC.
    UPDATE CxC.IdCli = ipCliCl
        CxC.Fecha = ipFEla
        CXC.FechaVen = ipFVen
        CXC.Referencia = ipRefFol
        CxC.IdCxC = sigue + 1
        CxC.Saldo = ipSal
        CxC.Stat = 1.

    CREATE DetCxC.
    UPDATE DetCxc.IdCxc = Cxc.IdCxc
        DetCxc.Fecha = ipFEla
        DetCxc.Concepto = ipConce
        DetCxc.Referencia = ""
        DetCxc.Importe = ipSal
        DetCxc.Tipo = ipTip.

    FIND FIRST Cliente WHERE Cliente.IdCliente = ipCliCl SHARE-LOCK NO-ERROR.
    IF AVAILABLE Cliente THEN DO:
        UPDATE Cliente.Saldo = Cliente.Saldo + ipSal.
    END.
    RELEASE Cliente.
    RELEASE CxC.


    RUN IncrementaSiguiente.p (INPUT "Cxc").
         



