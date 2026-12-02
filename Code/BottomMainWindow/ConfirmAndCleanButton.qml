import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Layouts 1.12
import QtQuick.Controls 2.14
import QtQuick.Controls.Material 2.12
import "../BasicSingleton"
import "../CommonWidget"

Row{
    property bool helpStackPageOpened: false
    Rectangle{
        id:confirmButton
        width: 130
        height: 37
        radius: 4
        color: "#00cd66"

        Image {
            id: confirmButtonImage
            width: 20
            height: 20
            source: "/image/Resource/image/confirm.png"
            anchors.centerIn: confirmButton
            visible: true
        }

        Text {
            id: confirmButtonText
            text: qsTr("确认生成计划")
            anchors.centerIn: confirmButton
            color: "white"
            font.bold: true
            font.pixelSize: 14
            visible: false
        }


        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                confirmButtonText.visible = true
                confirmButtonImage.visible = false
            }
            onExited: {
                confirmButtonText.visible = false
                confirmButtonImage.visible = true
            }
            onPressed: {
                parent.scale = 0.95
            }
            onReleased: {
                parent.scale = 1
            }
            onClicked: {
                var errorMessage = planVM.submit()
                if(errorMessage !== "")
                {
                    messageTip.message('error',errorMessage)
                    return
                }
                else
                {
                    messageTip.message('success', "已成功生成" + planVM.planNumber + "个计划")
                }

            }

        }
    }
    Rectangle{
        id:cleanButton
        width: 60
        height: 37
        radius: 4
        color: "#ff6a6a"

        Image {
            id: cleanButtonImage
            width: 20
            height: 20
            source: "/image/Resource/image/clean.png"
            anchors.centerIn: cleanButton
            visible: true
        }

        Text {
            id: cleanButtonText
            text: qsTr("清空条件")
            anchors.centerIn: cleanButton
            color: "white"
            font.bold: true
            font.pixelSize: 14
            visible: false
        }

        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                cleanButtonText.visible = true
                cleanButtonImage.visible = false
            }
            onExited: {
                cleanButtonText.visible = false
                cleanButtonImage.visible = true
            }
            onPressed: {
                parent.scale = 0.95
            }
            onReleased: {
                parent.scale = 1
            }
            onClicked: {
                planVM.resetAllCondition()
            }
        }
    }


    Rectangle{
        id:helpDocumentButton
        width: 40
        height: 37
        radius: 4
        color: "#899499"

        Image {
            id:helpDocumentImage
            width: 20
            height: 20
            source: "/image/Resource/image/min.png"
            anchors.centerIn: helpDocumentButton
            visible: true
        }

        Text {
            id: helpDocumentText
            text: qsTr("指引")
            anchors.centerIn: helpDocumentButton
            color: "white"
            font.bold: true
            font.pixelSize: 14
            visible: false
        }


        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                helpDocumentText.visible = true
                helpDocumentImage.visible = false
            }
            onExited: {
                helpDocumentText.visible = false
                helpDocumentImage.visible = true
            }
            onPressed: {
                parent.scale = 0.95
            }
            onReleased: {
                parent.scale = 1
            }
            onClicked: {
                if(!helpStackPageOpened)
                {
                    stackView.push("qrc:/Code/BottomMainWindow/RadExerciseGeneratorHelpStackPage.qml")
                    helpStackPageOpened = true
                }
                else{
                    stackView.push("qrc:/Code/BottomMainWindow/PlanPreviewStackPage.qml")
                    helpStackPageOpened = false
                }
            }

        }
    }
}

