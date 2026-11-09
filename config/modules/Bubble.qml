import QtQuick
import Quickshell
import qs

Rectangle {
	height: parent ? parent.height - 2 : Config.barHeight
	width: row.width + 8
	antialiasing: true

	border {
		color: Qt.alpha( Colors.bg, 0.6 )
		width: 0.5
	}

	radius: (height / 2) - 1
	//color: Colors.accent
	gradient: Gradient {
		GradientStop { position: 1.0; color: Color.darker ( Colors.accent, 1.15 ) }
		GradientStop { position: 0.5; color: Colors.accent }
		GradientStop { position: 0.0; color: Color.lighter( Colors.accent, 1.10 ) }
	}

	default property alias contentData: row.data

	Row {
		id: row
		anchors.centerIn: parent
		height: parent.height
		spacing: 4
	}
}
