pragma Singleton

import QtQuick
import Quickshell.Io

import "./"


QtObject {
	
	id: root

	//bar
	readonly property int barHeight: 48
	readonly property int barWidth: 1920
	property int borderWidth: 0
	property int outMargin: 8

	//bordersize
	property Process hyprctl_border: Process {
		running: true

		command: ["hyprctl", "getoption", "general:bordersize", "-j"]

		stdout: StdioCollector {
			onStreamFinished: {
				var data = JSON.parse(text)
				root.borderWidth = data.int
			}
		}
	}
	//outMargi
	property Process hyprctl_margin: Process {
		running: false

		command: ["hyprctl", "getoption", "general:gaps_out", "-j"]

		stdout: StdioCollector {
			onStreamFinished: {
				var data = JSON.parse(text)
				root.outMargin = parseInt(data.css)
			}
		}
	}

//	property Process hyprctl_radius
}
