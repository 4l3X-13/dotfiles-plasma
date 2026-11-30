import QtQuick 2.5
import QtQuick.Window 2.2

Rectangle {
    id: root
    color: "#000000"
    anchors.fill: parent

    AnimatedImage {
        id: face
        source: "images/red.gif"
        anchors.fill: parent
        fillMode: Image.PreserveAspectFit
        smooth: true
        mipmap: true
        cache: false
    }
}
