// Hybra OS login splash: the Helix logo fades and rises in on a dark ground.
import QtQuick

Rectangle {
    id: root
    color: "#05070F"
    property int stage

    Image {
        id: logo
        source: "images/logo.png"
        anchors.centerIn: parent
        anchors.verticalCenterOffset: shift
        width: 128; height: 128
        smooth: true
        opacity: 0
        property real shift: 18
        ParallelAnimation {
            running: true
            NumberAnimation { target: logo; property: "opacity"; to: 1; duration: 700; easing.type: Easing.OutCubic }
            NumberAnimation { target: logo; property: "shift"; to: 0; duration: 900; easing.type: Easing.OutCubic }
        }
    }
    Text {
        text: "Hybra OS"
        color: "#E8EEF6"
        font.pixelSize: 22
        font.family: "Inter"
        font.weight: Font.DemiBold
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: logo.bottom
        anchors.topMargin: 24
        opacity: logo.opacity * 0.9
    }
}
