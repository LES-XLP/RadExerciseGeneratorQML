import QtQuick 2.0
import "../CommonWidget"

Row{
    Rectangle{
        id:exportButton
        width: 100
        height: 30
        radius: 4
        color: "#00cd66"

        Image {
            id:exportButtonImage
            width: 20
            height: 20
            source: "/image/Resource/image/export.png"
            anchors.centerIn: exportButton
            visible: true
        }

        Text {
            id: exportButtonText
            text: qsTr("导出生成练习")
            anchors.centerIn: exportButton
            color: "white"
            font.bold: true
            font.pixelSize: 14
            visible: false
        }


        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                exportButtonText.visible = true
                exportButtonImage.visible = false
            }
            onExited: {
                exportButtonText.visible = false
                exportButtonImage.visible = true
            }
            onPressed: {
                parent.scale = 0.95
            }
            onReleased: {
                parent.scale = 1
            }

        }
    }

    Rectangle{
        id:deleteAllPlanButton
        width: 100
        height: 31
        radius: 4
        color: "#ff6a6a"

        Image {
            id: deleteAllPlanImage
            width: 20
            height: 20
            source: "/image/Resource/image/delete.png"
            anchors.centerIn: deleteAllPlanButton
            visible: true
        }

        Text {
            id: deleteAllPlanText
            text: qsTr("清除所有计划")
            anchors.centerIn: deleteAllPlanButton
            color: "white"
            font.bold: true
            font.pixelSize: 14
            visible: false
        }

        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                deleteAllPlanText.visible = true
                deleteAllPlanImage.visible = false
            }
            onExited: {
                deleteAllPlanText.visible = false
                deleteAllPlanImage.visible = true
            }
            onPressed: {
                parent.scale = 0.95
            }
            onReleased: {
                parent.scale = 1
            }
            onClicked: {
                askWindow.titleText = "删除所有计划？"
                askWindow.messageText = "您确定要删除列表中所有计划？"
                askWindow.detailText = "删除后无法找回"
                askWindow.confrimText = "删除计划"
                askWindow.actionType ="cleanAllPlans"
                askWindow.open()
            }

        }
    }
}





