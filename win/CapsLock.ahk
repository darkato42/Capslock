#Requires AutoHotkey v2.0
#SingleInstance Force

;=====================================================================o
;              AHK Hyper CapsLock Enhancement Script                  | 
;---------------------------------------------------------------------o
;Summary:                                                             |
;o-----------------------------o--------------------------------------o
;|CapsLock;                    | {ESC}                                |
;|CaspLock + Esc               | CapsLock                             |
;|CaspLock + 123               | Hyper Clipboards                     |
;|CaspLock + 4                 | Language Switch / £                  |
;|CapsLock + {tab}qws          | Windows & Tabs Control               |
;|CapsLock + ert,af            | Hyper App Launcher                   |
;|CapsLock + hjklvb            | Cursor Mover                         |
;|CaspLock + uiop              | Home/End PageUp/PageDn               |
;|CaspLock + 0-=,/\,dg,zxc     | Hyper Terminal / IDE                 |
;|CaspLock + nm,.              | Backspace & Deletion                 |

;|CaspLock + {F1}~{F6}         | Media Volume Controller              |
;=====================================================================o


;=====================================================================o
;                     Hyper CapsLock Initializer                     ;|
;---------------------------------------------------------------------o
SetCapsLockState "AlwaysOff"                                         ;|
;---------------------------------------------------------------------o
;                  CapsLock + Esc | {CapsLock}                       ;|
;---------------------------------o-----------------------------------o
CapsLock & Esc::                                                     ;|
{                                                                     ;|
    CapsLockState := GetKeyState("CapsLock", "T")                    ;|
    if CapsLockState                                                  ;|
        SetCapsLockState "AlwaysOff"                                 ;|
    else                                                             ;|
        SetCapsLockState "AlwaysOn"                                  ;|
    KeyWait "Esc"                                                    ;|
}                                                                    ;|
;---------------------------------------------------------------------o
;                        CapsLock  |  {ESC}                          ;|
;----------------------------------o----------------------------------o
CapsLock::Send "{ESC}"                                               ;|
;---------------------------------------------------------------------o


;=====================================================================o
;                       Hyper Language Switch                        ;|
;---------------------------------o-----------------------------------o
;                    CapsLock + 4 | Win + Space                      ;|
;             CapsLock + Ctrl + 4 | £                                ;|
;---------------------------------o-----------------------------------o
CapsLock & 4::
{
    if GetKeyState("Ctrl")
        Send "{U+00A3}"
    else Send "#{Space}"
}
;---------------------------------------------------------------------o


;=====================================================================o
;                             Hyper Space                            ;|
;---------------------------------o-----------------------------------o
;                CapsLock + Space | Language Switch                  ;|
;         CapsLock + Ctrl + Space | Emoji                            ;|
;---------------------------------o-----------------------------------o
CapsLock & Space::
{
    if GetKeyState("Ctrl")
        Send "#."
    else Send "#{Space}"
}
;---------------------------------------------------------------------o


