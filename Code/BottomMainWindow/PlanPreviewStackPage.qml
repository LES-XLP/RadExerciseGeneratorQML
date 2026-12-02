import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Controls 2.14

// 整个大矩形背景，用于设置渐变颜色
Rectangle{
    id:rightAreaRectangle
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.margins: 15
    radius: 10
    gradient: Gradient{
        GradientStop{position:0.0; color: "#104e8b"}
        GradientStop{position:0.0629; color: "#104e8b"}
        GradientStop{position:0.0630; color: "#f5f5f5"}
        GradientStop{position:1.0; color: "#f5f5f5"}
    }

    // 计划预览标题
    Row{
        id:planTableTopBarRowA
        anchors.top: parent.top
        anchors.topMargin: 12
        anchors.left: parent.left
        anchors.leftMargin: 15
        anchors.right: parent.right
        height: 35
        spacing: 15

        Image {
            id:planPreviewImage
            width: 20
            height: 20
            source: "/image/Resource/image/exel.png"
        }
        Label{
            text: "生成计划预览"
            color: "white"
            font.pixelSize: 15
            font.bold: true
            anchors.verticalCenter: planPreviewImage.verticalCenter
        }
    }

    // 导出及删除按钮
    ExportAndDeleteAllPlanRow{
        id:planTableTopBarRowB
        anchors.top: parent.top
        anchors.topMargin: 6
        anchors.right: parent.right
        anchors.rightMargin: 10
        height: 35
        spacing: 10
    }

    // 数据表格
    PlanTable{
        id: planTableRect
        anchors.top:planTableTopBarRowA.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
    }
}
