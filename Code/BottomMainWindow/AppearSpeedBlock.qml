import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Controls 2.14
import QtGraphicalEffects 1.0
import QtQuick.Layouts 1.12
import QtQuick.Controls.Material 2.12
import "../BasicSingleton"
import "../CommonWidget"

Rectangle{
    id:speedSettingRectangle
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

        // 出现速度设置标题
        Row{
            id:speedSettingTitleRow
            width: parent.width
            height: 20
            spacing: 5
            Image {
                id:speedSettingImage
                width: 20
                height: 20
                source: "/image/Resource/image/level.png"

            }
            Label{
                text: "出现速度设置"
                color: "white"
                font.pixelSize: 15
                font.bold: true
                anchors.verticalCenter: speedSettingImage.verticalCenter
            }

            // 弹簧
            Rectangle{
                width: 50
                height: 1
                color: "transparent"
            }
        }

        // 分割线
        Rectangle{
            id:cutLine
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.rightMargin: 15
            height: 1
            color: "transparent"
        }


        Row{
            id:speedRow
            width: parent.width
            height: 25
            spacing: 80

            Label{
                id:speedLabel
                text: "出现速度"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }

            Row{
                width: parent.width
                height: 25
                spacing: 5
                TextField{
                    id:speedfield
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

                    text: planVM.appearSpeed

                    background: Rectangle{
                        implicitWidth: 60
                        implicitHeight: 25
                        color: "white"
                        radius: 4

                        border.color:speedfield.activeFocus ? "#1e90ff" : "#DCDCDC"
                        border.width: speedfield.activeFocus ? 1.5 : 1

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
                            planVM.appearSpeed = val
                        }
                        else
                        {
                            planVM.appearSpeed = 0
                        }
                    }

                }

                Label{
                    text: "KM/H"
                    color: "#363636"
                    font.pixelSize: 12
                    font.bold: true
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }





    }






}
