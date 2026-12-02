import QtQuick 2.0
import QtQuick.Controls 2.14
import QtQuick.Layouts 1.12
import "../CommonWidget"
import "../BasicSingleton"

Rectangle{

    anchors.margins: 15
    radius:10

    gradient: Gradient{
        GradientStop{position:0.0; color: "#1e90ff"}
        GradientStop{position:0.29999; color: "#1e90ff"}
        GradientStop{position:0.30001; color: "#f5f5f5"}
        GradientStop{position:1.0; color: "#f5f5f5"}
    }

    Column{
        anchors.left: parent.left
        anchors.leftMargin: 15
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.topMargin: 15
        anchors.bottom: parent.bottom
        spacing: 10

        // 计划参数设置标题
        Row{
            id:airportSettingTitleRow
            width: parent.width
            height: 20
            spacing: 5
            Image {
                id:airportSettingImage
                width: 15
                height: 15
                source: "/image/Resource/image/RWY.png"
            }
            Label{
                text: "机场与跑道设置"
                color: "white"
                font.pixelSize: 15
                font.bold: true
                anchors.verticalCenter: airportSettingImage.verticalCenter
            }
        }

        // 分割线

        Rectangle{
            id:cutLine01
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.rightMargin: 15
            height: 1
            color: "transparent"
        }


        GridLayout{
            columns: 2
            rowSpacing: 15
            columnSpacing: 25
            // 选择本地机场
            Label{
                id:airportLabel
                text: "选择本地机场"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
                height: 30
            }
            FluComboBox{
                id:airportCombo
                Layout.preferredHeight: 30
                Layout.preferredWidth: 120
                model: planVM.airportList
                Component.onCompleted: setTextDisplayValue("")
                onActivated: {
                    planVM.airport = currentText
                }
            }

            Connections{
                target: planVM
                onAirportListChanged:{
                    airportCombo.setTextDisplayValue("")
                }
                onAirportChanged:{
                    airportCombo.setTextDisplayValue(planVM.airport)
                }
            }

            /*
            CommonCombo{
                id:airportComboBox
                Layout.preferredHeight: 30
                Layout.preferredWidth: 120
                dropData: cppDropListForAirport
                // 数据流1：planVM.airport改变，QML的value改变，触发QML内onValueChnaged重置索引
                value:planVM.airport
                // 数据流2：QML-> C++，时间驱动，只有用户手动点击下拉才通知C++更新
                onActivated: {
                    planVM.airport = currentText
                }
            }
            */

            // 选择跑道
            Label{
                text: "练习使用跑道"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }
            FluComboBox{
                id:runwayCombo
                Layout.preferredHeight: 30
                Layout.preferredWidth: 120
                model: planVM.runwayList
                Component.onCompleted: setTextDisplayValue("")
                onActivated: {
                    planVM.runway = currentText
                }
            }
            Connections{
                target: planVM
                onRunwayListChanged:runwayCombo.setTextDisplayValue("")
                onRunwayChanged:runwayCombo.setTextDisplayValue(planVM.runway)
            }

            /*
            CommonCombo{
                id:runwayCombo
                Layout.preferredHeight: 30
                Layout.preferredWidth: 120
                dropData: cppDropListForRunway
                value:planVM.runway
                onActivated: {
                    planVM.runway = dropData[index]
                }

            }
            */
        }

        /*
        Connections{
            target: planVM
            onAirportChanged:{
                airportComboBox.value = planVM.airport
            }
            onRunwayChanged:{
                runwayCombo.value = planVM.runway
            }
        }
        */
    }
}
