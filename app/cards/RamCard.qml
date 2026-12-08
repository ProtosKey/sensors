import QtQuick
import "../components"

Card {
    id: ramCard

    property var ram: ({})

    visible: ramCard.ram.total !== undefined

    Line {
        iconPath: Theme.iconRam
        label: "RAM"
        value: Theme.num(ramCard.ram.used) + " / " + Theme.num(ramCard.ram.total) + " MiB"
    }
    Bar {
        fraction: Theme.ratio(ramCard.ram.used, ramCard.ram.total)
    }
}
