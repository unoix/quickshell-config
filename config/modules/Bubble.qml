import QtQuick
import Quickshell
import qs

Rectangle {
	height: parent ? parent.height - 4 : Config.barHeight
	width: row.width + (height * 0.25)
	antialiasing: true

	property real rowSpacing: 6

	border {
		color: Color.lighter( Colors.accent, 1.7 )
		width: 2
	}

	Behavior on width {
		NumberAnimation {
			duration: 300
			easing.type: Easing.OutQuad
		}
	}

	radius: height/2
	//color: Colors.accent
	gradient: Gradient {
		GradientStop { position: 1.0; color: Color.darker ( Colors.accent, 1.35 ) }
		GradientStop { position: 0.5; color: Colors.accent }
		GradientStop { position: 0.0; color: Color.lighter( Colors.accent, 1.1 ) }
	}

	default property alias contentData: row.data

	Row {
		id: row
		anchors.centerIn: parent
		height: parent.height
		spacing: rowSpacing
	}
}
