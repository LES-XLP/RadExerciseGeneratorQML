import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Controls 2.14
import QtGraphicalEffects 1.0
import QtQuick.Layouts 1.12
import QtQuick.Controls.Material 2.12
import "../CommonWidget"
import "../BottomMainWindow"

Rectangle{
    color: "#eee9e9"

    // 背景图片
    /*
    Image {
        id:mainWindowBackground
        source: "/image/Resource/image/pexels2.jpg"
        anchors.centerIn: parent
        width: parent.width
        height: parent.height
        opacity: 0.5
    }
    */

    // 左侧计划参数设置区域
    Item{
        id:leftRectangle
        width:250
        anchors.top: parent.top
        anchors.topMargin: 15
        anchors.left: parent.left
        anchors.leftMargin: 15
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 15

        Column{
            anchors.fill:parent
            spacing: 18

            // 机场跑道设置外部矩形
            AirportAndRwyBlock{
                id:airportAndRwyRect
                height: 145
                width: parent.width
            }

            // 计划参数设置
            PlanParameterBlock{
                id:planSettingRectangle
                height: 190
                width: parent.width
            }

            // 出现时间参数设置
            AppearTimeBlock{
                id:timeSettingRectangle
                height: 130
                width: parent.width
            }

            // 出现高度设置
            AppearLevelBlock{
                id:levelSettingRectangle
                height: 90
                width: parent.width
            }

            // 出现速度设置
            AppearSpeedBlock{
                id:speedSettingRectangle
                height: 90
                width: parent.width
            }

            // 确认及重置按钮
            ConfirmAndCleanButton{
                id:buttonRow
                width: parent.width
                height: 35
                spacing: 10
            }
        }
    }


    // 右侧计划预览区域
    Item{
        anchors.left: leftRectangle.right
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.top: parent.top

        StackView{
            id:stackView
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            clip: true
            initialItem:"qrc:/Code/BottomMainWindow/PlanPreviewStackPage.qml"
        }
    }
}

