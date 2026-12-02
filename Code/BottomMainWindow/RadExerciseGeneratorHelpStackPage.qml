import QtQuick 2.14
import QtQuick.Window 2.14
import QtQuick.Controls 2.14
import QtWebEngine 1.8

// 整个大矩形背景，用于设置渐变颜色
Rectangle{
    id:helpRectangle
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.margins: 15
    radius: 10

    WebEngineView{
        anchors.fill: parent
        url:"qrc:/html/Resource/html/help.html"
    }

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
}
