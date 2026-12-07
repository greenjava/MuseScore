/*
 * SPDX-License-Identifier: GPL-3.0-only
 * MuseScore-Studio-CLA-applies
 *
 * MuseScore Studio
 * Music Composition & Notation
 *
 * Copyright (C) 2026 MuseScore Limited and others
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 3 as
 * published by the Free Software Foundation.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */
import QtQuick

import Muse.Ui
import Muse.UiComponents

BaseSection {
    id: root

    title: qsTrc("preferences", "MCP server")

    property alias isMcpServerEnabled: mcpServerToggle.checked

    signal mcpServerEnabledChangeRequested(bool enabled)

    ToggleButton {
        id: mcpServerToggle
        width: parent.width

        text: qsTrc("preferences", "Enable MCP server")

        navigation.name: "McpServerToggle"
        navigation.panel: root.navigation
        navigation.row: 0

        onToggled: {
            root.mcpServerEnabledChangeRequested(!checked)
        }
    }

    StyledTextLabel {
        width: parent.width

        text: qsTrc("preferences",
                    "Allow AI assistants and other MCP clients to connect to MuseScore Studio at http://127.0.0.1:2212/mcp. " +
                    "Restart MuseScore Studio to apply this change.")

        horizontalAlignment: Qt.AlignLeft
        wrapMode: Text.WordWrap
    }
}
