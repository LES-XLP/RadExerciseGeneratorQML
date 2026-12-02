import QtQuick 2.0
import QtQuick.Controls 2.14
import "../BasicSingleton"
import QtGraphicalEffects 1.0
import "../CommonWidget"

Rectangle{
    id:levelSettingRectangle

    anchors.margins: 15
    radius:10
    gradient: Gradient{
        GradientStop{position:0.0; color: "#1e90ff"}
        GradientStop{position:0.469; color: "#1e90ff"}
        GradientStop{position:0.470; color: "#f5f5f5"}
        GradientStop{position:1.0; color: "#f5f5f5"}
    }

    Column{
        anchors.left: parent.left
        anchors.leftMargin: 15
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.topMargin: 12
        anchors.bottom: parent.bottom
        spacing: 10


        // 出现高度设置标题
        Row{
            id:levelSettingTitleRow
            width: parent.width
            height: 20
            spacing: 5
            Image {
                id:levelSettingImage
                width: 20
                height: 20
                source: "/image/Resource/image/level.png"

            }
            Label{
                text: "出现高度设置"
                color: "white"
                font.pixelSize: 15
                font.bold: true
                anchors.verticalCenter: levelSettingImage.verticalCenter
            }

            // 弹簧
            Rectangle{
                width: 30
                height: 1
                color: "transparent"
            }


            //            Image {
            //                id: switchRandomOrFixLevelImage
            //                width: 20
            //                height: 20
            //                source: "/image/Resource/image/switch.png"

            //                MouseArea{
            //                    anchors.fill: parent
            //                    hoverEnabled: true
            //                    onClicked: {
            //                        planVM.isRandomLevel = !planVM.isRandomLevel
            //                        levelFixedRow.visible = !levelFixedRow.visible
            //                        levelRandomRow.visible = !levelRandomRow.visible
            //                    }
            //                }
            //            }

            //            Label{
            //                text: planVM.isRandomLevel ? "随机" : "固定"
            //                color:planVM.isRandomLevel ? "#98fb98" : "#ffd700"
            //                font.pixelSize: 12
            //                font.bold: true
            //                anchors.verticalCenter: switchRandomOrFixLevelImage.verticalCenter
            //            }


            CommonToggleSwitch{
                id:randomLevelSwitch
                implicitWidth: 50
                implicitHeight: 28
                text: "随机"
                anchors.verticalCenter: levelSettingImage.verticalCenter
                onCheckedChanged: {
                    planVM.isRandomLevel = !planVM.isRandomLevel
                }
                activeFocusOnTab: false
            }
        }

        // 分割线
        Rectangle{
            id:cutLine04
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.rightMargin: 15
            height: 1
            color: "transparent"
        }


        Row{
            id:levelFixedRow
            width: parent.width
            height: 25
            spacing: 60
            visible: !randomLevelSwitch.checked ? true : false

            Label{
                id:fixLevelLabel
                text: "出现高度固定"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }

            Row{
                width: parent.width
                height: 25
                spacing: 5
                TextField{
                    id:fixedLevelfield
                    width: 60
                    height: 25
                    color: "black"
                    selectionColor: "#21be2b"
                    selectedTextColor: "white"

                    font.pixelSize: 13
                    font.family:"Arial"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    bottomPadding: 3
                    leftPadding: 5
                    rightPadding: 5
                    validator:RegExpValidator { regExp: /^[0-9]{0,5}$/ }

                    text: planVM.fixedLevel

                    background: Rectangle{
                        implicitWidth: 60
                        implicitHeight: 25
                        color: "white"
                        radius: 4

                        border.color:fixedLevelfield.activeFocus ? "#1e90ff" : "#DCDCDC"
                        border.width: fixedLevelfield.activeFocus ? 1.5 : 1

                        Behavior on border.color{
                            ColorAnimation {
                                duration: 200
                            }
                        }
                        Behavior on border.width{
                            NumberAnimation {
                                duration: 200
                            }
                        }
                    }

                    onTextEdited: {
                        let val = parseInt(text)
                        if(!isNaN(val))
                        {
                            planVM.fixedLevel = val
                        }
                        else
                        {
                            planVM.fixedLevel = 0
                        }
                    }

                }

                Label{
                    text: "米"
                    color: "#363636"
                    font.pixelSize: 12
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }


        Row{
            id:levelRandomRow
            width: parent.width
            height: 25
            spacing: 20
            visible: randomLevelSwitch.checked ? true : false

            Label{
                id:randomLevelLabel
                text: "出现高度随机"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }

            Row{
                id:randomLevelFiledRow
                width: parent.width
                height: 25
                spacing: 5
                TextField{
                    id:randomDownLevelTextField
                    width: 50
                    height: 25
                    color: "black"
                    selectionColor: "#21be2b"
                    selectedTextColor: "white"

                    font.family:"Arial"
                    font.pixelSize: 13
                    horizontalAlignment: Text.AlignHCenter
                    bottomPadding: 3
                    leftPadding: 5
                    rightPadding: 5
                    validator:RegExpValidator { regExp: /^[0-9]{0,5}$/ }
                    anchors.verticalCenter: parent.verticalCenter

                    text:planVM.randomDownLevel

                    background: Rectangle{
                        implicitWidth: parent.width
                        implicitHeight: 25
                        color: "white"
                        radius: 4

                        border.color:randomDownLevelTextField.activeFocus ? "#1e90ff" : "#DCDCDC"
                        border.width: randomDownLevelTextField.activeFocus ? 1.5 : 1

                        Behavior on border.color{
                            ColorAnimation {
                                duration: 200
                            }
                        }
                        Behavior on border.width{
                            NumberAnimation {
                                duration: 200
                            }
                        }

                    }


                    onTextEdited: {
                        let val = parseInt(text)
                        if(!isNaN(val))
                        {
                            planVM.randomDownLevel = val
                        }
                        else
                        {
                            planVM.randomDownLevel = 0
                        }
                    }

                }

                Label{
                    text: "-"
                    color: "#363636"
                    font.pixelSize: 13
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                }

                TextField{
                    id:randomUpLevelTextField
                    width: 50
                    height: 25
                    color: "black"
                    selectionColor: "#21be2b"
                    selectedTextColor: "white"
                    font.pixelSize: 13
                    font.family:"Arial"
                    horizontalAlignment: Text.AlignHCenter
                    bottomPadding: 3
                    leftPadding: 5
                    rightPadding: 5
                    validator:RegExpValidator { regExp: /^[0-9]{0,5}$/ }
                    anchors.verticalCenter: parent.verticalCenter

                    text: planVM.randomUpLevel

                    background: Rectangle{
                        implicitWidth: parent.width
                        implicitHeight: 25
                        color: "white"
                        radius: 4

                        border.color:randomUpLevelTextField.activeFocus ? "#1e90ff" : "#DCDCDC"
                        border.width: randomUpLevelTextField.activeFocus ? 1.5 : 1

                        Behavior on border.color{
                            ColorAnimation {
                                duration: 200
                            }
                        }
                        Behavior on border.width{
                            NumberAnimation {
                                duration: 200
                            }
                        }

                    }

                    onTextEdited: {
                        let val = parseInt(text)
                        if(!isNaN(val))
                        {
                            planVM.randomUpLevel = val
                        }
                        else
                        {
                            planVM.randomUpLevel = 0
                        }
                    }

                }

                Label{
                    text: "米"
                    color: "#363636"
                    font.pixelSize: 12
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }

    }
}

