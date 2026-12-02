import QtQuick 2.0
import QtQuick.Controls 2.14
import QtQuick.Layouts 1.12
import QtGraphicalEffects 1.0
import "../CommonWidget"
import "../BasicSingleton"

Rectangle{
    id:planSettingRectangle
    height: 190
    width: parent.width
    anchors.margins: 15
    radius:10

    gradient: Gradient{
        GradientStop{position:0.0; color: "#1e90ff"}
        GradientStop{position:0.239; color: "#1e90ff"}
        GradientStop{position:0.240; color: "#f5f5f5"}
        GradientStop{position:1.0; color: "#f5f5f5"}
    }


    property bool isCreateDepPlan : false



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
            id:planSettingTitleRow
            width: parent.width
            height: 20
            spacing: 5
            Image {
                id:planSettingImage
                width: 15
                height: 15
                source: "/image/Resource/image/parameter.png"
            }
            Label{
                text: "计划参数设置"
                color: "white"
                font.pixelSize: 15
                font.bold: true
                anchors.verticalCenter: planSettingImage.verticalCenter
            }

            // 弹簧
            Rectangle{
                width: 50
                height: 1
                color: "transparent"
            }

            Image {
                id: switchDepOrArrPlanImage
                width: 20
                height: 20
                source: "/image/Resource/image/switch.png"

                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        planSettingRectangle.isCreateDepPlan = !planSettingRectangle.isCreateDepPlan
                        planVM.getIsDepOrArrPlan(planSettingRectangle.isCreateDepPlan)
                    }
                }
            }

            Label{
                text: planSettingRectangle.isCreateDepPlan ? "离港" : "进港"
                color:planSettingRectangle.isCreateDepPlan ? "#98fb98" : "#ffd700"
                renderType: Text.NativeRendering
                font.pixelSize: 12
                font.bold: true
                anchors.verticalCenter: switchDepOrArrPlanImage.verticalCenter
            }
        }

        // 分割线
        Rectangle{
            id:cutLine02
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.rightMargin: 15
            height: 1
            color: "transparent"
        }

        GridLayout{
            columns: 2
            rowSpacing: 15
            columnSpacing: 20


            // 设置计划数量
            Label{
                id:procedureLabel
                text: "计划数量"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
                height: 30
            }

            SpinBox {
                id: planNumberSpinBox
                // 数据绑定 C++ -> QML
                value: planVM.planNumber
                // 只有用户通过UI改变数值时，推送到C++，QML->C++
                onValueChanged: {
                    planVM.planNumber = value
                }

                editable: true

                contentItem: TextInput {
                    text: planNumberSpinBox.value
                    font.pixelSize: 14
                    horizontalAlignment: Qt.AlignHCenter
                    verticalAlignment: Qt.AlignVCenter
                    readOnly: !planNumberSpinBox.editable
                    validator: planNumberSpinBox.validator

                    onAccepted: {
                        planNumberSpinBox.focus = false
                    }

                    Rectangle{
                        width: planNumberSpinBox.width - 10
                        anchors.margins: -1
                        height: 2
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.bottom
                        anchors.topMargin: 5
                        color: "#1e90ff"
                        visible: planNumberSpinBox.focus

                    }
                }

                up.indicator: Rectangle {
                    x: planNumberSpinBox.mirrored ? 0 : parent.width - width
                    implicitWidth: 28
                    implicitHeight: 20
                    color: planNumberSpinBox.up.pressed ? "#d3d3d3" : "transparent"
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    anchors.rightMargin: 5
                    radius: 5

                    Image {
                        width: 18
                        height: 18
                        source: "/image/Resource/image/spinBoxUp.png"
                        anchors.right: parent.right
                        anchors.rightMargin: 5
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }

                down.indicator: Rectangle {
                    x: planNumberSpinBox.mirrored ? parent.width - width : 0
                    implicitWidth: planNumberSpinBox.up.indicator.implicitWidth
                    implicitHeight: 20

                    color: planNumberSpinBox.down.pressed ? "#d3d3d3" : "transparent"
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 5
                    radius: 5


                    Image {
                        width: 18
                        height: 18
                        source: "/image/Resource/image/spinBoxDown.png"
                        anchors.left: parent.left
                        anchors.leftMargin: 5
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }

                background: Rectangle {
                    implicitWidth: 150
                    border.color: "#EBEDEF"
                    radius: 5

                    layer.enabled: planNumberSpinBox.hovered
                    layer.effect: DropShadow {
                        id: dropShadow
                        transparentBorder: true
                        color: "#EEF2F7"
                        samples: 8
                    }
                }
            }

            // 选择使用程序
            Label{
                text: planSettingRectangle.isCreateDepPlan ? "离场程序" : "进场程序"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }
            FluComboBox{
                id:procedureCombo
                Layout.preferredHeight: 30
                Layout.preferredWidth: 150
                model: planVM.procedureList
                // 界面点击下拉框选中后调用
                onActivated: {
                    planVM.procedure = currentText
                }
            }
            Connections{
                target: planVM
                onProcedureListChanged:procedureCombo.setTextDisplayValue("")
                onProcedureChanged:procedureCombo.setTextDisplayValue(planVM.procedure)
            }

            /*
            CommonCombo{
                Layout.preferredHeight: 30
                Layout.preferredWidth: 150
                dropData: ["MADUK33L","IKUBA22","NKG11"]
                value: planVM.procedure
                onActivated: {
                    planVM.procedure = currentText
                }
            }
            */

            // 选择出现位置
            Label{
                text: "出现位置"
                color: "#363636"
                font.pixelSize: 13
                font.bold: true
            }
            FluComboBox{
                id:appearLocationCombo
                model:planVM.appearPointList
                editable: true
                textBox.text: planVM.appearLocation
                textBox.onTextEdited: {
                    planVM.appearLocation = textBox.text
                }
                onActivated: {
                    planVM.appearLocation = currentText
                }
            }
            Connections{
                target: planVM
                onAppearPointListChanged:appearLocationCombo.setTextDisplayValue("")
                onAppearLocationChanged:appearLocationCombo.setTextDisplayValue(planVM.appearLocation)
            }

            /*
            CommonCombo{
                Layout.preferredHeight: 30
                Layout.preferredWidth: 150
                dropData: ["NKG","FYG","GUABI","340123N1221212E","NKG","FYG","GUABI","340123N1221212E","NKG","FYG","GUABI","340123N1221212E"]
                value: planVM.appearLocation
                onActivated: {
                    planVM.appearLocation = currentText
                }
            }
            */
        }
    }
}


