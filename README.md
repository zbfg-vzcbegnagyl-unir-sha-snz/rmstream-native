# RMStream Native

Native integration of RMStream into the reMarkable Paper Pro interface using XOVI, AppLoad and QMLDiff.

RMStream Native allows users to start and stop screen streaming directly from the native reMarkable interface, without opening the RMStream application.

## Disclaimer

This is an LLM-assisted side project born out of personal inconvenience. It works on my device™.

Your mileage may vary. Use at your own risk.


## Features

- Native Quick Settings integration.
- Native document sharing menu integration.
- Synchronised streaming state across native controls and AppLoad.
- Optional display of streaming addresses in Quick Settings.
- Event-driven state synchronisation without continuous HTTP polling.

## Screenshots

| Streaming active | Streaming inactive |
|:---:|:---:|
| ![](screenshots/quick-settings-active.png) | ![](screenshots/quick-settings-idle.png) |

### Document sharing menu

![Document menu](screenshots/document-view.png)


## Compatibility

| Device | Firmware | Status |
|---|---|---|
| reMarkable Paper Pro | 3.29.1.0 | Tested |
| Other devices and firmware versions | — | Untested |

## Requirements

- [XOVI](https://github.com/asivery/xovi)
- [AppLoad](https://github.com/asivery/rm-appload)
- [RMStream](https://github.com/asivery/appload-rmstream)
- Qt Resource Rebuilder
- Framebuffer Spy
- XOVI Message Broker

The original RMStream application must already be installed and functional.

## Installation

Download the desired files from the [Releases](../../releases/latest) section:

| File | Purpose | Required |
|---|---|:---:|
| `rmstream-native.rcc` | Shared streaming controller | Yes |
| `rmstream-native.qmd` | Native interface integration | Yes |
| `rmstream-address.qmd` | Streaming address indicator | No |

Transfer the files to:

`/home/root/xovi/exthome/qt-resource-rebuilder/`

Save any open documents, stop active streaming sessions and restart Xochitl.

### Optional add-on: streaming addresses

Installing `rmstream-address.qmd` enables the display of available streaming addresses beneath the brightness control in Quick Settings.

This add-on is entirely optional. Native streaming controls remain fully functional without it. It can be installed or removed independently of the core modification, followed by a restart of Xochitl.


## Usage

Open Quick Settings and press the native Screen Share button. Alternatively, select **Present with RMStream** from the document sharing menu.

If the optional address indicator is installed, the available streaming addresses are displayed beneath the brightness control whilst streaming is active.

Open a streaming address in a web browser on a connected device.


## Uninstallation

To remove RMStream Native completely, delete the following files from the Qt Resource Rebuilder directory:

- `rmstream-native.rcc`
- `rmstream-native.qmd`
- `rmstream-address.qmd` (if installed)

To remove only the optional address indicator, delete `rmstream-address.qmd`.

Restart Xochitl to apply the changes.

The original RMStream application and other XOVI modifications remain unaffected.

## Security

RMStream exposes the tablet's screen over the local network without authentication. Use streaming only on trusted networks.

## Known limitations

- Compatibility with other firmware versions has not been established.
- Network addresses may become outdated if the network configuration changes during streaming.
- Unexpected backend failures may not always be reflected immediately in the native interface.

## Acknowledgements

This project builds upon the work of asivery and the reMarkable open-source community, particularly RMStream, AppLoad, XOVI and QMLDiff.

RMStream Native is an unofficial community modification and is not affiliated with reMarkable.

## Licence

GNU General Public License v3.0.
