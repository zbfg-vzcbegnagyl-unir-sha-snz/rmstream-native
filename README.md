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
- Automatic display of streaming addresses in Quick Settings.
- Deduplication of network addresses.
- Event-driven state synchronisation without continuous HTTP polling.
- Reversible installation.
- No modifications to the original Xochitl executable or RMStream backend.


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

Download the following files from the Releases section:

- `rmstream-native.rcc`
- `rmstream-native.qmd`
- `rmstream-address.qmd`

Transfer them to:

`/home/root/xovi/exthome/qt-resource-rebuilder/`

Save any open documents, stop active streaming sessions and restart Xochitl.

## Usage

Open Quick Settings and press the native Screen Share button. Alternatively, select **Present with RMStream** from the document sharing menu.

Whilst streaming is active, the available streaming addresses are displayed beneath the brightness control.

Open one of these addresses in a web browser on a connected device.

## Uninstallation

Remove the three installed files from the Qt Resource Rebuilder directory and restart Xochitl.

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
