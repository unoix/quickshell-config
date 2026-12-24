import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Hyprland
import qs
import qs.modules

Bubble {
	id: root
	rowSpacing: 4

	Repeater {
		model: Hyprland.workspaces

		delegate: Rectangle {
			required property HyprlandWorkspace modelData
			color: "transparent"
			anchors.verticalCenter: parent.verticalCenter

			width: modelData.active ? root.height * 0.5 : root.height * 0.35
			height: width

			Image {	
				visible: false
				width: parent.width
				height: width
				anchors.centerIn: parent

				id: icon
				source: Quickshell.shellDir + "/assets/" + (modelData.active ? "workspace-active.svg" : "workspace-inactive.svg")

				sourceSize.width: width
				sourceSize.height: height

				layer.enabled: true
				layer.effect: MultiEffect {
					brightness: 1.0
					colorization: 1.0
					colorizationColor: Colors.fg
				}
			}

			Text {
				text: modelData.id
				color: Colors.fg
				anchors.centerIn: parent
				fontSizeMode: Text.Fit
				font.pixelSize: parent.width - 8
			}
		}
	}
}
