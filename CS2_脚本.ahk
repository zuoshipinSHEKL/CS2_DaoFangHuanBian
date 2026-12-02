; ==================== 仅在 CS2 前台窗口生效 ====================
#IfWinActive ahk_exe cs2.exe

; ==================== 启动时弹出的输入框（自动执行区） ====================
; 注意：AHK v1 的自动执行区从文件顶部开始，到第一个热键标签为止。
; 所以这段代码必须放在所有热键/标签/函数之前，脚本一启动就会执行。
GoSub, ShowBindGui    ; 调用子程序显示启动弹窗
return                ; 自动执行区到此结束（防止继续落入后面的热键）

; ==================== Right 键功能 ====================
right::
    ; 显示 GUI 提示（1500毫秒后自动消失）
    ShowOSD("已触发：[F2] 开始匹配", 1500)

    ; 1. 点击图1坐标 (顶部区域)
    Click, 975, 39

    ; 缓一缓，等待游戏菜单切换响应
    Sleep, 350

    ; 2. 点击图2坐标 (右下角开始按钮)
    Click, 1543, 1031
return

; ==================== Z 键功能 ====================
z::
    ; 显示 GUI 提示（1500毫秒后自动消失）
    ShowOSD("已触发：[Z] 换边", 1500)

    ; 执行原有的按键序列
    Send, M
    Sleep, 30
    Send, 1
    Sleep, 200
    Send, 2
    Sleep, 100
    Send, 2

    KeyWait, z
return

; 取消热键窗口限制，后面的标签和函数不受影响
#If

; ==================== GUI 提示窗核心函数 ====================
ShowOSD(Text, Delay) {
    global
    Gui, OSD:Destroy

    Gui, OSD:+AlwaysOnTop +ToolWindow -Caption +LastFound
    Gui, OSD:Color, 1A1A1A
    Gui, OSD:Font, s14 cWhite Bold, Microsoft YaHei
    Gui, OSD:Add, Text, x20 y15, %Text%
    Gui, OSD:Show, xCenter y150 NoActivate

    SetTimer, HideOSD, -%Delay%
    return
}

HideOSD:
Gui, OSD:Destroy
return

; ==================== 启动弹窗子程序 ====================
ShowBindGui:
    Gui, Bind:New
    Gui, Bind:+AlwaysOnTop
    Gui, Bind:Font, s11, Microsoft YaHei
    Gui, Bind:Add, Text, x15 y12, 已复制以下命令到剪贴板，可直接粘贴到 CS2 控制台：
    Gui, Bind:Add, Edit, x15 y40 w340 h25 +0x200, bind leftarrow disconnect
    Gui, Bind:Add, Button, x135 y75 w100 h28 gBindOK, 确定
    Gui, Bind:Show, w370 h115, CS2 快捷键设置

    ; 同时把该命令放入剪贴板，方便直接粘贴到游戏控制台
    Clipboard := "bind leftarrow disconnect"
return

BindOK:
    Gui, Bind:Submit
    Gui, Bind:Destroy
return

BindGuiClose:
    Gui, Bind:Destroy
return
