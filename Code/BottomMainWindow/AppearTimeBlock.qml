import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Controls 2.14
import QtGraphicalEffects 1.0
import QtQuick.Layouts 1.12
import QtQuick.Controls.Material 2.12
import "../BasicSingleton"
import "../CommonWidget"

Rectangle{
    id:timeSettingRectangle
    height: 130
    width: parent.width
    anchors.margins: 15
    radius:10

    gradient: Gradient{
        GradientStop{position:0.0; color: "#1e90ff"}
        GradientStop{position:0.329; color: "#1e90ff"}
        GradientStop{position:0.330; color: "#f5f5f5"}
        GradientStop{position:1.0; color: "#f5f5f5"}
    }


    Connections{
        target: planVM
        onAppearTimeChanged:{
            if(planVM.appearTime === "000000" || planVM.appearTime === "")
            {
                hourComboBox.currentIndex = 0
                minuteComboBox.currentIndex = 0
                secondComboBox.currentIndex = 0
            }
        }
    }

    Column{
        anchors.left: parent.left
        anchors.leftMargin: 15
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.topMargin: 12
        anchors.bottom: parent.bottom
        spacing: 10

        // 出现时间设置标题
        Row{
            id:timeSettingTitleRow
            width: parent.width
            height: 20
            spacing: 5
            Image {
                id:timeSettingImage
                width: 18
                height: 18
                source: "/image/Resource/image/time.png"
            }
            Label{
                text: "出现时间设置"
                color: "white"
                font.pixelSize: 15
                font.bold: true
                anchors.verticalCenter: timeSettingImage.verticalCenter
            }

            // 弹簧
            Rectangle{
                width: 30
                height: 1
                color: "transparent"
            }

            /*
            Image {
                id: switchRandomOrFixTimeImage
                width: 20
                height: 20
                source: "/image/Resource/image/switch.png"

                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        planVM.isRandomTime = !planVM.isRandomTime
                        timeFixRow.visible = !timeFixRow.visible
                        timeRandomRow.visible = !timeRandomRow.visible
                    }
                }
            }

            Label{
                text: planVM.isRandomTime ? "随机" : "固定"
                color:planVM.isRandomTime ? "#98fb98" : "#ffd700"
                renderType: Text.NativeRendering
                font.pixelSize: 12
                font.bold: true
                anchors.verticalCenter: switchRandomOrFixTimeImage.verticalCenter
            }
            */

            CommonToggleSwitch{
                id:randomTimeSwitch
                implicitWidth: 50
                implicitHeight: 28
                text: "随机"
                anchors.verticalCenter: timeSettingImage.verticalCenter
                onCheckedChanged: {
                    planVM.isRandomTime = !planVM.isRandomTime
                }
                activeFocusOnTab: false
            }

        }

        // 分割线
        Rectangle{
            id:cutLine03
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.rightMargin: 15
            height: 1
            color: "transparent"
        }

        // 首架出现时间
        Row{
            id:timeSettingRow
            width: parent.width
            height: 30
            spacing: 30

            Label{
                text: "首架出现时间"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
                anchors.verticalCenter: timeChooseRectangle.verticalCenter
            }

            // 时间选择点击按钮
            Rectangle {
                id: timeChooseRectangle
                width: 110
                height: 30
                border.color: "#cccccc"
                border.width:1
                radius: 15
                property string selectedTime: {
                    return planVM.appearTime.substring(0,2) + " : "
                            + planVM.appearTime.substring(2,4) + " : "
                            + planVM.appearTime.substring(4,6);
                }

                Image {
                    id:clockImage
                    source: "/image/Resource/image/clock.png"
                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    width: 15
                    height:15
                }

                Label {
                    id: rectText
                    text:timeChooseRectangle.selectedTime
                    font.family: "Inter"
                    font.pixelSize: 12

                    font.letterSpacing: 0.5
                    font.bold: true
                    anchors.left:clockImage.right
                    anchors.leftMargin: 5
                    anchors.verticalCenter: parent.verticalCenter
                    color: "black"
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        timeChooseRectangle.color = "#e0e0e0"
                    }
                    onExited: {
                        timeChooseRectangle.color = "white"
                    }

                    onClicked: {
                        numberPopup.open()
                    }
                }
            }


            Popup {

                id: numberPopup
                x:timeChooseRectangle.x + (timeChooseRectangle.width - width) / 2
                y:timeSettingRow.height + 5
                width: 200
                height: 120

                modal: true
                focus: true
                closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

                background: Rectangle {
                    color: "#ffffff"
                    border.color: "#cccccc"
                    radius: 5
                }

                Column {
                    anchors.fill: parent
                    anchors.margins: 1
                    spacing: 15

                    Rectangle{
                        anchors.horizontalCenter: parent.horizontalCenter
                        width:  parent.width - 10
                        height: 50
                        color: "transparent"

                        Row{
                            anchors.fill: parent
                            spacing: 15

                            Column{
                                width: parent.width / 3 - 10
                                spacing: 5
                                Text{
                                    text: "时"
                                    font.pixelSize: 13
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }

                                FluComboBox{
                                    id:hourComboBox
                                    height: 30
                                    width: 50
                                    model:gen24HourModel()
                                    function gen24HourModel(){
                                        var arr = []
                                        for(var i = 0; i < 24; i++)
                                        {
                                            arr.push(i.toString().padStart(2,'0'))
                                        }
                                        return arr
                                    }

                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }


                            Column{
                                width: parent.width / 3 - 10
                                spacing: 5
                                Text{
                                    text: "分"
                                    font.pixelSize: 13
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                                FluComboBox{
                                    id:minuteComboBox
                                    height: 30
                                    width: 50
                                    model:gen60MinModel()
                                    function gen60MinModel(){
                                        var arr = []
                                        for(var i = 0; i < 60; i++)
                                        {
                                            arr.push(i.toString().padStart(2,'0'))
                                        }
                                        return arr
                                    }
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }

                            Column{
                                width: parent.width / 3 - 10
                                spacing: 5
                                Text{
                                    text: "秒"
                                    font.pixelSize: 13
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                                FluComboBox{
                                    id:secondComboBox
                                    height: 30
                                    width: 50
                                    model:gen60SecModel()
                                    function gen60SecModel(){
                                        var arr = []
                                        for(var i = 0; i < 60; i++)
                                        {
                                            arr.push(i.toString().padStart(2,'0'))
                                        }
                                        return arr
                                    }
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }
                        }
                    }

                    Rectangle{
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: parent.width - 10
                        height: 25

                        Row{
                            anchors.horizontalCenter: parent.horizontalCenter
                            spacing: 10

                            Rectangle{
                                id:confirmTimeSelectedButton
                                width: 85
                                height: 25
                                radius: 5

                                color: confirmTimeSelectedButtonMouseArea.containsMouse ? "#1976D2" : "#1976D2"
                                scale: confirmTimeSelectedButtonMouseArea.containsMouse ? 1.05 : 1

                                Behavior on color{
                                    ColorAnimation{duration: 120}
                                }
                                Behavior on scale{
                                    NumberAnimation{duration: 120}
                                }

                                Image {
                                    width: 15
                                    height: 15
                                    source: "/image/Resource/image/confirm.png"
                                    anchors.centerIn: confirmTimeSelectedButton
                                    visible: true
                                }

                                MouseArea{
                                    id:confirmTimeSelectedButtonMouseArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor

                                    onClicked: {
                                        let hh = hourComboBox.currentText.toString().padStart(2,'0')
                                        let mm = minuteComboBox.currentText.toString().padStart(2,'0')
                                        let ss = secondComboBox.currentIndex.toString().padStart(2,'0')


                                        planVM.appearTime = hh + mm + ss
                                        numberPopup.close()
                                    }
                                }
                            }


                            Rectangle{
                                id:cancelTimeSelectedButton
                                width: 85
                                height: 25
                                radius: 5


                                color: cancelTimeSelectedButtonMouseArea.containsMouse ? "#dc143c" : "#bebebe"
                                scale: cancelTimeSelectedButtonMouseArea.pressed ? 0.95 : (cancelTimeSelectedButtonMouseArea.containsMouse ? 1.05 : 1)

                                Behavior on color{
                                    ColorAnimation{duration: 120}
                                }
                                Behavior on scale{
                                    NumberAnimation{duration: 120}
                                }

                                Image {
                                    width: 15
                                    height: 15
                                    source: "/image/Resource/image/delete.png"
                                    anchors.centerIn: cancelTimeSelectedButton
                                    visible: true
                                }

                                MouseArea{
                                    id:cancelTimeSelectedButtonMouseArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor

                                    onClicked: {
                                        hourComboBox.currentIndex = 0
                                        minuteComboBox.currentIndex = 0
                                        secondComboBox.currentIndex = 0
                                        //numberPopup.close()
                                    }
                                }
                            }
                        }

                    }
                }
            }

            /*
            CommonTimePicker{
                id: numberPopup
                x:100
                y:parent.height + 5
                width: 135
                height: 235
            }
            */
        }

        // 固定间隔出现
        Row{
            id:timeFixRow
            width: parent.width
            height: 30
            spacing: 2
            visible: !randomTimeSwitch.checked ? true : false
            property bool minuteEditing: false
            property bool secondEditing: false

            Label{
                text: "后续固定间隔"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }

            Rectangle {
                id:fixedSpanMinInputRect
                width: 20
                height: 20
                radius: 5
                color: "#f5f5f5"

                TextInput {
                    id: fixedSpanMinInput
                    anchors.fill: parent
                    verticalAlignment: TextInput.AlignVCenter
                    horizontalAlignment: TextInput.AlignHCenter
                    font.pixelSize: 12
                    font.weight: Font.DemiBold
                    font.family: "Inter, Segoe UI, sans-serif"
                    color: "#1a2634"
                    activeFocusOnTab: true

                    // 初始值显示C++的初始值以及后续C++同步改变
                    text: planVM.fixedSpanMinute.toString()
                    onTextEdited: {
                        let val = parseInt(text)
                        if(!isNaN(val))
                        {
                            planVM.fixedSpanMinute = val
                        }
                        else
                        {
                            planVM.fixedSpanMinute = 0
                        }
                    }

                    validator: IntValidator{bottom: 0;top: 99}

                    Rectangle{
                        anchors.bottom: parent.bottom
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: 1.6
                        color: "#1e90ff"
                    }
                }
            }

            Label{
                text: "分"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
                anchors.leftMargin: 2
            }

            Rectangle {
                id:fixedSpanSecInputRect
                width: 20
                height: 20
                radius: 5
                color: "#f5f5f5"

                TextInput {
                    id: fixedSpanSecInput
                    anchors.fill: parent
                    verticalAlignment: TextInput.AlignVCenter
                    horizontalAlignment: TextInput.AlignHCenter
                    font.pixelSize: 12
                    font.weight: Font.DemiBold
                    font.family: "Inter, Segoe UI, sans-serif"
                    color: "#1a2634"
                    activeFocusOnTab: true

                    // 初始值显示C++的初始值以及后续C++同步改变
                    text: planVM.fixedSpanSecond.toString()
                    onTextEdited: {
                        let val = parseInt(text)
                        if(!isNaN(val))
                        {
                            planVM.fixedSpanSecond = val
                        }
                        else
                        {
                            planVM.fixedSpanSecond = 0
                        }
                    }

                    validator: IntValidator{bottom: 0;top: 99}

                    Rectangle{
                        anchors.bottom: parent.bottom
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: 1.6
                        color: "#1e90ff"
                    }
                }
            }

            Label{
                text: "秒出现一架"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }
        }



        // 随机间隔出现
        Row{
            id:timeRandomRow
            width: parent.width
            height: 30
            spacing: 2
            visible: randomTimeSwitch.checked ? true : false
            property bool minuteEditing1: false
            property bool minuteEditing2: false

            Label{
                text: "后续随机间隔"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }

            Rectangle {
                id:randomSpanDownMinInputRect
                width: 20
                height: 20
                radius: 5
                color: "#f5f5f5"

                TextInput {
                    id: randomSpanDownMinInput
                    anchors.fill: parent
                    verticalAlignment: TextInput.AlignVCenter
                    horizontalAlignment: TextInput.AlignHCenter
                    font.pixelSize: 12
                    font.weight: Font.DemiBold
                    font.family: "Inter, Segoe UI, sans-serif"
                    color: "#1a2634"
                    activeFocusOnTab: true

                    // 初始值显示C++的初始值以及后续C++同步改变
                    text: planVM.randomSpanDownMinute.toString()
                    onTextEdited: {
                        let val = parseInt(text)
                        if(!isNaN(val))
                        {
                            planVM.randomSpanDownMinute = val
                        }
                        else
                        {
                            planVM.randomSpanDownMinute = 0
                        }
                    }

                    validator: IntValidator{bottom: 0;top: 99}

                    Rectangle{
                        anchors.bottom: parent.bottom
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: 1.6
                        color: "#1e90ff"
                    }
                }
            }

            Label{
                text: "到"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }

            Rectangle {
                id:randomSpanUpMinInputRect
                width: 20
                height: 20
                radius: 5
                color: "#f5f5f5"

                TextInput {
                    id: randomSpanUpMinInput
                    anchors.fill: parent
                    verticalAlignment: TextInput.AlignVCenter
                    horizontalAlignment: TextInput.AlignHCenter
                    font.pixelSize: 12
                    font.weight: Font.DemiBold
                    font.family: "Inter, Segoe UI, sans-serif"
                    color: "#1a2634"
                    activeFocusOnTab: true

                    // 初始值显示C++的初始值以及后续C++同步改变
                    text: planVM.randomSpanUpMinute.toString()
                    onTextEdited: {
                        let val = parseInt(text)
                        if(!isNaN(val))
                        {
                            planVM.randomSpanUpMinute = val
                        }
                        else
                        {
                            planVM.randomSpanUpMinute = 0
                        }
                    }

                    validator: IntValidator{bottom: 0;top: 99}

                    Rectangle{
                        anchors.bottom: parent.bottom
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: 1.6
                        color: "#1e90ff"
                    }
                }
            }

            Label{
                text: "分钟出现一架"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }
        }
    }
}
