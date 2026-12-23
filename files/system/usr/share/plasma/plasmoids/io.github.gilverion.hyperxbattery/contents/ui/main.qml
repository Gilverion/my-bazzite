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

    fullRepresentation: RowLayout {
        Layout.minimumWidth: implicitWidth
        spacing: Kirigami.Units.smallSpacing

        Kirigami.Icon {
            source: "audio-headphones"
            Layout.preferredWidth: Kirigami.Units.iconSizes.smallMedium
            Layout.preferredHeight: Kirigami.Units.iconSizes.smallMedium
        }
        Kirigami.Icon {
            // Breeze-Icons: battery-000 bis battery-100 in Zehnerschritten
            source: root.level < 0 ? "battery-missing"
                : "battery-" + String(Math.round(root.level / 10) * 10).padStart(3, "0")
            Layout.preferredWidth: Kirigami.Units.iconSizes.smallMedium
            Layout.preferredHeight: Kirigami.Units.iconSizes.smallMedium
        }
        PC3.Label {
            text: root.level < 0 ? "–" : root.level + " %"
            font.bold: true
            color: root.level >= 0 && root.level <= 15
                ? Kirigami.Theme.negativeTextColor : Kirigami.Theme.textColor
        }
    }
}