;=====================================================================o
;                            Hyper Navigator                         ;|
;-----------------------------------o---------------------------------o
;                      CapsLock + h |  Left                          ;|
;               CapsLock + Ctrl + h |  Shift + Left (Select)         ;|
;                      CapsLock + j |  Down                          ;|
;               CapsLock + Ctrl + j |  Shift + Down (Select)         ;|
;                CapsLock + Alt + j |  Alt + Down                    ;|
;                      CapsLock + k |  Up                            ;|
;               CapsLock + Ctrl + k |  Shift + Up (Select)           ;|
;                CapsLock + Alt + k |  Alt + Up                      ;|
;                      CapsLock + l |  Right                         ;|
;               CapsLock + Ctrl + l |  Shift + Right (Select)        ;|
;-----------------------------------o---------------------------------o
CapsLock & h::
{
    if GetKeyState("Ctrl")
        Send "+{Left}"
    else Send "{Left}"
}
;-----------------------------------o                                
CapsLock & j::
{
    if GetKeyState("Ctrl")
        Send "+{Down}"
    else if GetKeyState("Alt")
        Send "!{Down}"
    else
        Send "{Down}"
}
;-----------------------------------o                                
CapsLock & k::
{
    if GetKeyState("Ctrl")
        Send "+{Up}"
    else if GetKeyState("Alt")
        Send "!{Up}"
    else Send "{Up}"
}
;-----------------------------------o                                
CapsLock & l::
{
    if GetKeyState("Ctrl")
        Send "+{Right}"
    else Send "{Right}"
}
;---------------------------------------------------------------------o
;                      CapsLock + i |  Home                          ;|
;               CapsLock + Ctrl + i |  Shift + Home (Select)         ;|
;                      CapsLock + o |  End                           ;|
;               CapsLock + Ctrl + o |  Shift + End (Select)         ;|
;                      +Ctrl for Selection                           ;|
;-----------------------------------o---------------------------------o
CapsLock & i::
{
    if GetKeyState("Ctrl")
        Send "+{Home}"
    else Send "{Home}"
}
;-----------------------------------o                                ;|
CapsLock & o::
{
    if GetKeyState("Ctrl")
        Send "+{End}"
    else Send "{End}"
}
;---------------------------------------------------------------------o
;                      CapsLock + u |  PageUp                        ;|
;               CapsLock + Ctrl + u |  Shift + PageUp (Select)       ;|
;                      CapsLock + p |  PageDown                      ;|
;               CapsLock + Ctrl + p |  Shift + PageDown (Select)     ;|
;-----------------------------------o---------------------------------o
CapsLock & u::                                                       ;|
{
    if GetKeyState("Ctrl")
        Send "+{PgUp}"
    else Send "{PgUp}"
}
;-----------------------------------o                                ;|
CapsLock & p::                                                       ;|
{
    if GetKeyState("Ctrl")
        Send "+{PgDn}"
    else Send "{PgDn}"
}
;---------------------------------------------------------------------o
;                     CapsLock + v  |  move cursor left by word      ;|
;                     CapsLock + b  |  move cursor right by word     ;|
;-----------------------------------o---------------------------------o
CapsLock & v::
{
    if GetKeyState("Ctrl")
        Send "+^{Left}"
    else Send "^{Left}"
}
; ----------------------------------o                               ;|
CapsLock & b::
{
    if GetKeyState("Ctrl")
        Send "+^{Right}"
    else Send "^{Right}"
}
;---------------------------------------------------------------------o


;=====================================================================o
;                              Hyper Deletion                        ;|
;-----------------------------------o---------------------------------o
;                     CapsLock + n  |  BackSpace                     ;|
;              CapsLock + Ctrl + n  |  Ctrl + BackSpace              ;|
;                     CapsLock + m  |  BackSpace                     ;|
;              CapsLock + Ctrl + m  |  Ctrl + BackSpace              ;|
;                     CapsLock + ,  |  Delete                        ;|
;              CapsLock + Ctrl + ,  |  Ctrl + Delete (Delete a Word) ;|
;                     CapsLock + .  |  Delete                        ;|
;              CapsLock + Ctrl + .  |  Ctrl + Delete (Delete a Word) ;|
;-----------------------------------o---------------------------------o
CapsLock & n::
{
    if GetKeyState("Ctrl")
        Send "^{BS}"
    else Send "{BS}"
}
;-----------------------------------o                                ;|
CapsLock & m::
{
    if GetKeyState("Ctrl")
        Send "^{BS}"
    else Send "{BS}"
}
;-----------------------------------o                                ;|
CapsLock & ,::
{
    if GetKeyState("Ctrl")
        Send "^{Del}"
    else Send "{Del}"
}
;-----------------------------------o                                ;|
CapsLock & .::
{
    if GetKeyState("Ctrl")
        Send "^{Del}"
    else Send "{Del}"
}
;---------------------------------------------------------------------o


