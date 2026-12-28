# InkWeather

[Русский](README_RU.md) · English

<img src="assets/icon.png" alt="InkWeather icon" width="72" align="left">

**A weather clock and customizable lock screen for the XTEINK X4 Pro e-reader.**

See the time, current weather and upcoming forecast without opening a separate app. Designed for a monochrome E Ink display.

[**Download InkWeather**](https://github.com/Oleg16RUS/InkWeather/releases/latest) · [Report an issue](https://github.com/Oleg16RUS/InkWeather/issues)

## Screenshots

| Lock screen | Settings | Weather updates |
|:---:|:---:|:---:|
| [![Lock screen](screenshots/en/lock-screen.png)](screenshots/en/lock-screen.png) | [![Settings](screenshots/en/settings.png)](screenshots/en/settings.png) | [![Weather updates](screenshots/en/weather-updates.png)](screenshots/en/weather-updates.png) |

| Offline forecast | Picture | Extra information |
|:---:|:---:|:---:|
| [![Offline forecast](screenshots/en/offline-forecast.png)](screenshots/en/offline-forecast.png) | [![Picture](screenshots/en/picture.png)](screenshots/en/picture.png) | [![Extra information](screenshots/en/extra-information.png)](screenshots/en/extra-information.png) |

## Features

- Large clock, city name, date and day of the week.
- Current temperature, weather conditions, wind speed and direction, daily high and low.
- A ten-hour forecast with five readings spaced two hours apart.
- Optional sunrise, sunset and last successful weather update times.
- Show battery percentage next to an icon or the lock status, or hide it.
- Customizable clock and weather update intervals.
- Offline hourly weather forecasts for up to seven calendar days.
- Battery-saving retries when Wi-Fi or the weather service is unavailable.
- Sixteen preset cities with UTC offsets and online search for other locations.
- Optional custom artwork, touch and physical-button navigation, preview and update history.
- Available in English, Русский, Deutsch, Français, Español, Italiano, Português and 简体中文.

## Compatibility

- Device: XTEINK X4 Pro, 480 × 800 display.
- Target firmware: XTOS Licorice 261220, InkApp API 2.33.
- Wi-Fi is required to fetch new weather data. Cached forecasts remain available offline.

InkWeather operates as a sleep/lock screen. It does not update when the e-reader is completely powered off. Compatibility with other devices and firmware is not guaranteed.

## Installation

1. Use [InkWeather-v1.1.1.xtapp](InkWeather-v1.1.1.xtapp) from the project root or download the package from the [latest release](https://github.com/Oleg16RUS/InkWeather/releases/latest).
2. Copy the file to the root of your e-reader's memory card.
3. Open the package in **All Files** on the device and confirm installation.
4. Ensure the device's date, time and Wi-Fi network are configured correctly.
5. Launch **Ink Weather** from the mini-apps menu.
6. If needed, open **Language** (Язык) and select your preferred language. Open **City** and select a preset or search for another city.
7. Tap **Refresh**, then **Preview** to check the display.
8. Select **Lock screen** and confirm the system prompt. Use the same setting to disable the InkWeather lock screen.

If another wallpaper appears when you lock the reader, check the device's **Display → Off wallpaper → Default** setting.

## Settings

| Setting | Options |
|---|---|
| City | Sixteen presets or online search |
| Clock updates | Every 1, 5, 15, 30 or 60 minutes |
| Weather updates | Every 15 or 30 minutes, every 1, 3, 6 or 12 hours, or manual only |
| Offline forecast | 1, 3, 5 or 7 calendar days, including today, optional battery saving |
| Extra information | Battery display, sunrise and sunset, last successful update |
| Picture | None or a user-supplied image, Fit, Stretch or Original size |
| Lock screen | Enable or disable |
| Language | Eight languages |
| Update history | View the latest weather update attempts |

Settings are saved as you select them. Swipe vertically or use the side buttons to scroll through longer lists.

### Scheduled and offline weather

Weather updates follow the selected city's local time. With a three-hour interval, updates are scheduled for 00:00, 03:00, 06:00, 09:00 and so on. Actual requests depend on device wake-ups, Wi-Fi availability and firmware restrictions. A manual update or a retry does not shift the regular schedule.

Before a trip, choose the number of days under **Offline forecast**, tap **Refresh** and check the end date of the saved forecast.

When offline, InkWeather displays hourly values from the last successful forecast. Once the cached data expires, unavailable weather values are shown as dashes. The clock and optional picture remain visible.

After a failed request, automatic retries start at 15 minutes. With battery saving enabled, the delays increase based on the number of days you save.

| Offline forecast | Retry delays |
|---|---|
| 1 day | 15, 30, 60 min |
| 3 days | 15, 30, 60, 120, 180 min |
| 5 or 7 days | 15, 30, 60, 180, 360 min |

The last delay repeats until a successful request. Without battery saving, the retry delay stays at 15 minutes. Manual-only mode disables automatic updates and retries. The weather request timeout is 30 seconds. The firmware may end a lock-screen session earlier.

### Custom pictures

The [Images](Images/) folder contains **19 optional backgrounds** at 480 × 240 pixels. Install them separately. The lower part of the screen is blank by default. Choose **None** at the top of the file list to remove a picture.

<details>
<summary>Preview all 19 backgrounds</summary>

<p>
  <a href="Images/pages.jpg"><img src="Images/pages.jpg" width="32%" alt="pages.jpg"></a>
  <a href="Images/mountains.jpg"><img src="Images/mountains.jpg" width="32%" alt="mountains.jpg"></a>
  <a href="Images/bookcat.jpg"><img src="Images/bookcat.jpg" width="32%" alt="bookcat.jpg"></a>
</p>
<p>
  <a href="Images/bookshop.jpg"><img src="Images/bookshop.jpg" width="32%" alt="bookshop.jpg"></a>
  <a href="Images/manuscript.jpg"><img src="Images/manuscript.jpg" width="32%" alt="manuscript.jpg"></a>
  <a href="Images/reader.jpg"><img src="Images/reader.jpg" width="32%" alt="reader.jpg"></a>
</p>
<p>
  <a href="Images/poets.jpg"><img src="Images/poets.jpg" width="32%" alt="poets.jpg"></a>
  <a href="Images/writers.jpg"><img src="Images/writers.jpg" width="32%" alt="writers.jpg"></a>
  <a href="Images/silverage.jpg"><img src="Images/silverage.jpg" width="32%" alt="silverage.jpg"></a>
</p>
<p>
  <a href="Images/moscow.jpg"><img src="Images/moscow.jpg" width="32%" alt="moscow.jpg"></a>
  <a href="Images/kazan.jpg"><img src="Images/kazan.jpg" width="32%" alt="kazan.jpg"></a>
  <a href="Images/rostov.jpg"><img src="Images/rostov.jpg" width="32%" alt="rostov.jpg"></a>
</p>
<p>
  <a href="Images/bookalps.jpg"><img src="Images/bookalps.jpg" width="32%" alt="bookalps.jpg"></a>
  <a href="Images/booktown.jpg"><img src="Images/booktown.jpg" width="32%" alt="booktown.jpg"></a>
  <a href="Images/sailing.jpg"><img src="Images/sailing.jpg" width="32%" alt="sailing.jpg"></a>
</p>
<p>
  <a href="Images/sleepycat.jpg"><img src="Images/sleepycat.jpg" width="32%" alt="sleepycat.jpg"></a>
  <a href="Images/swallows.jpg"><img src="Images/swallows.jpg" width="32%" alt="swallows.jpg"></a>
  <a href="Images/owl.jpg"><img src="Images/owl.jpg" width="32%" alt="owl.jpg"></a>
</p>
<p>
  <a href="Images/storybook.jpg"><img src="Images/storybook.jpg" width="32%" alt="storybook.jpg"></a>
</p>

</details>

1. Launch the app at least once.
2. Connect the e-reader to your computer via USB.
3. Copy the JPGs you want from [Images](Images/) or your own pictures **directly into** `XTApps/inkweather/files/` on the memory card.
4. Disconnect USB, then open **Picture → Choose file**.
5. Select a picture such as [pages.jpg](Images/pages.jpg). Under **Layout**, choose **Fit**, **Stretch** or **Original size**.

| Image property | Requirement |
|---|---|
| Recommended resolution | 480 × 240 pixels |
| Formats | JPG, JPEG, PNG |
| Maximum file size | 192 KiB |
| Maximum dimensions | 1440 pixels per side, 460,800 pixels total |
| Filenames | Up to 64 characters. Use lowercase Latin letters, digits, dot, underscore and hyphen, no leading dot |

Copy the individual files. The app does not scan subfolders. Monochrome JPEG images without EXIF rotation are recommended. The three layout modes fit the image while preserving its proportions, stretch it to fill the area, or display it at original size with centered cropping.

### Update history and troubleshooting

The app retains the latest 30 weather update attempts. Detailed diagnostic records are stored in `XTApps/inkweather/files/history.json`.

If the displayed weather is not updating, check the device's Wi-Fi, the chosen update interval, the saved forecast and the update history.

When reporting a problem, include your firmware version, the steps to reproduce it and relevant log entries. Review any shared logs first. They may contain the city, coordinates, timestamps, battery level and error messages. Do not edit the app's internal `.json` and `.txt` files.

## Weather data and privacy

Weather data is provided by [Open-Meteo](https://open-meteo.com/) and location search uses [GeoNames](https://www.geonames.org/) data via Open-Meteo. Data is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). InkWeather rounds the values and displays translated descriptions and weather icons.

No account, API key or separate server is needed. The free Open-Meteo API is intended for personal, non-commercial use under its [terms](https://open-meteo.com/en/terms). Forecast requests send the selected location's coordinates. City search sends the search query to Open-Meteo. Custom pictures stay on the device.

## Building from source

The source uses Lua and a Python packaging script. Build requirements include Python 3.10+, Pillow, cryptography and DejaVu Sans. The local test suite also requires the system Lua 5.4 library.

Run these commands from the repository root.

```sh
python3 build.py
python3 tests/run.py
```

The build writes the installable package to the project root. The test suite also rebuilds it. To test all 19 backgrounds and the menus in the emulator, install `inkemu==0.2.0` and run `python3 tests/emulator.py Images` after the main tests.

The automated tests use simulated device APIs and synthetic weather responses. They do not replace testing on physical hardware.

## Feedback

Suggestions and bug reports are welcome through [GitHub Issues](https://github.com/Oleg16RUS/InkWeather/issues).
