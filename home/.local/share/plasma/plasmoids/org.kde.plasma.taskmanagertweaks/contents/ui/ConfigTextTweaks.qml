/*
    SPDX-FileCopyrightText: 2014 Eike Hein <hein@kde.org>
    SPDX-FileCopyrightText: 2015 Kai Uwe Broulik <kde@privat.broulik.de>
    SPDX-FileCopyrightText: 2022 Antonio Orefice <kokoko3k@gmail.com>

    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick 2.5
import QtQuick.Controls 2.5
import QtQuick.Dialogs 1.1
import QtQuick.Layouts 1.0

import org.kde.plasma.plasmoid 2.0
import org.kde.plasma.core 2.0 as PlasmaCore
import org.kde.plasma.components 2.0 as PlasmaComponents
import org.kde.kquickcontrolsaddons 2.0
import org.kde.kconfig 1.0 // for KAuthorized
import org.kde.kirigami 2.5 as Kirigami

import org.kde.private.desktopcontainment.desktop 0.1 as Desktop
import org.kde.private.desktopcontainment.folder 0.1 as Folder

Item {
    id: configShadows

    property alias cfg_ttext_shadow_offset_x: ttext_shadow_offset_x.value
    property alias cfg_ttext_shadow_offset_y: ttext_shadow_offset_y.value
    property alias cfg_ttext_shadow_radius: ttext_shadow_radius.value
    property alias cfg_ttext_shadow_samples: ttext_shadow_samples.value
    property alias cfg_ttext_shadow_spread: ttext_shadow_spread.value
    property alias cfg_ttext_shadow_opacity: ttext_shadow_opacity.value
    property alias cfg_ttext_shadow_outline_power: ttext_shadow_outline_power.value
    property alias cfg_ttext_shadow_color: ttext_shadow_color.color


    Kirigami.FormLayout {
        //anchors.horizontalCenter: parent.horizontalCenter

        SpinBox {
            id: ttext_shadow_offset_x
            Kirigami.FormData.label: i18n("Shadow X offset:")
            from: 0
            to: 10
            stepSize: 1
        }
        
        SpinBox {
            id: ttext_shadow_offset_y
            Kirigami.FormData.label: i18n("Shadow Y offset:")
            from: 0
            to: 10
            stepSize: 1
        }

        SpinBox {
            id: ttext_shadow_radius 
            Kirigami.FormData.label: i18n("Shadow radius:")
            from: 0 
            to: 20  
            stepSize: 1
        }

        SpinBox {
            id: ttext_shadow_samples
            Kirigami.FormData.label: i18n("Shadow samples:")
            from: 1 
            to: 50
            stepSize: 1
        }
        
        SpinBox {
            id: ttext_shadow_spread
            Kirigami.FormData.label: i18n("Shadow spread:")
            from: 0 //*100 
            to: 100 //*100
            stepSize: 1
        }

        SpinBox {
            id: ttext_shadow_opacity
            Kirigami.FormData.label: i18n("Shadow opacity:")
            from: 0 //*100 
            to: 100 //*100
            stepSize: 1
        }        

        ColorDialog {
            id: ttext_shadow_color
            title: "Choose the shadow color"
            onAccepted: {
                ttext_shadow_color.color = colorDialog.color
            }
        }


        Button {
            text: i18n("Shadow color")
            onClicked: {ttext_shadow_color.visible = true;}
        }
        
        Item {
            Kirigami.FormData.isSection: true
        }

        SpinBox {
            id: ttext_shadow_outline_power
            Kirigami.FormData.label: i18n("Outline power:")
            from: 0 //*100 
            to: 200 //*100
            stepSize: 1
        }        

        Item {
            Kirigami.FormData.isSection: true
        }        


    }

}
