#Requires AutoHotkey v2.0

; ========== 配置定义 ==========
global 横向拖动设置 := {
    y: 575,
    left: 853,
    right: 1153,
    duration: 1000
}

global 重玩 := {
    x: 1764,
    y: 148
}
r::Click(重玩.x, 重玩.y)
; ========== 向左拖动 ==========
; 触发方式：热键或函数调用
LeftDrag() {
    global 横向拖动设置
    
    ; 从 left 拖到 right，也就是向左拖
    ; 注意：left 是起点（853），right 是终点（1153），所以是从左往右拖
    ; 如果你想向左拖，应该反过来：从 right 拖到 left
    
    ; 执行拖拽
    MouseClickDrag "Left", 横向拖动设置.left, 横向拖动设置.y, 横向拖动设置.right, 横向拖动设置.y, 横向拖动设置.duration
    
    ; 可选：加一个 ToolTip 反馈
    ToolTip("← 向左拖动完成")
    SetTimer(() => ToolTip(), -1000)  ; 1秒后清除
}

; ========== 向右拖动 ==========
RightDrag() {
    global 横向拖动设置
    
    ; 从 right 拖到 left，也就是向右拖
    MouseClickDrag "Left", 横向拖动设置.right, 横向拖动设置.y, 横向拖动设置.left, 横向拖动设置.y, 横向拖动设置.duration
    
    ToolTip("→ 向右拖动完成")
    SetTimer(() => ToolTip(), -1000)
}
Left::LeftDrag()      ; 按左箭头执行向左拖拽
Right::RightDrag()     ; 按右箭头执行向右拖拽

; 这是chrome的快捷键,如果你的是别的浏览器,或许应该修改它
; 按向上箭头键，发送 Ctrl+PageUp
Up::Send("{Blind}^{PgUp}")
; 按向上箭头键，发送 Ctrl+PageUp
Down::Send("{Blind}^{PgDn}")

窗口:={left:786,right:1217,top:214,bottom:979}

主菜单:=[
{name:"继续",xrate:0.515081,yrate:0.465359,x:0,y:0,按键:"Space",页面自动切换:2}]

首页:=[{name:"商店",xrate:0.194896,yrate:0.793464,x:0,y:0,按键:"q",页面自动切换:4}
,{name:"挑战",xrate:0.4942,yrate:0.788235,x:0,y:0,按键:"w",页面自动切换:6}
,{name:"睡觉/桥洞",xrate:0.795824,yrate:0.788235,x:0,y:0,按键:"e",页面自动切换:-1}
,{name:"探索",xrate:0.194896,yrate:0.871895,x:0,y:0,按键:"a",页面自动切换:-1}
,{name:"前进",xrate:0.4942,yrate:0.871895,x:0,y:0,按键:"s",页面自动切换:-1}
,{name:"伙伴",xrate:0.795824,yrate:0.871895,x:0,y:0,按键:"d",页面自动切换:5}
,{name:"制作",xrate:0.194896,yrate:0.95817,x:0,y:0,按键:"z",页面自动切换:3}
,{name:"特性",xrate:0.4942,yrate:0.95817,x:0,y:0,按键:"x",页面自动切换:-1}
,{name:"进食",xrate:0.795824,yrate:0.95817,x:0,y:0,按键:"c",页面自动切换:3}]

制进:=[{name:"p1",xrate:0.49652,yrate:0.154248,x:0,y:0,按键:"1",页面自动切换:-1}
,{name:"p2",xrate:0.49652,yrate:0.330719,x:0,y:0,按键:"q",页面自动切换:-1}
,{name:"p3",xrate:0.49652,yrate:0.518954,x:0,y:0,按键:"a",页面自动切换:-1}
,{name:"p4",xrate:0.49652,yrate:0.70719,x:0,y:0,按键:"z",页面自动切换:-1}
,{name:"esc",xrate:0.49652,yrate:0.943791,x:0,y:0,按键:"Space",页面自动切换:2}]

商店:=[{name:"b1",xrate:0.366589,yrate:0.261438,x:0,y:0,按键:"1",页面自动切换:-1}
,{name:"b2",xrate:0.366589,yrate:0.449673,x:0,y:0,按键:"q",页面自动切换:-1}
,{name:"b3",xrate:0.366589,yrate:0.640523,x:0,y:0,按键:"a",页面自动切换:-1}
,{name:"b4",xrate:0.366589,yrate:0.815686,x:0,y:0,按键:"z",页面自动切换:-1}
,{name:"s1",xrate:0.635731,yrate:0.261438,x:0,y:0,按键:"2",页面自动切换:-1}
,{name:"s2",xrate:0.635731,yrate:0.449673,x:0,y:0,按键:"w",页面自动切换:-1}
,{name:"s3",xrate:0.635731,yrate:0.640523,x:0,y:0,按键:"s",页面自动切换:-1}
,{name:"s4",xrate:0.635731,yrate:0.858824,x:0,y:0,按键:"x",页面自动切换:-1}
,{name:"esc",xrate:0.49652,yrate:0.939869,x:0,y:0,按键:"Space",页面自动切换:2}]

