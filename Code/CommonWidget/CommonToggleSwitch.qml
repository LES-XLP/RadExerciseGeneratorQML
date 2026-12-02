import QtQuick 2.14
import QtQuick.Controls 2.14
import QtQuick.Layouts 1.14

Button {
    id: control

    // --- 自定义属性 ---
    property bool disabled: false
    property string contentDescription: ""
    property real textSpacing: 6
    property bool textRight: true

    property color disableColor: "#E9E9E9"
    property color checkColor: "#98fb98"
    property color hoverColor: "#F0F0F0"
    property color normalColor: "#FDFDFD"

    property color borderNormalColor: "#8D8D8D"
    property color borderCheckColor: "#8D8D8D"
    property color borderDisableColor: "#C8C8C8"

    property color dotNormalColor: "#5D5D5D"
    property color dotCheckColor: "#FFFFFF"
    property color dotDisableColor: "#969696"

    property color textColor: enabled ? "#000000" : "#A1A1A1"

    // --- 逻辑控制 ---
    enabled: !disabled
    focusPolicy: Qt.TabFocus
    checkable: true // 开启自带的 checkable 属性


    // --- 样式实现 ---
    background: Item {
        implicitHeight: 18
        implicitWidth: 36
    }

    contentItem: RowLayout {
        spacing: control.textSpacing
        layoutDirection: control.textRight ? Qt.LeftToRight : Qt.RightToLeft

        // 开关轨道 (Track)
        Rectangle {
            id: control_background
            implicitWidth: 36
            implicitHeight: 18
            radius: height / 2

            // 模拟原 FluFocusRectangle 的焦点框
            border.width: control.visualFocus ? 2 : 1
            border.color: {
                if(!enabled) return borderDisableColor
                if(checked) return borderCheckColor
                return borderNormalColor
            }

            color: {
                if(!enabled) return disableColor
                if(checked) return checkColor
                if(hovered) return hoverColor
                return normalColor
            }

            // 滑块点 (Thumb/Dot)
            Rectangle {
                id: dot
                width: parent.height // 保持正圆
                height: parent.height
                radius: height / 2
                enabled: false


                // 这里的 x 坐标计算：
                // 选中时在最右侧 (parent.width - width)，未选中时在最左侧 (0)
                x: control.checked ? (parent.width - width) : 0

                // 模拟原代码的缩放效果
                scale: {
                    if(control.pressed) return 0.5
                    return (control.hovered && control.enabled) ? 0.7 : 0.6
                }

                color: {
                    if(!control.enabled) return dotDisableColor
                    if(control.checked) return dotCheckColor
                    return dotNormalColor
                }

                // 动画效果
                Behavior on scale {
                    NumberAnimation { duration: 167; easing.type: Easing.OutCubic }
                }

                Behavior on x {
                    NumberAnimation { duration: 167; easing.type: Easing.OutCubic }
                }
            }
        }

        // 文本部分
        Text {
            id: btn_text
            text: control.text
            font.pixelSize: 12
            font.bold: true
            Layout.alignment: Qt.AlignVCenter
            visible: text !== ""
            color: "white"
            verticalAlignment: Text.AlignVCenter
        }
    }
}
