import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PC3
import org.kde.plasma.plasma5support as P5Support
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root
    property int level: -1
    preferredRepresentation: fullRepresentation
    toolTipMainText: "HyperX Cloud III S"
    toolTipSubText: level < 0 ? "Nicht verbunden" : level + " %"

    P5Support.DataSource {
        engine: "executable"
        connectedSources: ["/usr/bin/hyperx-battery --once"]
        interval: 60000
        onNewData: (source, data) => {
            const m = data.stdout.match(/(\d+) %/)
            root.level = m ? Number(m[1]) : -1
        }
    }

    // Farben wie die LED am Headset: grün ab 60 %, gelb ab 20 %, sonst rot
    readonly property color levelColor: level < 0 ? Kirigami.Theme.disabledTextColor
        : level >= 60 ? Kirigami.Theme.positiveTextColor
        : level >= 20 ? Kirigami.Theme.neutralTextColor
        : Kirigami.Theme.negativeTextColor

    fullRepresentation: RowLayout {
        Layout.minimumWidth: implicitWidth
        spacing: Kirigami.Units.smallSpacing

        HeadsetBattery {
            level: root.level
            lineColor: Kirigami.Theme.textColor
            levelColor: root.levelColor
            Layout.preferredWidth: Kirigami.Units.iconSizes.smallMedium
            Layout.preferredHeight: Kirigami.Units.iconSizes.smallMedium
        }
        PC3.Label {
            text: ":"
            color: root.levelColor
            font.bold: true
        }
        PC3.Label {
            text: root.level < 0 ? "–" : root.level + " %"
            font.bold: true
            color: root.levelColor
        }
    }
}
