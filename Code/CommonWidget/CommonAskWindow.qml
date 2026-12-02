import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import QtGraphicalEffects 1.12

// 窗口关闭询问对话框
Popup {
    id:root
    modal: true // 模态模式,会自动显示遮盖层
    focus: true
    closePolicy: Popup.NoAutoClose

    x:(parent.width - width) / 2
    y:(parent.height - height) / 2

    signal accepted

    property string titleText: "操作确认"
    property string messageText: "您确定要执行此操作吗？"
    property string detailText: ""
    property string confrimText: "确认"
    property string actionType: ""


    onAccepted: {
        if(actionType === "cleanAllPlans"){
            planVM.removeAllPlans()
        }
        else if(actionType === "closeMainWindow"){
            Qt.quit()
        }
    }

    // 主卡片容器
    Rectangle {
        id: card
        width: 350
        height: 210
        anchors.centerIn: parent
        radius: 24
        color: "#FFFFFF"


        // 现代精致阴影（使用 DropShadow 滤镜）
        layer.enabled: true
        layer.effect: DropShadow {
            transparentBorder: true
            horizontalOffset: 0
            verticalOffset: 8
            radius: 24
            samples: 32
            color: "#1A000000"
            spread: 0.12
        }

        // 卡片内容布局
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 25
            spacing: 20

            // 头部：图标 + 标题
            RowLayout {
                spacing: 12
                Layout.fillWidth: true

                // 自定义图标 (圆形背景 + 问号)
                Rectangle {
                    width: 30
                    height: 30
                    radius: width / 2
                    color: "#dc143c"
                    Layout.preferredWidth: 30
                    Layout.preferredHeight: 30

                    Text {
                        anchors.centerIn: parent
                        text: "?"
                        font {
                            family: "system-ui, Segoe UI, Helvetica Neue, sans-serif"
                            pixelSize: 15
                            weight: Font.Medium
                        }
                        color: "white"
                        opacity: 0.85
                    }
                }

                Text {
                    text: root.titleText
                    font {
                        pixelSize: 20
                        weight: Font.DemiBold
                        family: "system-ui, -apple-system, Segoe UI, Roboto, sans-serif"
                    }
                    color: "#0F172A"
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                }
            }

            // 提示文字区域
            ColumnLayout {
                spacing: 6
                Layout.topMargin: 4
                Layout.fillWidth: true

                Text {
                    text: root.messageText
                    font {
                        pixelSize: 16
                        weight: Font.Medium
                        family: "system-ui, sans-serif"
                    }
                    color: "#1E293B"
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }

                Text {
                    text: root.detailText
                    font {
                        pixelSize: 12
                        family: "system-ui, sans-serif"
                    }
                    color: "#5B6E8C"
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                    lineHeight: 1.4
                }
            }

            // 按钮组（右对齐）
            RowLayout {
                spacing: 14
                Layout.alignment: Qt.AlignRight

                // 取消按钮
                Button {
                    id: cancelBtn
                    text: "取消"
                    flat: false
                    hoverEnabled: true

                    background: Rectangle {
                        radius: 60
                        color: cancelBtn.hovered ? "#E6EDF4" : "#F1F5F9"
                        Behavior on color { ColorAnimation { duration: 120 } }
                    }

                    contentItem: Text {
                        text: cancelBtn.text
                        font {
                            pixelSize: 14
                            weight: Font.Medium
                            family: "system-ui, sans-serif"
                        }
                        color: "#1E293B"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    implicitWidth: 80
                    implicitHeight: 35
                    onClicked: {
                        root.close()
                    }

                }

                // 确认关闭按钮
                Button {
                    id: closeBtn
                    text: root.confrimText
                    hoverEnabled: true

                    background: Rectangle {
                        radius: 60
                        color: closeBtn.hovered ? "#dc143c" : "#104e8b"
                        Behavior on color { ColorAnimation { duration: 120 } }
                    }

                    contentItem: Text {
                        text: closeBtn.text
                        font {
                            pixelSize: 14
                            weight: Font.Medium
                            family: "system-ui, sans-serif"
                        }
                        color: "#FFFFFF"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    implicitWidth: 90
                    implicitHeight: 35
                    onClicked:{
                        root.accepted()
                        root.close()
                    }
                }
            }
        }
    }

}
