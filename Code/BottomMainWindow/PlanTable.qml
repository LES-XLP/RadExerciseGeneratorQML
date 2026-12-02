import QtQuick 2.14
import QtQuick.Controls 2.14
import QtQuick.Layouts 1.12
import QtGraphicalEffects 1.0

Rectangle {
    id: tableRoot
    color: "#f8f9fa" // 现代轻量级背景浅灰

    // 统一定义每列宽度，彻底解决表头和表体对不齐的历史难题
    // [序号, 类型, 航班号, 机型, 起飞, 目的, 出现时间, 出现地点, 出现高度, 航路, 操作]
    readonly property var columnWidths: [50, 70, 70, 60, 75, 75, 90, 130, 80, 320, 60]

    // ==================================== [ 主界面布局 ] ======================================
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 10 // 四周留白，呼吸感更强
        spacing: 0

        // ------------------ 1. 现代化表头 ------------------
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 45
            color: "#ffffff"
            radius: 6 // 顶部带点小圆角更精致

            // 挡住下方的圆角
            Rectangle {
                anchors.bottom: parent.bottom; width: parent.width; height: 6; color: "#ffffff"
            }
            // 表头底部分割线
            Rectangle {
                anchors.bottom: parent.bottom; width: parent.width; height: 1; color: "#e2e8f0"
            }

            Row {
                id: headerRow
                anchors.verticalCenter: parent.verticalCenter
                spacing: 0

                readonly property var headers: [
                    {title: "序号", role: "serial"},
                    {title: "类型", role: "type"},
                    {title: "航班号", role: "acid"},
                    {title: "机型", role: "airtype"},
                    {title: "起飞机场", role: "depAirport"},
                    {title: "目的机场", role: "arrAirport"},
                    {title: "出现时间", role: "apperaTime"},
                    {title: "出现地点", role: "appearLocation"},
                    {title: "出现高度", role: "apperaAlt"},
                    {title: "航路", role: "route"},
                    {title: "操作", role: ""}
                ]

                Repeater {
                    model: headerRow.headers
                    Rectangle {
                        width: tableRoot.columnWidths[index]
                        height: 40
                        color: "transparent"

                        Text {
                            anchors.centerIn: parent
                            text: modelData.title
                            font.pixelSize: 13
                            font.bold: true
                            color: "#4a5568" // 深灰偏蓝，比纯黑高级
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                        }
                    }
                }
            }
        } // end Header

        // ------------------ 2. 高性能 ListView 表体 ------------------
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "#ffffff"
            clip: true

            ListView {
                id: bodyListView
                anchors.fill: parent
                model: planVM.qmlTableDisplayList
                boundsBehavior: Flickable.StopAtBounds

                Connections{
                    target: planVM

                    function onQmlTableDisplayListChanged(){
                        if(bodyListView.count > 0)
                        {
                            bodyListView.positionViewAtEnd();
                        }
                    }
                }

                // 完美的滚动条美化
                ScrollBar.vertical: ScrollBar {
                    width: 8
                    policy: ScrollBar.AsNeeded
                    contentItem: Rectangle {
                        implicitWidth: 8
                        radius: 4
                        color: parent.pressed ? "#718096" : (parent.hovered ? "#a0aec0" : "#cbd5e1")
                    }
                }

                delegate: Item {
                    id: rowItem
                    width: bodyListView.width
                    height: 42

                    property bool isHovered: false

                    // 现代化整行背景色：悬浮变色 + 优雅的隔行变色
                    Rectangle {
                        anchors.fill: parent
                        color: rowItem.isHovered ? "#f0f7ff" : (index % 2 === 0 ? "#ffffff" : "#f8fafc")

                        // 淡淡的行分割线
                        Rectangle {
                            anchors.bottom: parent.bottom; width: parent.width; height: 1; color: "#f1f5f9"
                        }
                    }

                    // 整行通用的鼠标追踪，控制变色
                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        propagateComposedEvents: true
                        acceptedButtons: Qt.NoButton
                        onEntered: rowItem.isHovered = true
                        onExited: rowItem.isHovered = false
                    }

                    // 核心：使用 Row + 显式宽度，完美对齐表头
                    Row {
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 0

                        // 0. 序号
                        Rectangle {
                            width: tableRoot.columnWidths[0]; height: 40; color: "transparent"
                            Text { anchors.centerIn: parent; text: index + 1; color: "#718096"; font.pixelSize: 13 }
                        }
                        // 1. 类型 (加入漂亮的胶囊标签样式)
                        Rectangle {
                            width: tableRoot.columnWidths[1]; height: 40; color: "transparent"
                            Rectangle {
                                anchors.centerIn: parent
                                width: 54; height: 22; radius: 4
                                color: modelData.type === "ARR" ? "#fee2e2" : "#dcfce7" // 浅红 vs 浅绿
                                Text {
                                    anchors.centerIn: parent
                                    text: modelData.type
                                    font.bold: true
                                    font.pixelSize: 11
                                    color: modelData.type === "ARR" ? "#ef4444" : "#22c55e"
                                }
                            }
                        }
                        // 2. 航班号
                        Rectangle {
                            width: tableRoot.columnWidths[2]; height: 40; color: "transparent"
                            Text { anchors.centerIn: parent; text: modelData.acid; color: "#1e293b"; font.pixelSize: 13 }
                        }
                        // 3. 机型
                        Rectangle {
                            width: tableRoot.columnWidths[3]; height: 40; color: "transparent"
                            Text { anchors.centerIn: parent; text: modelData.airtype; color: "#334155"; font.pixelSize: 13 }
                        }
                        // 4. 起飞机场
                        Rectangle {
                            width: tableRoot.columnWidths[4]; height: 40; color: "transparent"
                            Text { anchors.centerIn: parent; text: modelData.depAirport; color: "#475569"; font.pixelSize: 13 }
                        }
                        // 5. 目的机场
                        Rectangle {
                            width: tableRoot.columnWidths[5]; height: 40; color: "transparent"
                            Text { anchors.centerIn: parent; text: modelData.arrAirport; color: "#475569"; font.pixelSize: 13 }
                        }
                        // 6. 出现时间
                        Rectangle {
                            width: tableRoot.columnWidths[6]; height: 40; color: "transparent"
                            Text { anchors.centerIn: parent; text: modelData.appearTime; color: "#334155"; font.pixelSize: 13 }
                        }
                        // 7. 出现地点
                        Rectangle {
                            width: tableRoot.columnWidths[7]; height: 40; color: "transparent"
                            Text { anchors.centerIn: parent; text: modelData.appearLocation; color: "#334155"; font.pixelSize: 12 }
                        }
                        // 8. 出现高度
                        Rectangle {
                            width: tableRoot.columnWidths[8]; height: 40; color: "transparent"
                            Rectangle {
                                anchors.centerIn: parent; width: 55; height: 20; radius: 3; color: "#f1f5f9"
                                Text { anchors.centerIn: parent; text: modelData.appearAlt; color: "#0f172a"; font.pixelSize: 12; font.family: "Consolas" }
                            }
                        }
                        // 9. 航路 (完美的超长省略号 + 气泡提示)
                        Rectangle {
                            id: routeCell
                            width: tableRoot.columnWidths[9]; height: 40; color: "transparent"
                            property bool showTip: false

                            Text {
                                id: routeText
                                width: parent.width - 12; anchors.centerIn: parent
                                text: modelData.route; elide: Text.ElideRight; font.pixelSize: 13; color: "#475569"
                            }
                            MouseArea {
                                anchors.fill: parent; hoverEnabled: true
                                onEntered: routeCell.showTip = true
                                onExited: routeCell.showTip = false
                            }
                            ToolTip {
                                text: modelData.route
                                visible: routeCell.showTip && routeText.truncated
                                delay: 150
                                contentItem: Text { text: modelData.route; color: "#ffffff"; font.pixelSize: 12 }
                                background: Rectangle { color: "#1e293b"; radius: 4 } // 现代化黑夜风格气泡
                            }
                        }
                        // 10. 操作按钮 (悬浮圆形红底微动效)
                        Rectangle {
                            width: tableRoot.columnWidths[10]; height: 40; color: "transparent"

                            Rectangle {
                                id: btnBg
                                anchors.centerIn: parent; width: 26; height: 26; radius: 13
                                color: deleteMouse.hovered ? "#fee2e2" : "transparent"
                                Behavior on color { ColorAnimation { duration: 150 } }

                                Text {
                                    anchors.centerIn: parent
                                    text: "✕"; font.pixelSize: 15
                                    font.bold: true
                                    color: deleteMouse.hovered ? "#ef4444" : "red"
                                }
                            }
                            MouseArea {
                                id: deleteMouse
                                anchors.fill: parent; hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: planVM.removePlan(index) // 安全删除当前行
                            }
                        }
                    } // end Row
                } // end Delegate
            } // end ListView
        } // end Table Area Body

        // ------------------ 3. 底部统计栏 ------------------
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 40
            color: "#ffffff"
            radius: 6

            // 挡住顶部的圆角
            Rectangle {
                anchors.top: parent.top; width: parent.width; height: 6; color: "#ffffff"
            }
            // 顶部分割线
            Rectangle {
                anchors.top: parent.top; width: parent.width; height: 1; color: "#e2e8f0"
            }

            Row {
                anchors.right: parent.right
                anchors.rightMargin: 20
                anchors.verticalCenter: parent.verticalCenter
                spacing: 25

                // 动态计算总数，告别死数据
                Label {
                    text: "总计划数：" + planVM.qmlTableDisplayList.length
                    color: "#475569"; font.pixelSize: 13; font.bold: true
                }
                Label {
                    text: "离港计划数：" + (function(){
                        var count = 0;
                        for(var i=0; i<planVM.qmlTableDisplayList.length; i++) { if(planVM.qmlTableDisplayList[i].type === "DEP") count++; }
                        return count;
                    })()
                    color: "#22c55e"; font.pixelSize: 13; font.bold: true
                }
                Label {
                    text: "进港计划数：" + (function(){
                        var count = 0;
                        for(var i=0; i<planVM.qmlTableDisplayList.length; i++) { if(planVM.qmlTableDisplayList[i].type === "ARR") count++; }
                        return count;
                    })()
                    color: "#ef4444"; font.pixelSize: 13; font.bold: true
                }
            }

        } // end Footer
    }
}