;=====================================================================o
;                        Hyper Window Controller                     ;|  
;-----------------------------------o---------------------------------o
;                     CapsLock + s  |  Ctrl + Tab (Swith Tab)        ;|
;              CapsLock + Ctrl + s  |  Ctrl + Shift + Tab (Swith Tab);|
;                   CapsLock + w/q  |  Ctrl + W   (Close Tab)        ;|
;            Ctrl + CapsLock + w/q  |  Ctrl + Tab (Close App)        ;|
;                   CapsLock + tab  |  Alt + Tab  (Swith App)        ;|
;-----------------------------------o---------------------------------o
CapsLock & Tab::Send "!{Tab}"                                        ;|
CapsLock & s::
{
    if GetKeyState("Ctrl")
        Send "^+{Tab}"
    else Send "^{Tab}"
}
;-----------------------------------o                                ;|
CapsLock & q::
{
    if GetKeyState("Ctrl")
        Send "!{F4}"
    else Send "^w"
}
;-----------------------------------o                                ;|
CapsLock & w::
{
    if GetKeyState("Ctrl")
        Send "!{F4}"
    else Send "^w"
}
;---------------------------------------------------------------------o


;=====================================================================o
;                            Hyper App Launcher                      ;|
;-----------------------------o---------------------------------------o
;               CapsLock + f  |  Win + Alt + Space (PowerToy Command Palette)   ;|
;               CapsLock + e  |  Open Explorer                       ;|
;        CapsLock + Ctrl + e  |  Open ?                              ;|
;               CapsLock + r  |  Ctrl + R (Refresh)                  ;|
;        CapsLock + Ctrl + r  |  Open VS Code                        ;|
;               CapsLock + t  |  Open Terminal                       ;|
;               CapsLock + y  |  Open ?                              ;|
;-----------------------------o---------------------------------------o
CapsLock & f::Send "#!{Space}"
;-----------------------------o                                ;|
CapsLock & e::
{
    if GetKeyState("Ctrl")
        Run "https://www.google.co.uk/"
    else Run "explorer"
}
;-----------------------------o                                ;|
CapsLock & r::
{
    if GetKeyState("Ctrl")
    {
        codeExe := EnvGet("LOCALAPPDATA") . "\Programs\Microsoft VS Code\Code.exe"
        if FileExist(codeExe)
            Run('"' . codeExe . '"')
        else
            Run "code"
    }
    else Send "^r"
}
;-----------------------------o                                ;|
CapsLock & t::Run "wt"
;---------------------------------------------------------------------o


;=====================================================================o
;                           Hyper Input Selection                    ;|
;-----------------------------------o---------------------------------o
;                     CapsLock + 1  |  Select Input Suggestion 1     ;|
;                     CapsLock + 2  |  Select Input Suggestion 2     ;|
;                     CapsLock + 3  |  Select Input Suggestion 3     ;|
;-----------------------------------o---------------------------------o
CapsLock & 1::Send "{Up}{Enter}"
; ----------------------------------o                                ;|
CapsLock & 2::Send "{Up}{Right}{Enter}"
; ----------------------------------o                                ;|
CapsLock & 3::Send "{Up}{Right}{Right}{Enter}"
;-----------------------------------o---------------------------------o


