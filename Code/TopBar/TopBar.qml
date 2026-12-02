import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Controls 2.12
import QtGraphicalEffects 1.0
import "../CommonWidget"

Rectangle{
    gradient: Gradient{
        orientation: Gradient.Horizontal
        GradientStop{
            color: "#34495e"
            position: 0
        }
        GradientStop{
            color: "#34495e"
            position: 1
        }
    }

    // 窗口标题
    Item{
        id:iconAndTitle
        width: 300
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.bottom: parent.bottom

        Image {
            id: mainWindowTitleImage
            width: 20
            height: 20
            anchors.left: parent.left
            anchors.leftMargin: 15
            anchors.verticalCenter: parent.verticalCenter
            source: "/image/Resource/image/airplane.png"
        }

        Label{
            anchors.verticalCenter: mainWindowTitleImage.verticalCenter
            anchors.left: mainWindowTitleImage.right
            anchors.leftMargin: 10
            text: "进近管制练习快速生成"
            font.bold: true
            font.pointSize: 13
            color: "#f2f7fc"
        }
    }

    // 窗口控制
    Row{
        id:windowControlRow
        anchors.verticalCenter: parent.verticalCenter
        anchors.right: parent.right
        anchors.rightMargin: 10
        spacing: 15

        // 最小化
        Image {
            id: minWindowImage
            width: 18
            height: 18
            anchors.verticalCenter: parent.verticalCenter
            source: "/image/Resource/image/min.png"
            layer.enabled: false
            layer.effect:ColorOverlay{
                source: minWindowImage
                color: "cyan"
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true

                onEntered: {
                    //minWindowImage.layer.enabled = true
                    minWindowImage.opacity = 0.7
                }
                onExited: {
                    //minWindowImage.layer.enabled = false
                    minWindowImage.opacity = 1
                }
                onClicked: {
                    mainWindow.showMinimized()
                }
            }
        }

        // 最大化/还原
        Image {
            id: maxWindowImage
            width: 18
            height: 18
            anchors.verticalCenter: parent.verticalCenter
            source: "/image/Resource/image/max.png"
            layer.enabled: false
            layer.effect:ColorOverlay{
                source: maxWindowImage
                color: "cyan"
            }
            visible: false
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true

                onEntered: {
                    //maxWindowImage.layer.enabled = true
                    maxWindowImage.opacity = 0.7
                }
                onExited: {
                    //maxWindowImage.layer.enabled = false
                    maxWindowImage.opacity = 1
                }
                onClicked: {

                    if(mainWindow.windowMaximied)
                    {
                        mainWindow.showNormal()
                        mainWindow.windowMaximied = false
                    }
                    else{
                        mainWindow.showMaximized()
                        mainWindow.windowMaximied = true
                    }
                }
            }
        }

        //关闭窗口
        Image {
            id: closeWindowImage
            width: 18
            height: 18
            anchors.verticalCenter: parent.verticalCenter
            source: "/image/Resource/image/close.png"
            layer.enabled: false
            layer.effect:ColorOverlay{
                source: closeWindowImage
                color: "red"
            }

            scale: closeWindowImageMouseArea.pressed ? 0.95 : (closeWindowImageMouseArea.containsMouse ? 1.3 : 1)
            Behavior on scale{
                NumberAnimation{duration: 120}
            }



            MouseArea{
                id:closeWindowImageMouseArea
                anchors.fill: parent
                hoverEnabled: true

                onEntered: {
                    //closeWindowImage.layer.enabled = true
                    closeToolTip.visible = true
                    closeWindowImage.opacity = 0.7
                }
                onExited: {
                    //closeWindowImage.layer.enabled = false
                    closeToolTip.visible = false
                    closeWindowImage.opacity = 1
                }
                onClicked: {
                    askWindow.titleText = "关闭此窗口？"
                    askWindow.messageText = "您确定要关闭当前程序吗？"
                    askWindow.detailText = "任何未保存的更改都会丢失"
                    askWindow.confrimText = "关闭程序"
                    askWindow.actionType ="closeMainWindow"
                    askWindow.open()
                }
            }

            ToolTip{
                id: closeToolTip
                text: "关闭"
                font.pixelSize: 10
                visible: false
            }
        }
    }


}
