import QtQuick 2.0
import QtQuick.Controls 2.12
import "../BasicSingleton"

ComboBox{
    id:selfComboBox

    // 控件核心数据属性MVVM，只用于外部绑定C++，内部仍用INDEX逻辑匹配而不是内容匹配
    property string value: ""
    // 数据源
    property alias dropData: selfComboBox.model
    // UI属性
    property int aveHeight: count < 8 ? count * 30 : 240

    Component.onCompleted: {
        updateIndex();
    }
    onValueChanged: {
        updateIndex();
    }
    onModelChanged: {
        updateIndex();
    }

    function updateIndex()
    {
        if(value === "")
        {
            currentIndex = -1
        }
        else{
            var idx = find(value)
            currentIndex = idx;
        }
    }

    displayText: currentIndex === -1 ? "" : currentText

    background:Rectangle {
        anchors.fill: parent
        radius: 4
        gradient: Gradient{
            GradientStop{color: "white"; position: 0}
            GradientStop{color: "white"; position: 1}
        }

        color: "#ececec"
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            enabled: !selfComboBox.editable
            onEntered: {
                cursorShape = Qt.PointingHandCursor
            }
            onExited: {
                cursorShape = Qt.ArrowCursor
            }
            onClicked: {
                selfComboBox.popup.open()
            }

        }
    }

    indicator: Image {
        width: 20
        height: 20
        source: "/image/Resource/image/comboBoxArrow.png"
        anchors.right: parent.right
        anchors.rightMargin: 10
        anchors.verticalCenter: parent.verticalCenter
    }


    // 默认显示内容
    contentItem: Text{
        anchors.left: parent.left
        anchors.leftMargin: 10
        anchors.right: parent.right
        anchors.rightMargin: 20
        color: "black"
        verticalAlignment: Text.AlignVCenter 
        clip: true
        text: displayText
        maximumLineCount: 15
    }


    popup: Popup{
        y:parent.height + 5
        width: parent.width
        height:selfComboBox.aveHeight
        background: Rectangle{
            anchors.fill: parent
            radius: 5
            color: "white"
            clip: true
            ListView{
                anchors.fill: parent
                anchors.topMargin: 5
                model:selfComboBox.model
                ScrollBar.vertical: ScrollBar{
                    id:fontPopScrollBar
                    anchors.right: parent.right
                    policy: ScrollBar.AsNeeded
                    anchors.rightMargin: 1
                    width: 10
                    contentItem: Rectangle{
                        visible: parent.active
                        implicitWidth: 6
                        radius: 5
                        color: "#42424b"
                    }
                }
                delegate:Rectangle{
                    anchors.left: parent.left
                    anchors.leftMargin: 5
                    width: selfComboBox.width - 10
                    height:30
                    radius: 5
                    color: "transparent"
                    Text {
                        id:dropDatatext
                        color: "black"
                        text:modelData
                        anchors.left: parent.left
                        anchors.leftMargin: 5
                        anchors.verticalCenter: parent.verticalCenter
                    }
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: {
                            parent.color = "#F5FFFA"
                            dropDatatext.color = "#6495ed"
                            cursorShape = Qt.PointingHandCursor
                        }
                        onExited: {
                            parent.color = "transparent"
                            dropDatatext.color = "black"
                            cursorShape = Qt.ArrowCursor
                        }
                        onClicked: {
                            selfComboBox.currentIndex = index
                            selfComboBox.activated(index)
                            selfComboBox.popup.close()
                        }
                    }
                }
            }
        }
    }
}

