import QtQuick
import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Io
import qs.modules


Valuer {
	id: root
	property int current: 0
	property int max: 1515
	
	readonly property real norm: max > 2 ? Math.max(0, current - 2) / (max - 2) : 0

    	percentage: Math.pow(norm, 0.25)
    //	percentage: max > 0 ? (current / max) : 0

    	readonly property string devicePath: "/sys/class/backlight/intel_backlight"

	FileView {
        	id: currentBrightnessFile
        	path: root.devicePath + "/brightness"
        	onLoaded: root.current = parseInt(text().trim())
    	}

    	FileView {
        	path: root.devicePath + "/max_brightness"
		onLoaded: root.max = parseInt(text().trim())
    	}

    	Process {
        	command: ["udevadm", "monitor", "--subsystem-match=backlight"]
       		running: true

        	stdout: SplitParser {
            		onRead: {
                	currentBrightnessFile.reload()
            		}
        	}
    	}

	iconSource: {
		const p = percentage * 100
        	if (p < 15)  return Quickshell.configDir + "/assets/brightness-0.svg"
        	if (p < 60) return Quickshell.configDir + "/assets/brightness-1.svg"
		return Quickshell.configDir + "/assets/brightness-2.svg"
    }
}
