@echo off
reg ADD HKCU\SOFTWARE\PSC\PROGRESS\9.1D\fonts /v font8 /t REG_SZ /d "MS Sans Serif, size=8" /f 
reg ADD HKCU\SOFTWARE\PSC\PROGRESS\9.1D\fonts /v font9 /t REG_SZ /d "Arial, size=14 bold" /f 
reg ADD HKCU\SOFTWARE\PSC\PROGRESS\9.1D\fonts /v font10 /t REG_SZ /d "Arial, size=20 bold" /f 
reg ADD HKCU\SOFTWARE\PSC\PROGRESS\9.1D\fonts /v font11 /t REG_SZ /d "MS Sans Serif, size=8" /f 

reg ADD HKCU\SOFTWARE\PSC\PROGRESS\9.1D\Startup /v PROPATH /t REG_SZ /d "c:\pos\ventanas,c:\pos\procedimientos,c:\pos\imagenes,.,C:\dlc91d\gui,C:\dlc91d\gui\adecomm.pl,C:\dlc91d\gui\adecomp.pl,C:\dlc91d\gui\adedesk.pl,C:\dlc91d\gui\adedict.pl,C:\dlc91d\gui\adeedit.pl,C:\dlc91d\gui\adeicon.pl,C:\dlc91d\gui\adeshar.pl,C:\dlc91d\gui\adeuib.pl,C:\dlc91d\gui\adexml.pl,C:\dlc91d\gui\prodict.pl,C:\dlc91d\gui\protools.pl,C:\dlc91d,C:\dlc91d\bin,C:\dlc91d\PROBUILD\EUCAPP\EUC.PL,C:\dlc91d\PROBUILD\EUCAPP" /f