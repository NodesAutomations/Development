#Requires AutoHotkey v2.0
#SingleInstance Force

; AHK Command           ; key   = Effect        (Description)

; ALT Keypress Implied for all below

!i::Send "{Up}"         ; i UP          (Cursor up line)
!k::Send "{Down}"       ; k DOWN        (Cursor down line)

!j::Send "{Left}"       ; j LEFT        (Cursor left one character)
!l::Send "{Right}"      ; l RIGHT       (Cursor right one character)

!h::Send "{Home}"       ; h HOME        (Cursor to beginning of line)
!;::Send "{End}"        ; ; END         (Cursor to end of line)

!u::Send "^{Home}"      ; u CTRL + HOME (Cursor to beginning of document)
!o::Send "^{End}"       ; o CTRL + END  (Cursor to end of document)

; CTRL + ALT Keypress Implied for all below

!^j::Send "^{Left}"     ; j CTRL + LEFT     (Cursor left per word)
!^l::Send "^{Right}"    ; l CTRL + RIGHT    (Cursor right per word)

; SHIFT + ALT Keypress Implied for all below

!+i::Send "+{Up}"       ; i SHIFT + UP      (Highlight per line)
!+k::Send "+{Down}"     ; k SHIFT + DOWN    (Highlight per line)

!+j::Send "+{Left}"     ; j SHIFT + LEFT    (Highlight per character)
!+l::Send "+{Right}"    ; l SHIFT + RIGHT   (Highlight per character)

!+h::Send "+{Home}"     ; h SHIFT + HOME    (Highlight to beginning of line)
!+;::Send "+{End}"      ; ; SHIFT + END     (Highlight to end of line)

!+u::Send "^+{Home}"    ; u SHIFT + CTRL + HOME (Highlight to beginning of document)
!+o::Send "^+{End}"     ; o SHIFT + CTRL + END  (Highlight to end of document)

; SHIFT + CTRL + ALT Keypress Implied for all below

!+^j::Send "+^{Left}"   ; j SHIFT + CTRL + LEFT     (Highlight per word)
!+^l::Send "+^{Right}"  ; l SHIFT + CTRL + RIGHT    (Highlight per word)

!+^i::Send "+!{Up}"     ; i SHIFT + ALT + UP    (Multiple cursor up)
!+^k::Send "+!{Down}"   ; k SHIFT + ALT + DOWN  (Multiple cursor down)

; CTRL + SHIFT Keypress Implied for all below

+^i::Send "+^{Up}"
+^k::Send "+^{Down}"

; Mouse Macro
+^#Left::Send "{BackSpace}"
+^#Right::Send "{Delete}"
