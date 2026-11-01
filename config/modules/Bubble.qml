import QtQuick
import Quickshell
import qs

Rectangle {
	height: parent ? parent.height - 2 : Config.barHeight
	width: row.width + 8
	border: {
		color: "#ffffff"
		width: 2
	}

	radius: 6
	color: Colors.accent

	default property alias contentData: row.data

	Row {
		id: row
		anchors.centerIn: parent
		height: parent.height
		spacing: 4
	}
}
