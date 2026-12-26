import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.UPower
import qs 
import qs.modules

PanelWindow {
	id: root

	anchors {
		top: true
		left: true
		right: true
	}

	margins {
		top: 4
		left: Config.outMargin
		right: Config.outMargin
		bottom: -4
	}

	implicitHeight: Config.barHeight
	implicitWidth: 1920 - margins.left * 2

	color: "transparent"

		
	Left {
		anchors.left: parent.left
		anchors.verticalCenter: parent.verticalCenter
	}
	
	Workspaces { anchors.centerIn: parent }
	//Text { color: "white"; text: Config.outMargin; anchors.centerIn: parent }	

	Text { color: "white"; text: "xrx"; anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter }
		
}
