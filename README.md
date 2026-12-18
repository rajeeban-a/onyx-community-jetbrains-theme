# Onyx Community Theme for JetBrains IDEs

[![Get from JetBrains Marketplace](https://img.shields.io/badge/Get%20from-JetBrains%20Marketplace-000000?style=for-the-badge&logo=jetbrains&logoColor=white)](https://plugins.jetbrains.com/plugin/37479)

[![Version](https://img.shields.io/jetbrains/plugin/v/37479?label=Marketplace&color=0090ff)](https://plugins.jetbrains.com/plugin/37479)
[![Downloads](https://img.shields.io/jetbrains/plugin/d/37479?color=444444)](https://plugins.jetbrains.com/plugin/37479)
[![Rating](https://img.shields.io/jetbrains/plugin/r/rating/37479?color=444444)](https://plugins.jetbrains.com/plugin/37479)

> **Unofficial community port** of [Onyx](https://theme.shawnlukas.com), the minimal
> monochromatic theme by **Shawn Lukas**, used with the author's permission.
> This project is not affiliated with or endorsed by Shawn Lukas.

![Onyx Community Dark in DataGrip: SQL editor and data grid](screenshots/dark-data-grid.png)
![Onyx Community Light in DataGrip: analytics queries](screenshots/light-analytics.png)

## About

Onyx was designed by [Shawn Lukas](https://theme.shawnlukas.com) for the Zed editor.
This port brings it to DataGrip and other JetBrains IDEs as an Islands theme, in dark
and light variants, each with a matching editor color scheme.

**An official version may come from Shawn in the future.** When it does, please use
it instead. This port will link to it and may be retired.

## Install

- **Marketplace:** install from the [plugin page](https://plugins.jetbrains.com/plugin/37479),
  or go to Settings → Plugins → Marketplace and search "Onyx Community Theme"
- **From disk:** download the `.jar` from [Releases](../../releases), then
  Settings → Plugins → ⚙ → Install Plugin from Disk…

Then choose **Onyx Community Dark** or **Onyx Community Light** under
Settings → Appearance & Behavior → Appearance → Theme.

Shawn recommends his fonts [Lukas Sans](https://fonts.shawnlukas.com/sans) and
[Lukas Mono](https://fonts.shawnlukas.com/mono) to go with the theme. They are not
included in this plugin.

## Screenshots

### Schema script

| Dark | Light |
|---|---|
| ![Onyx Community Dark: schema script](screenshots/dark-schema.png) | ![Onyx Community Light: schema script](screenshots/light-schema.png) |

### Seed data

| Dark | Light |
|---|---|
| ![Onyx Community Dark: seed data](screenshots/dark-seed-data.png) | ![Onyx Community Light: seed data](screenshots/light-seed-data.png) |

## How faithful is this port?

All colors come from the original Onyx palette. Because of differences between
JetBrains and Zed:

- JetBrains editor colors can't be transparent, so semi-transparent Onyx colors were
  replaced by the solid color they produce on the background.
- The JetBrains main window sits slightly lighter (dark) or darker (light) than the
  editor, because the Islands layout requires a contrast between them.
- (Dark only) Selected text is slightly brighter than the current-line highlight so
  the two can be told apart.

## Compatibility

JetBrains IDEs 2025.3 or newer (Islands UI): DataGrip, IntelliJ IDEA, PyCharm, and others.

## Feedback

Report problems with this port in [Issues](../../issues), not to Shawn. He is not
responsible for this port.

## Build from source

```powershell
pwsh ./jetbrains/build.ps1
```

The output goes to `jetbrains/build/`: the plugin `.jar` and standalone `.icls`
color schemes.

## License

Free to use. The Onyx design belongs to Shawn Lukas. See [LICENSE.md](LICENSE.md).
