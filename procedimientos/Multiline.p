define input parameter b-h as handle no-undo.
define input parameter lbl-delim as character no-undo.
 
 
define variable iStyle as integer no-undo.
define variable oldStyle as integer no-undo.
 
 
    run GetWindowLongA(b-h:hwnd,-16,output iStyle).
    run SetWindowLongA(b-h:hwnd,-16,iStyle + 8192,output oldStyle).
    b-h:label = replace(b-h:label,lbl-delim,chr(10)).
 
 
procedure  GetWindowLongA external "user32":U:
   define input parameter hWnd as long.
   define input parameter iIdx as long.
   define return parameter iValue as long.
end.
 
procedure  SetWindowLongA external "user32":U:
   define input parameter hWnd as long.
   define input parameter iIdx as long.
   define input parameter iValue as long.
   define return parameter oldValue as long.
end.
 
