#Requires AutoHotkey v2.0
#SingleInstance Force
CoordMode "Mouse", "Screen"
D := 20 ; Distance (pixels) to move
J := 100 ; 'Jumps' (pixels) to move

;Addtional Script
#Include %A_ScriptDir%\HotStrings.ahk

;Suspend script:Win + scrollLock
#SuspendExempt
#ScrollLock::Suspend() ; Toggle suspend (exempt so it can also resume)
#SuspendExempt False

;Change Volume: when Cursor is on taskbar[WheelUp=VolUp,wheelDown=volDown]
#HotIf MouseIsOver("ahk_class Shell_TrayWnd")
WheelUp::Send "{Volume_Up}"
WheelDown::Send "{Volume_Down}"
MButton::Send "{Volume_Mute}"
#HotIf

MouseIsOver(WinTitle)
{
    MouseGetPos , , &Win
    return WinExist(WinTitle " ahk_id " Win)
}

;Key Remapping for Backtick,due to Ditto Clipboard Manager
~::SendText "``"

;Cursor Movement one character [ALT + i,j,k,l]
!i::Send "{Up}"
!j::Send "{Left}"
!k::Send "{Down}"
!l::Send "{Right}"

;Cursor Movement one word [ALT + SHIFT + i,j,k,l]
!+j::Send "^{Left}"
!+l::Send "^{Right}"

;Cursor Movement to Line Start/End [ALT + h,;]
!h::Send "{Home}"   ; Cursor to beginning of line
!;::Send "{End}"    ; Cursor to end of line

;Mouse Movement Normal [CTRL + i,j,k,l]
^i::MouseMove 0, -D, , "R"
^j::MouseMove -D, 0, , "R"
^k::MouseMove 0, D, , "R"
^l::MouseMove D, 0, , "R"

;Mouse Movement Fast [CTRL + SHIFT + i,j,k,l]
^+i::MouseMove 0, -J, , "R"
^+j::MouseMove -J, 0, , "R"
^+k::MouseMove 0, J, , "R"
^+l::MouseMove J, 0, , "R"

;Mouse Clicks [CTRL + U,O]
^u::SendInput "{Ctrl up}{Click left}"
^o::SendInput "{Ctrl up}{Click right}"

;Mouse Clicks [CTRL+SHIFT + U,O]
^+u::SendInput "{Ctrl down}{Click left}"
^+o::SendInput "{Ctrl down}{Click right}"

;Jump Mouse to center of the other monitor [ALT + `]
!SC029::JumpToOtherMonitor()   ; SC029 = backtick/tilde key (avoids escaping ` in v2)

JumpToOtherMonitor()
{
    count := MonitorGetCount()
    MouseGetPos &x, &y
    current := MonitorGetPrimary()          ; fallback if the cursor is somehow off every monitor
    Loop count
    {
        MonitorGet A_Index, &L, &T, &R, &B
        if (x >= L && x < R && y >= T && y < B)
        {
            current := A_Index
            break
        }
    }
    target := Mod(current, count) + 1      ; next monitor; with 2 monitors this toggles 1 <-> 2
    MonitorGet target, &L, &T, &R, &B
    MouseMove (L + R) // 2, (T + B) // 2, 0  ; instant jump
}

; Open Windows Terminal in current folder or default location
#t::
{
    if (WinGetClass("A") = "CabinetWClass") ; File Explorer window
    {
        ClipSaved := ClipboardAll()
        A_Clipboard := ""
        Send "!d"       ; Focus address bar
        Sleep 100
        Send "^c"       ; Copy current folder path
        ClipWait 1
        path := A_Clipboard
        A_Clipboard := ClipSaved

        if (path != "")
            Run 'wt.exe -d "' path '"'
        else
            Run "wt.exe"
    }
    else
    {
        Run "wt.exe"
    }
}

;Download folder
#1::Run "C:\Users\" A_UserName "\downloads"

;Repos folder
#2::Run "C:\Users\" A_UserName "\source\repos"

;ClientData folder
#3::Run "C:\Users\" A_UserName "\OneDrive - NodesAutomations\Client Data"

;Media Library
#4::Run "C:\Users\" A_UserName "\OneDrive - NodesAutomations\SYW\Media Library"

;Office Tools
#5::Run "C:\Users\" A_UserName "\source\repos\0_Office Tools"