;=====================================================================o
;                              Hyper IDE                             ;|
;-----------------------------------o---------------------------------o
;                     CapsLock + /  |  Toggle Comment                ;|
;                     CapsLock + \  |  Toggle Comment                ;|
;-----------------------------------o---------------------------------o
CapsLock & /::Send "^/"                                              ;|
;-----------------------------------o                                ;|
CapsLock & \::Send "^/"                                              ;|
;-----------------------------------o---------------------------------o
;                     CapsLock + d  |  Ctrl + D (EOF)                ;|
;              CapsLock + Ctrl + d  |  Ctrl + Shift + K (Delete Line);|
;                     CapsLock + z  |  Ctrl + Z (SIGTSTP)            ;|
;              CapsLock + Ctrl + z  |  F5 (Start/Continue Debug)     ;|
;                     CapsLock + x  |  F1 (Command Palette)          ;|
;              CapsLock + Ctrl + x  |  Ctrl + F5 (Run)               ;|
;                     CapsLock + c  |  Ctrl + C (SIGINT)             ;|
;              CapsLock + Ctrl + c  |  Shift + F5 (STOP)             ;|
;-----------------------------------o---------------------------------o
CapsLock & d::
{
    if GetKeyState("Ctrl")
        Send "^+k"
    else Send "^d"
}
;-----------------------------------o
CapsLock & z::
{
    if GetKeyState("Ctrl")
        Send "{F5}"
    else Send "^z"
}
;-----------------------------------o
CapsLock & x::
{
    if GetKeyState("Ctrl")
        Send "^{F5}"
    else Send "{F1}"
}
;-----------------------------------o
CapsLock & c::
{
    if GetKeyState("Ctrl")
        Send "+{F5}"
    else Send "^c"
}
;-----------------------------------o---------------------------------o
;                     CapsLock + g  |  Ctrl + . (Code Actions)       ;|
;              CapsLock + Ctrl + g  |  Menu Key                      ;|
;-----------------------------------o---------------------------------o
CapsLock & g::
{
    if GetKeyState("Ctrl")
        Send "{AppsKey}"
    else Send "^."
}
;-----------------------------------o---------------------------------o
;                      CapsLock+ 0  |  F12 (Go to Definition)        ;|
;                CapsLock+ Ctrl+ 0  |  Alt+ F12 (Peek Definition)    ;|
;                      CapsLock+ -  |  Ctrl+Alt+ [ (Go Back)         ;|
;                CapsLock+ Ctrl+ -  |  Ctrl+Alt+ - (Fold)            ;|
;                      CapsLock+ =  |  Ctrl+Alt+ ] (Forward)         ;|
;                CapsLock+ Ctrl+ =  |  Ctrl+Alt+ = (Expand)          ;|
;-----------------------------------o---------------------------------o
CapsLock & 0::
{
    if GetKeyState("Ctrl")
        Send "!{F12}"
    else Send "{F12}"
}
;-----------------------------------o
CapsLock & -::
{
    if GetKeyState("Ctrl")
        Send "^!{[}"
    else Send "^!{-}"
}
;-----------------------------------o
CapsLock & =::
{
    if GetKeyState("Ctrl")
        Send "^!{]}"
    else Send "^!="
}
;---------------------------------------------------------------------o

;=====================================================================o
;                       Hyper Shifter for ANSI 60                    ;|
;-----------------------------------o---------------------------------o
;                     CapsLock + ;  |  ~                             ;|
;                     CapsLock + '  |  `                             ;|
;-----------------------------------o---------------------------------o
<+Esc::Send "``"
>+Esc::Send "{~}"
CapsLock & `;::Send "{~}"
CapsLock & '::Send "``"
;-----------------------------------o---------------------------------o


;=====================================================================o
; More keys beyond ANSI 60 Follows
;=====================================================================o

    ;=====================================================================o
    ;                       CapsLock Media Controller                    ;|
    ;-----------------------------------o---------------------------------o
    ;                    CapsLock + F1  |  Volume_Mute                   ;|
    ;                    CapsLock + F2  |  Volume_Down                   ;|
    ;                    CapsLock + F3  |  Volume_Up                     ;|
    ;                    CapsLock + F4  |  Media_Play_Pause              ;|
    ;                    CapsLock + F5  |  Media_Next                    ;|
    ;                    CapsLock + F6  |  Media_Stop                    ;|
    ;-----------------------------------o---------------------------------o
    CapsLock & F1::Send "{Volume_Mute}"                                  ;|
    CapsLock & F2::Send "{Volume_Down}"                                  ;|
    CapsLock & F3::Send "{Volume_Up}"                                    ;|
    CapsLock & F4::Send "{Media_Play_Pause}"                             ;|
    CapsLock & F5::Send "{Media_Next}"                                   ;|
    CapsLock & F6::Send "{Media_Stop}"                                   ;|
    ;---------------------------------------------------------------------o
