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

	height: Config.barHeight + 2
	width: 1920

	color: "transparent"

		
	Left {
		anchors.left: parent.left
		anchors.verticalCenter: parent.verticalCenter
		anchors.leftMargin: 6
	}

	Text { color: "white"; text: "xmx"; anchors.centerIn: parent }	

	Text { color: "white"; text: "xrx"; anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter }
		
}
