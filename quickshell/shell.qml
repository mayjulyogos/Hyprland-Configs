import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Mpris
import Quickshell.Hyprland
import Quickshell.Io
import QtQuick.Effects

Scope {
    // Keep track of hover state globally between the sensor and the bar
    property bool barHovered: false

    // Timer to delay hiding when the mouse leaves
    Timer {
        id: hideTimer
        interval: 250
        onTriggered: {
            if (!bar.noWindows)
                barHovered = false
        }
    }

    // 1. Invisible thin hover sensor at the very top of the screen
    PanelWindow {
        id: revealSensor
        anchors {
            top: true
            left: true
            right: true
        }
        implicitHeight: 0 // Slightly taller to ensure easy triggering
        color: "transparent"
        exclusiveZone: 0

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            acceptedButtons: Qt.NoButton // Let clicks pass through to windows below

            onEntered: {
                hideTimer.stop()
                barHovered = true
            }
            onExited: {
                hideTimer.restart()
            }
        }
    }

    // 2. The Main Quickshell Bar
    PanelWindow {
        id: bar
        anchors { 
            top: true 
            left: true
            right: true 
        }
        margins {
            top: 10
            left: 10
	        right: 10
	        // left: 15
            // right: 15
        }
	    implicitHeight: 45
        // implicitHeight:60
        color: "transparent"



        // Auto hide function
        exclusiveZone: 0

        readonly property bool noWindows:
            (Hyprland.focusedWorkspace?.toplevels.values.length ?? 0) === 0

        // Visible if there are no windows OR if either the sensor or bar is hovered
        visible: noWindows || barHovered || barMouseArea.containsMouse

        MouseArea {
            id: barMouseArea
            anchors.fill: parent
            hoverEnabled: true
            acceptedButtons: Qt.NoButton

            onEntered: {
                hideTimer.stop()
                barHovered = true
            }
            onExited: {
                hideTimer.restart()
            }
        }



        SystemClock {
            id: clock
            precision: SystemClock.Seconds
        }

        // Volume
        Poller {
            id: vol
            command: "wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf \"%d\", $2*100}'"
            interval: 100
        }

        // Brightness
        Poller {
            id: brightness
            command: "brightnessctl -m | cut -d, -f4 | tr -d '%'"
            interval: 100
        }

        // Network
        Poller {
            id: net
            command: "nmcli -t -f NAME connection show --active | head -n1"
            interval: 1000
        }

        // Media Player
        readonly property var player: Mpris.players.values.find(p => p.isPlaying) ?? Mpris.players.values[0] ?? null

        // RAM
        Poller {
            id: ram
            command: "free -b | awk '/Mem:/ {printf \"%.2f GB\", ($2-$7)/1073741824}'"
            interval: 500
        }

        // GPU
	    /*
        Poller {
            id: gpu
            command: "nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits"
            interval: 2000
        }
	    */



	// Background Color
        Rectangle {
            id: barPill
            anchors.fill: parent
            radius: height / 2
            // anchors.topMargin: 5
            // anchors.bottomMargin: 5 // Extra bottom space so the downward shadow doesn't clip
            color: Qt.alpha("#31008d", 1)
            // color: Qt.alpha("#7692FF", 1)
            // color: Qt.alpha("#A0B4CD", 1)

	        /*
            RectangularShadow {
                anchors.fill: barPill
                z: -1
                radius: barPill.radius
                blur: 12
                spread: 1
                color: "#000000"
                offset: Qt.vector2d(0, 4)
            }
	        */



            // Left Panel
            RowLayout {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.leftMargin: 10
                spacing: 10

                Workspace {}

		        // Media
                Pill {
                    icon: ""
                    // icon: ""
                    maxLabelWidth: 200
                    label: bar.player ? `${bar.player.trackArtist || "Unknown"} - ${bar.player.trackTitle || ""}` : "Nothing Playing"
                    iconColor: "#FFF1F1"
                    // iconColor: "#000000"
                    // iconColor: "#F0EFE0"
                    // iconColor: "#080616"
                }

		        // GPU
                /*
		        Pill {
                    icon: ""
                    label: gpu.value + "%"
                    iconColor: "#ceb09a"
                }
		        */
            }



            // Center
            RowLayout {
                anchors.centerIn: parent
        
                // Time and Date
		        Pill {
                    id: datePill
                    label: Qt.formatDateTime(clock.date, "hh:mm AP")
		            // label: Qt.formatDateTime(clock.date, "ddd MMM dd hh:mm AP")
                    iconColor: "#f5e2c5"
                }
            }



            // Right Panel
            RowLayout {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.rightMargin: 10
                spacing: 10

		        // Volume
                Pill {
                    icon: ""
                    label: vol.value + "%"
                    iconColor: "#FFF1F1"
                    // iconColor: "#610094"
                    // iconColor: "#EFECE3"
                    // iconColor: "#C4F7CA"
                    // iconColor: "#2F2FE4"
		            // iconColor: "#080616"
                    // iconColor: "#091540"
                    // iconColor: "#1E3B2F"
                    // iconColor: "#FFEDF3"
                }
	
		        // Brightness
                Pill {
                    icon: ""
                    label: brightness.value + "%"
                    iconColor: "#E9B3FB"
		            // iconColor: "#3F0071"
                    // iconColor: "#8FABD4"
                    // iconColor: "#D8FFC5"
                    // iconColor: "#162E93"
                    // iconColor: "#1A1953"
                    // iconColor: "#1B2CC1"
                    // iconColor: "#7F8C6A"
                    // iconColor: "#ADEED9"
                }

		        // Network
                Pill {
                    icon: ""
                    label: net.value
                    iconColor: "#6F00FF"
		            // iconColor: "#150050"
                    // iconColor: "#4A70A9"
                    // iconColor: "#92EEFF"
                    // iconColor: "#1A1953"
                    // iconColor: "#162E93"
                    // iconColor: "#7692FF"
                    // iconColor: "#C8B48A"
                    // iconColor: "#56DFCF"
                }

		        // RAM
                Pill {
                    icon: ""
                    label: ram.value
                    iconColor: "#3B0270"
		            // iconColor: "#000000"
                    // iconColor: "#000000"
                    // iconColor: "#30AFFF"
                    // iconColor: "#080616"
                    // iconColor: "#2F2FE4"
                    // iconColor: "#ABD2FA"
                    // iconColor: "#F5F0E6"
                    // iconColor: "#6BEFA2"
                }
            }
        }
    }
}
