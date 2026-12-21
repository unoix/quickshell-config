import QtQuick
import QtQuick.Shapes
import QtQuick.Effects
import Quickshell
import qs

Item {	
	id: valuer

	implicitWidth: Config.barHeight - 2
	implicitHeight: implicitWidth

	width: parent ? parent.height * 0.825  : implicitWidth
	height: width
	anchors.verticalCenter: parent.verticalCenter


	property real strokeWidth: 4
	property url iconSource
	readonly property bool hasIcon: iconSource.toString() !== ""
	required property real percentage

	Behavior on percentage {
		NumberAnimation {
			duration: 300
			easing.type: Easing.OutQuad
		}
	}
	Item {
		width: valuer.width
		height: valuer.height
		visible: valuer.hasIcon
		anchors.centerIn: parent

		Image {
			width: parent.width * 0.45
			height: parent.height * 0.45
			anchors.centerIn: parent

			id: icon
			visible: true
			source: valuer.iconSource

			sourceSize.width: width 
			sourceSize.height: height

			layer.enabled: true
			layer.effect: MultiEffect {
				brightness: 1.0
				colorization: 1.0
				colorizationColor: Colors.fg
			}
		}
/*
		MultiEffect {
			anchors.centerIn: parent
			source: icon
			colorization: 1.0
			colorizationColor: Colors.fg
		}*/
	}

	Shape {
		width: valuer.width
		height: valuer.height
		anchors.centerIn: parent
		preferredRendererType: Shape.CurveRenderer
		
		//Background
		ShapePath {
			strokeWidth: valuer.strokeWidth
			strokeColor: Qt.alpha(Colors.bg, 0.15) 
			fillColor: "transparent"

			PathAngleArc {
				centerX: valuer.width / 2 
				centerY: valuer.height / 2
				radiusX: centerX - valuer.strokeWidth
				radiusY: centerY - valuer.strokeWidth
				startAngle: 0
				sweepAngle: 360
			}
		}
		//Value
		ShapePath {
			strokeWidth: valuer.strokeWidth
//			strokeColor: Colors.fg
			fillColor: "transparent"
			capStyle: ShapePath.RoundCap

			strokeGradient: ConicalGradient {
				centerX: valuer.width / 2
                		centerY: valuer.height / 2
                		angle: 90 // Aligns the gradient start with the arc's start position (Top)

				GradientStop { position: 1.0; color: Qt.darker(Colors.fg, 1.05) } // Darker at start
				GradientStop { position: 0.5; color: Qt.darker(Colors.fg, 1.025) } // Midpoint transition
				GradientStop { position: 0.0; color: Colors.fg }                 // Lightest at end
            		}

			PathAngleArc {
				centerX: valuer.width / 2
				centerY: valuer.height / 2
				radiusX: centerX - valuer.strokeWidth
				radiusY: centerY - valuer.strokeWidth
				startAngle: 270
				sweepAngle: percentage * 360
			}
		}	
	}
}
