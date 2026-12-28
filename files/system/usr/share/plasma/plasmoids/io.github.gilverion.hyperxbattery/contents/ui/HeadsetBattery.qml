import QtQuick

// Headset mit kleiner Batterie zwischen den Ohrmuscheln
Canvas {
    property int level: -1
    property color lineColor: "white"
    property color levelColor: "gray"
    onLevelChanged: requestPaint()
    onLineColorChanged: requestPaint()
    onLevelColorChanged: requestPaint()

    onPaint: {
        const c = getContext("2d")
        c.reset()
        c.scale(width / 32, height / 32)

        // Bügel und Ohrmuscheln
        c.strokeStyle = lineColor
        c.fillStyle = lineColor
        c.lineWidth = 2.5
        c.beginPath()
        c.arc(16, 16, 13, Math.PI, 2 * Math.PI)
        c.stroke()
        c.fillRect(1, 15, 7, 14)
        c.fillRect(24, 15, 7, 14)

        // Batterie: Pol, Rahmen, Füllstand
        c.fillRect(13.5, 8, 5, 3)
        c.lineWidth = 1.5
        c.strokeRect(10.75, 11.75, 10.5, 18.5)
        if (level > 0) {
            const h = 16 * level / 100
            c.fillStyle = levelColor
            c.fillRect(12, 29 - h, 8, h)
        }
    }
}
