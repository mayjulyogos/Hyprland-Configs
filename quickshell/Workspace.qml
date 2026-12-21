import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

Rectangle {
    implicitWidth: row.implicitWidth + 35
    implicitHeight: 30
    radius: height / 2
    color: "#7692FF"
    // color: "#ABD2FA"
    // color: "#F0CDAF"
    // color: '#50aa64'
    // color: '#6061B6'

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 10

        Repeater {
            model: 9

            Rectangle {
                readonly property int wsId: index + 1
                readonly property var ws: Hyprland.workspaces.values.find(w => w.id === wsId)
                readonly property bool isActive: Hyprland.focusedWorkspace?.id === wsId
                readonly property bool isOccupied: (ws?.toplevels?.values?.length ?? 0) > 0

                implicitWidth: isActive ? 11 : 6
                implicitHeight: implicitWidth
                radius: width / 2
                
                color: isActive ? "transparent" : (isOccupied ? "#92EEFF" : "#D8FFC5")
                // color: isActive ? "transparent" : (isOccupied ? "#5478FF" : "#F0EFE0")
                // color: isActive ? "transparent" : (isOccupied ? "#1B2CC1" : "#7692FF")
	    	    // color: isActive ? "transparent" : (isOccupied ? '#8af6b0' : '#00105B')
                border.width: isActive ? 2 : 0
                border.color: '#ffffff'

                Behavior on implicitWidth {
                    NumberAnimation {
                        duration: 150
                        easing.type: Easing.OutCubic
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: Hyprland.dispatch(`workspace ${wsId}`)
                }
            }
        }
    }
}
