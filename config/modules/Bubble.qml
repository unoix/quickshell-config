import QtQuick
import Quickshell
import qs

Rectangle {
	id: root 

	height: parent ? parent.height : Config.barHeight
	width: Math.max(row.width + (height * 0.25),height)
	antialiasing: true

	property real rowSpacing: 6

	border {
		color: Color.lighter( Colors.accent, 1 )
		width: 2
	}

	Behavior on width {
		NumberAnimation {
			duration: 300
			easing.type: Easing.OutQuad
		}
	}

	radius: height/2
	color: Color.transparent ( Colors.bg, 0.9 )
	gradient: Gradient {
		GradientStop { position: 1.0; color: Color.darker ( root.color, 1.5 ) }
		GradientStop { position: 0.5; color: root.color }
		GradientStop { position: 0.0; color: Color.lighter ( root.color, 1.25 ) }
	}

	default property alias contentData: row.data

	Row {
		id: row
		anchors.centerIn: parent
		height: parent.height
		spacing: rowSpacing
	}
}
