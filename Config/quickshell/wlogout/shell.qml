// ============================================================
// Wlogout shell — power menu with 6 actions
// Each button has a keybind shortcut shown in parentheses.
// ============================================================

import QtQuick
import Quickshell

ShellRoot {
  WLogout {
    ActionButton {
      command: "loginctl lock-session"
      keybind: Qt.Key_K
      text: "Lock"
      icon: "lock"
    }

    ActionButton {
      command: "uwsm stop"
      keybind: Qt.Key_E
      text: "Logout"
      icon: "logout"
    }

    ActionButton {
      command: "systemctl suspend"
      keybind: Qt.Key_U
      text: "Suspend"
      icon: "suspend"
    }

    ActionButton {
      command: "systemctl hibernate"
      keybind: Qt.Key_H
      text: "Hibernate"
      icon: "hibernate"
    }

    ActionButton {
      command: "systemctl poweroff"
      keybind: Qt.Key_S
      text: "Shutdown"
      icon: "shutdown"
    }

    ActionButton {
      command: "systemctl reboot"
      keybind: Qt.Key_R
      text: "Reboot"
      icon: "reboot"
    }
  }
}
