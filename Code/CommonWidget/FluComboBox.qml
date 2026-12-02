import QtQuick 2.14
import QtQuick.Controls 2.14
import QtQuick.Templates 2.14 as T
import QtGraphicalEffects 1.14

T.ComboBox {
    id: control

    // --- 信号与属性定义 ---
    property bool disabled: false
    property string value: ""

    // 颜色配置（固定为 Fluent 浅色模式，去依赖）
    readonly property color clrNormal: "#FEFEFE"
    readonly property color clrHover: "#FBFBFB"
    readonly property color clrDisable: "#FCFCFC"
    readonly property color clrBorder: "#DFDFDF"
    readonly property color clrPrimary: "#0078d4"
    readonly property color clrText: "#1B1B1B"

    property alias textBox: text_field

    // --- 尺寸计算 (完全复刻源码公式) ---
    /*
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)
    */


    function setTextDisplayValue(val)
    {
        if(val)
        {
            value = val
        }
        else
        {
            value = ""
        }

        if(editable) // 可编辑模式下同步显示输入内容
        {
            editText = value
            return
        }

        if(value === "")
        {
            currentIndex = -1
        }
        else
        {
            currentIndex = find(value)
        }
    }

    implicitHeight: 30
    implicitWidth: 150

    font.pixelSize: 13
    font.family:"Arial"

    /*
    leftPadding: padding + (!indicator || !indicator.visible ? 0 : indicator.width + spacing)
    rightPadding: padding + (!indicator || !indicator.visible ? 0 : indicator.width + spacing)
    */
    enabled: !disabled
    focusPolicy: Qt.TabFocus

    // --- 1. 列表项适配 (内联 FluItemDelegate 逻辑) ---
    delegate: ItemDelegate {
        id: itemDelegate
        width: control.width - 10
        x: 2
        height: 32
        text: control.textRole ? (Array.isArray(control.model) ? modelData[control.textRole] : model[control.textRole]) : modelData
        font: control.font

        ToolTip{
            visible: itemDelegate.hovered && itemDelegate.text.length > 15
            delay:500

            contentItem: Text{
                text: itemDelegate.text
                wrapMode: Text.WrapAnywhere
            }

            background: Rectangle{
                implicitWidth: contentItem.implicitWidth
                implicitHeight: contentItem.implicitHeight - 12
                border.color: "#E0E0E0"
                border.width: 1
                color: "#FFFFFF"
                radius: 4

            }
        }

        contentItem: Text {
            text: itemDelegate.text
            font: itemDelegate.font
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        background: Rectangle {
            color: itemDelegate.hovered ? "#f3f3f3" : "transparent"
            radius: 4
            // 每一个 Delegate 里的蓝色指示条（Fluent 灵魂细节）
            Rectangle {
                width: 3; height: 16; radius: 1.5
                color: control.clrPrimary
                visible: control.currentIndex === index
                anchors.left: parent.left
                anchors.leftMargin: 2
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    // --- 2. 右侧箭头 (内联 FluIcon 逻辑) ---
    indicator: Image {
        x: control.width - width - control.padding
        y: (control.availableHeight - height) / 2
        width: 12
        height: 12
        source: "/image/Resource/image/comboBoxArrow.png"
        anchors.right: parent.right
        anchors.rightMargin: 10
        anchors.verticalCenter: parent.verticalCenter
        opacity: control.enabled ? 1 : 0.3

        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                pop.open()
            }
        }
    }



    // --- 3. 文本输入区 (内联 FluTextBoxBackground 逻辑) ---
    contentItem: T.TextField {
        id: text_field
        leftPadding: 10
        rightPadding:indicator.width + 15
        topPadding: 6 - control.padding
        bottomPadding: 6 - control.padding

        renderType: Text.QtRendering
        selectionColor: Qt.rgba(0, 120/255, 212/255, 0.3)
        selectedTextColor: color
        text: control.editable ? control.editText : control.displayText
        enabled: control.editable
        autoScroll: control.editable
        font: control.font
        readOnly: control.down
        color: control.enabled ? control.clrText : "#a0a0a0"

        selectByMouse: true
        verticalAlignment: Text.AlignVCenter
        clip: true
        onTextEdited: {
            var upper = text.toUpperCase()
            if(text !== upper)
            {
                var pos = cursorPosition
                text = upper
                cursorPosition = pos
            }
        }

        Text{
            id:textForTooLong
            anchors.fill: parent
            anchors.leftMargin: parent.leftPadding
            anchors.rightMargin: parent.rightPadding - 5
            text: parent.text
            font: parent.font
            color: parent.color
            verticalAlignment: Text.AlignVCenter
            z:100

            elide: Text.ElideRight
            visible: !control.editable

            Rectangle{
                anchors.fill: parent
                anchors.margins: 2
                z: -1
            }
        }

        background: Item {
            // 底部动态高亮条（代替 FluTextBoxBackground）
            Rectangle {
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 0
                anchors.horizontalCenter: parent.horizontalCenter
                height: (text_field.activeFocus && control.editable) ? 2 : 0
                width: parent.width - 2
                color: text_field.activeFocus ? control.clrPrimary : "#DFDFDF"
                // 仅在非下拉状态显示下划线，保持 UI 简洁
                visible: !control.down

                Behavior on height { NumberAnimation { duration: 150 } }
            }
        }
    }

    // --- 4. 整体外框背景 (内联 FluFocusRectangle 逻辑) ---
    background: Rectangle {
        implicitWidth: 140
        implicitHeight: 32
        radius: 4
        border.color: control.clrBorder

        border.width: 1

        color: !control.enabled ? clrDisable : (control.hovered ? clrHover : clrNormal)

        // 键盘导航焦点框（外扩 2 像素）
        Rectangle {
            anchors.fill: parent
            anchors.margins: -3
            radius: 5
            border.color: control.clrPrimary
            border.width: 2
            visible: control.visualFocus && !control.editable
            color: "transparent"
        }
    }

    // --- 5. 下拉弹出窗口 (内联 FluShadow 逻辑) ---
    popup: T.Popup {
        id:pop
        y: control.height + 3
        width: control.width
        implicitHeight: Math.min(contentItem.contentHeight + 10, 200)
        padding: 4
        modal: true

        enter: Transition {
            NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 83 }
        }
        exit: Transition {
            NumberAnimation { property: "opacity"; from: 1; to: 0; duration: 83 }
        }

        background: Item {
            Rectangle {
                id: popupRect
                anchors.fill: parent
                radius: 6
                color: "white"
                border.color: "#DFDFDF"
            }
            // 阴影复刻
            DropShadow {
                anchors.fill: popupRect
                radius: 8
                samples: 17
                color: "#25000000"
                source: popupRect
            }
        }

        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: control.delegateModel
            currentIndex: control.highlightedIndex
            highlightMoveDuration: 0
            boundsMovement: Flickable.StopAtBounds
            ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }
        }
    }
}
