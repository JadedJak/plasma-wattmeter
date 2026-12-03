import QtQuick
import org.kde.plasma.private.batterymonitor

// The power-profile and sleep-inhibition controls from Plasma's own battery
// applet. This is a private, unversioned KDE module, so main.qml loads this file
// through a Loader: if a Plasma update breaks the import, only the profile
// selector and the sleep controls disappear and the rest of the widget keeps working.
Item {
    readonly property PowerProfilesControl profiles: PowerProfilesControl {}
    readonly property InhibitionControl inhibition: InhibitionControl {}
}
