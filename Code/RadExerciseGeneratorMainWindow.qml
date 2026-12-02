import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Controls 2.12

Window {
    // 设置无边框属性
    flags:Qt.FramelessWindowHint | Qt.Window | Qt.WindowSystemMenuHint |
          Qt.WindowMaximizeButtonHint | Qt.WindowMinimizeButtonHint

    Component.onCompleted: {
        var screen = Qt.application.screens[0]
        var screenWidth = screen.width
        var screenHeight = screen.height

        mainWindow.x = (screenWidth - width) / 2
        mainWindow.y = (screenHeight - height) / 2
    }


    //最外层的MouseArea会对布局中设置的MouseArea进行覆盖导致设置的鼠标事件无效
    MouseArea{
        anchors.fill: parent
        property point clickPosition: "0, 0"
        onPressed: {
            clickPosition = Qt.point(mouse.x, mouse.y)
        }
        onPositionChanged: {
            let delta = Qt.point(mouse.x - clickPosition.x, mouse.y - clickPosition.y)
            mainWindow.x += delta.x
            mainWindow.y += delta.y
        }
        /*
        onClicked: {
            Basic.blankAreaClicked()
        }
        */
    }
}
