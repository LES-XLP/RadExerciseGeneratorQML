import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Controls 2.12
import QtGraphicalEffects 1.0
import "./Code"
import "./Code/TopBar"
import "./Code/BottomMainWindow"
import "./Code/CommonWidget"

RadExerciseGeneratorMainWindow {
    id:mainWindow
    visible: true
    width: 1400
    height: 850

    property bool windowMaximied: false
    property var normalGeometry: Qt.rect(x, y, width, height)

    // 顶部栏
    TopBar{
        id:topRectangle
        height: 45
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
    }

    // 下方主界面
    BottomMainWindow{
        anchors.top: topRectangle.bottom
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
    }

    // 独立于布局外的统一询问弹窗也放在主界面同一级别
    CommonAskWindow{
        id:askWindow
    }

    // 独立于布局外的统一提示弹窗也放在主界面同一级别
    Message{
        id:messageTip
        parent: Overlay.overlay
    }
}