面板b:=[{name:"p1",xrate:-1.82367,yrate:-0.279739,x:0,y:0,按键:"0",页面自动切换:-1}
,{name:"p2",xrate:-1.82367,yrate:-0.279739,x:0,y:0,按键:"0",页面自动切换:-1}
,{name:"p3",xrate:-1.82367,yrate:-0.279739,x:0,y:0,按键:"0",页面自动切换:-1}
,{name:"p4",xrate:-1.82367,yrate:-0.279739,x:0,y:0,按键:"0",页面自动切换:-1}
,{name:"p5",xrate:-1.82367,yrate:-0.279739,x:0,y:0,按键:"0",页面自动切换:-1}
,{name:"p6",xrate:-1.82367,yrate:-0.279739,x:0,y:0,按键:"0",页面自动切换:-1}
,{name:"p7",xrate:-1.82367,yrate:-0.279739,x:0,y:0,按键:"0",页面自动切换:-1}
,{name:"p8",xrate:-1.82367,yrate:-0.279739,x:0,y:0,按键:"0",页面自动切换:-1}]


战斗:=[{name:"开枪",xrate:0.953596,yrate:0.979085,x:0,y:0,按键:"c",页面自动切换:-1}
,{name:"逃跑",xrate:0.283063,yrate:1.11765,x:0,y:0,按键:"d",页面自动切换:-1}
,{name:"攻击",xrate:0.283063,yrate:0.913725,x:0,y:0,按键:"a",页面自动切换:-1}
,{name:"切换状态",xrate:0.49652,yrate:0.839216,x:0,y:0,按键:"w",页面自动切换:-1}]

; 将相对位置（0~1）还原为绝对坐标
RestorePos(item, window) {
    width := window.right - window.left
    height := window.bottom - window.top
    x := window.left + Round(width * item.xrate)
    y := window.top + Round(height * item.yrate)
    return {x: x, y: y}
}

; 批量还原整个数组
RestoreArray(arr, window) {
    for index, item in arr {
        pos := RestorePos(item, window)
        ; 直接修改原对象的属性
        item.x := pos.x
        item.y := pos.y
        ; xrate 和 yrate 保持不变，不需要动
    }
    ; 不需要 return，因为 arr 已经被直接修改了
}
RestoreArray(主菜单,窗口)
RestoreArray(首页,窗口)
RestoreArray(制进,窗口)
RestoreArray(商店,窗口)
RestoreArray(面板b,窗口)
RestoreArray(战斗,窗口)

index_of_页面:=1
页面数组:=[主菜单,首页,制进,商店,面板b,战斗]

CoordMode("ToolTip", "Screen")  ; 设置 ToolTip 使用屏幕坐标（Screen 是默认值，可以省略） ; 将 ToolTip 的坐标模式设为屏幕


; 2. 定义 change_mode（它调用了 ClickAndChange，但 ClickAndChange 在后面定义也没关系）
change_mode(new_page) {
    global index_of_页面, 页面数组
    UnregisterPageHotkeys(index_of_页面)
    index_of_页面 := new_page
    RegisterPageHotkeys(index_of_页面)
    ToolTip "切换到页面: " new_page
    SetTimer () => ToolTip(), -1000
}

; 3. 定义 ClickAndChange（它调用了 change_mode，但 change_mode 已经定义了）
ClickAndChange(x, y, pageSwitch, *) {
    Click(x, y)
    if (pageSwitch > -1) {
        change_mode(pageSwitch)  ; 可以调用，因为 change_mode 已经定义了
    }
}

; 4. 定义 RegisterPageHotkeys（它调用了 ClickAndChange）
RegisterPageHotkeys(pageIndex) {
    global 页面数组
    for item in 页面数组[pageIndex] {
        action := ClickAndChange.Bind(item.x, item.y, item.页面自动切换)
        Hotkey item.按键, action
    }
}

; 5. 定义 UnregisterPageHotkeys
UnregisterPageHotkeys(pageIndex) {
    global 页面数组
    for item in 页面数组[pageIndex] {
        try Hotkey item.hotkey
    }
}
RegisterPageHotkeys(index_of_页面)

^1::{
    change_mode(1)
}  ; Ctrl+1 切换到页面 1 主菜单
^2::{
    change_mode(2)
}  ; Ctrl+2 切换到页面 2 首页
^3::{
    change_mode(3)
}  ; Ctrl+3 切换到页面 3 制进
^4::{
    change_mode(4)
}  ; Ctrl+4 切换到页面 4 商店
^5::{
    change_mode(5)
}  ; Ctrl+5 切换到页面 5 面板
^6::{
    change_mode(6)
}  ; Ctrl+6 切换到页面 6 战斗
^7::{
    change_mode(7)
}  ; Ctrl+7 切换到页面 7 未完待续......
^8::{
    change_mode(8)
}  ; Ctrl+8 切换到页面 8
^9::{
    change_mode(9)
}  ; Ctrl+9 切换到页面 9