import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Controls 2.14
import QtGraphicalEffects 1.0
import QtQuick.Layouts 1.12
import QtQuick.Controls.Material 2.12
import "../BasicSingleton"
// 数字选择弹窗
Popup {
    modal: true
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    background: Rectangle {
        color: "#ffffff"
        border.color: "#cccccc"
        radius: 5
    }

    Column {
        anchors.fill: parent
        anchors.margins: 1
        spacing: 8

        Row{
            width: parent.width - 10
            anchors.horizontalCenter: parent.horizontalCenter
            height: 20
            spacing:30

            Text{
                text: "时"
                font.pixelSize: 13
                font.bold: true
            }

            Text{
                text: "分"
                font.pixelSize: 13
                font.bold: true
            }

            Text{
                text: "秒"
                font.pixelSize: 13
                font.bold: true
            }
        }



        Rectangle{
            anchors.horizontalCenter: parent.horizontalCenter
            width:  parent.width - 40
            height: 150
            color: "transparent"

            Row{
                anchors.centerIn: parent
                spacing: 5

                Tumbler{
                    id:hourTumbler
                    model: 24
                    height: 150
                    width: 30

                    delegate:Text {
                        text: modelData.toString().padStart(2,'0')
                        color: Tumbler.tumbler.currentIndex == index ? "#1976D2" : "#666666"
                        font.pixelSize: Tumbler.tumbler.currentIndex == index ? 14 : 11
                        font.bold: Tumbler.tumbler.currentIndex == index ? true : false
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        opacity: 1.0 - Math.abs(Tumbler.displacement) / (Tumbler.tumbler.visibleItemCount / 2)
                    }

                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        propagateComposedEvents: true

                        onWheel: {
                            if(wheel.angleDelta.y > 0)
                            {
                                hourTumbler.currentIndex = Math.max(hourTumbler.currentIndex - 1, 0)
                            }
                            else{
                                hourTumbler.currentIndex = Math.min(hourTumbler.currentIndex + 1, hourTumbler.count - 1)
                            }
                        }

                    }
                }

                Text {
                    text:":"
                    font.pixelSize: 12
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#333333"
                }

                Tumbler{
                    id:minuteTumbler
                    model: 60
                    height: 150
                    width: 30
                    delegate:Text {
                        text: modelData.toString().padStart(2,'0')
                        color: Tumbler.tumbler.currentIndex == index ? "#1976D2" : "#666666"
                        font.pixelSize: Tumbler.tumbler.currentIndex == index ? 14 : 11
                        font.bold: Tumbler.tumbler.currentIndex == index ? true : false
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        opacity: 1.0 - Math.abs(Tumbler.displacement) / (Tumbler.tumbler.visibleItemCount / 2)
                    }


                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        propagateComposedEvents: true

                        onWheel: {
                            if(wheel.angleDelta.y > 0)
                            {
                                minuteTumbler.currentIndex = Math.max(minuteTumbler.currentIndex - 1, 0)
                            }
                            else{
                                minuteTumbler.currentIndex = Math.min(minuteTumbler.currentIndex + 1, minuteTumbler.count - 1)
                            }
                        }
                    }
                }

                Text {
                    text:":"
                    font.pixelSize: 12
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#333333"
                }

                Tumbler{
                    id:secondTumbler
                    model: 60
                    height: 150
                    width: 30
                    delegate:Text {
                        text: modelData.toString().padStart(2,'0')
                        color: Tumbler.tumbler.currentIndex == index ? "#1976D2" : "#666666"
                        font.pixelSize: Tumbler.tumbler.currentIndex == index ? 14 : 11
                        font.bold: Tumbler.tumbler.currentIndex == index ? true : false
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        opacity: 1.0 - Math.abs(Tumbler.displacement) / (Tumbler.tumbler.visibleItemCount / 2)
                    }


                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        propagateComposedEvents: true

                        onWheel: {
                            if(wheel.angleDelta.y > 0)
                            {
                                secondTumbler.currentIndex = Math.max(secondTumbler.currentIndex - 1, 0)
                            }
                            else{
                                secondTumbler.currentIndex = Math.min(secondTumbler.currentIndex + 1, secondTumbler.count - 1)
                            }
                        }
                    }
                }
            }

        }

        Rectangle{
            anchors.horizontalCenter: parent.horizontalCenter
            width: 130
            height: 25

            Row{
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 10

                Rectangle{
                    id:confirmTimeSelectedButton
                    width: 120
                    height: 25
                    color: "#1976D2"
                    radius: 5


                    Image {
                        width: 15
                        height: 15
                        source: "/image/Resource/image/confirm.png"
                        anchors.centerIn: confirmTimeSelectedButton
                        visible: true
                    }

                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true

                        onClicked: {
                            planVM.appearTime = hourTumbler.currentIndex.toString().padStart(2,'0')
                                    + minuteTumbler.currentIndex.toString().padStart(2,'0')
                                    + secondTumbler.currentIndex.toString().padStart(2,'0')
                            numberPopup.close()
                        }
                    }
                }

                /*
                Rectangle{
                    id:cancelTimeSelectedButton
                    width: 50
                    height: 25
                    color: "#1976D2"
                    radius: 5

                    Image {
                        width: 15
                        height: 15
                        source: "/image/Resource/image/delete.png"
                        anchors.centerIn: cancelTimeSelectedButton
                        visible: true
                    }

                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true

                        onClicked: {
                            numberPopup.close()
                        }
                    }
                }*/
            }

        }
    }
}
