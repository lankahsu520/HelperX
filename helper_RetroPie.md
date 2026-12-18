# [RetroPie](https://retropie.org.uk)

[![](https://img.shields.io/badge/Powered%20by-lankahsu%20-brightgreen.svg)](https://github.com/lankahsu520/HelperX)
[![GitHub license][license-image]][license-url]
[![GitHub stars][stars-image]][stars-url]
[![GitHub forks][forks-image]][forks-url]
[![GitHub issues][issues-image]][issues-image]
[![GitHub watchers][watchers-image]][watchers-image]

[license-image]: https://img.shields.io/github/license/lankahsu520/HelperX.svg
[license-url]: https://github.com/lankahsu520/HelperX/blob/master/LICENSE
[stars-image]: https://img.shields.io/github/stars/lankahsu520/HelperX.svg
[stars-url]: https://github.com/lankahsu520/HelperX/stargazers
[forks-image]: https://img.shields.io/github/forks/lankahsu520/HelperX.svg
[forks-url]: https://github.com/lankahsu520/HelperX/network
[issues-image]: https://img.shields.io/github/issues/lankahsu520/HelperX.svg
[issues-url]: https://github.com/lankahsu520/HelperX/issues
[watchers-image]: https://img.shields.io/github/watchers/lankahsu520/HelperX.svg
[watchers-url]: https://github.com/lankahsu520/HelperX/watchers

# 1. [RetroPie](https://retropie.org.uk)

> RetroPie 是一個基於 Linux 的開源軟體套件，專為 Raspberry Pi（樹莓派）單板電腦設計，用於將其轉變為復古遊戲模擬器。它整合了 EmulationStation 前端界面與 RetroArch 模擬器，支援超過 80 種舊遊戲平台（如 NES、PlayStation、大型電玩等），讓用戶能輕鬆 DIY 懷舊遊戲機。 

> 手邊多餘的 Raspberry Pi，讓它有發揮的空間。

# 2. Install Raspberry Pi OS with RetroPie

> 現在要產出 Raspberry Pi 的開機系統相當的方便，只要使用 [Raspberry Pi Imager](https://www.raspberrypi.com/software/) 就可以讓你輕輕鬆鬆完成。

> 以下使用Raspberry Pi Imager v2.0.6

#### A. Device

> 這邊只要注意持有的 Raspberry Pi 的硬體版本

![RetroPie0001](./images/RetroPie0001.png)

#### B. OS

> 這邊只要注意持有的 Raspberry Pi 的硬體版本

> 選擇 `Emulation and game OS`

![RetroPie0002](./images/RetroPie0002.png)

> 再選擇 `RetroPie`

![RetroPie0003](./images/RetroPie0003.png)

# 3. 1st Bootup

> 第一次開機時會需要有控制設備，如搖桿、鍵盤等，有線搖桿為佳，如果沒有請先使用鍵盤。

## 3.1. Controller

> 詳細說明請見 [RetroArch Controller Configuration](https://retropie.org.uk/docs/RetroArch-Configuration/)

### 3.1.1. SNES Controller

![](https://cloud.githubusercontent.com/assets/10035308/22185414/f129dc28-e099-11e6-8524-93facf275eda.png)

### 3.1.2. XBox 360 Controller

![](https://cloud.githubusercontent.com/assets/10035308/22185415/f12ff342-e099-11e6-8adb-d18e9c638e94.png)

### 3.1.3. PS3 Controller

![](https://cloud.githubusercontent.com/assets/10035308/22185413/f10f27de-e099-11e6-97a4-ecbbc82c9e46.png)

### 3.1.4. PS4 Controller

> 因為 PS4 使用 Bluetooth 連結，所以要先進行 Bluetooth 配對。
>
> PS4 Controller  端，`PS4 SHARE + PS (HOLD ? seconds)` 直到 LED 快閃

![](https://retropie.org.uk/docs/images/controllers/YgFJL00.jpg)

#### A. Battery Level

> 查詢電量

```bash
# 最簡單的方式
 $ cat /sys/class/power_supply/*/capacity
100
100
```

```bash
# 需要安裝 upower
$ sudo apt-get install upower
$ upower -e
/org/freedesktop/UPower/devices/gaming_input_sony_controller_battery_95oc7o27oceo51o0e
/org/freedesktop/UPower/devices/gaming_input_sony_controller_battery_a0o5ao5cob4od5o69
/org/freedesktop/UPower/devices/DisplayDevice

$ upower -i /org/freedesktop/UPower/devices/gaming_input_sony_controller_battery_95oc7o27oceo51o0e
  native-path:          sony_controller_battery_95:c7:27:ce:51:0e
  model:                Wireless Controller
  serial:               95:c7:27:ce:51:0e
  power supply:         no
  updated:              Fri 11 Dec 2026 01:55:30 GMT (41 seconds ago)
  has history:          yes
  has statistics:       yes
  gaming-input
    rechargeable:        yes
    warning-level:       none
    percentage:          100%
    icon-name:          'battery-full-charged-symbolic'
  History (charge):
    1796954130  100.000 fully-charged

$ upower -i /org/freedesktop/UPower/devices/gaming_input_sony_controller_battery_a0o5ao5cob4od5o69
  native-path:          sony_controller_battery_a0:5a:5c:b4:d5:69
  model:                Wireless Controller
  serial:               a0:5a:5c:b4:d5:69
  power supply:         no
  updated:              Fri 11 Dec 2026 01:54:30 GMT (108 seconds ago)
  has history:          yes
  has statistics:       yes
  gaming-input
    rechargeable:        yes
    warning-level:       none
    percentage:          100%
    icon-name:          'battery-full-charged-symbolic'
```

# 4. Configuration

## 4.1. raspi-config

> 本體還是 Raspberry Pi OS；已經習慣使用命令列

> 列出常用的

```bash
$ sudo raspi-conf
1 System Options       Configure system settings
	S3 Password          Change password for the 'pi' user
	S4 Hostname          Set name for this computer on a network
	S5 Boot / Auto Login Select boot into desktop or to command line
		B2 Console Autologin Text console, automatically logged in as 'pi' user
2 Display Options      Configure display settings

3 Interface Options    Configure connections to peripherals
	P2 SSH         Enable/disable remote command line access using SSH

4 Performance Options  Configure performance settings

5 Localisation Options Configure language and regional settings

6 Advanced Options     Configure advanced settings

8 Update               Update this tool to the latest version

9 About raspi-config   Information about this configuration tool
```

#### A. /bin/sh

```bash
$ cd /bin/; sudo rm sh; sudo ln -s bash sh
```

## 4.2. RETROPIE SETUP

> 透過遊戲介面選擇相關設定外，也可以使用命令列進行操作
>
> `Configuration / tools` / `scraper` 這個用於建立遊戲的清單。

```bash
$ sudo ~/RetroPie-Setup/retropie_setup.sh
I Basic install
U Update
P Manage packages
C Configuration / tools
S Update RetroPie-Setup script
X Uninstall RetroPie
R Perform reboot
```

### 4.2.1. Basic install

> 記得有空時執行。

### 4.2.2. Update

> 記得有空時執行。

### 4.2.3. Manage packages

> `Manage Optional Packages` / `Install all optional packages` 就全部安裝。

### 4.2.4. Configuration / tools

#### A. [scraper](http://skraper.net)

>  這個用於建立遊戲的清單。因為執行時間過長，可使用 windows 版本建立後再移到 Raspberry Pi 上。
>
>  資料庫採用 [Screenscraper](https://www.screenscraper.fr)

```bash
5 Arcade Source (Screenscraper)
6 Concole Source (Screenscraper)
7 ROM Names (theGamesDB)
8 Gamelist (Overwrite)
9 Use rom folder for gamelist & images (Enabled)
V Download Videos (Enabled)
M Download Marguees (Enabled)

如果沒有開啟 9，抓取後的資料會存放在
/opt/retropie/configs/all/emulationstation/downloaded_images
```

#### B. usbromservice

> 當初使用的 MicroSD 容量不夠時，可以透過外部硬碟載入遊戲。
>
> usb 記得 format 成 FAT32，然後建立目錄 `retropie-mount`，並將 roms 放入即可。

> 記得插上usb 後要重新開機。

```bash
$ tree
.
+--- System Volume Information
|   +--- WPSettings.dat
|   +--- IndexerVolumeGuid
+--- retropie-mount
|   +--- roms
|   |   +--- pcengine
|   |   |   +--- Bonk III - Bonk's Big Adventure (USA).zip
|   |   |   +--- NEKKETSU KOUKOU DODGEBALL BU - PC BANGAI HEN (JAPAN).zip
|   |   |   +--- Super Mario Bros (J) [p1].zip
|   |   |   +--- gamelist.xml
|   |   |   +--- media
|   |   |   |   +--- images
|   |   |   |   |   +--- Bonk III - Bonk's Big Adventure (USA).png
|   |   |   |   |   +--- NEKKETSU KOUKOU DODGEBALL BU - PC BANGAI HEN (JAPAN).png
|   |   |   |   |   +--- Super Mario Bros (J) [p1].png
|   |   |   |   +--- screenshottitle
|   |   |   |   |   +--- Bonk III - Bonk's Big Adventure (USA).png
|   |   |   |   |   +--- NEKKETSU KOUKOU DODGEBALL BU - PC BANGAI HEN (JAPAN).png
|   |   |   |   |   +--- Super Mario Bros (J) [p1].png
|   |   |   |   +--- videos
|   |   |   |   |   +--- Bonk III - Bonk's Big Adventure (USA).mp4
|   |   |   |   |   +--- NEKKETSU KOUKOU DODGEBALL BU - PC BANGAI HEN (JAPAN).mp4
```

## 4.3. [RetroArch](https://retropie.org.uk/docs/RetroArch/)

> 裏面的設定很多，只要記得幾個重要的

### 4.3.1. Analog to Digital Type

> 透過遊戲介面選擇 `RETROPIE`  / `RetroArch`

> `RetroArch` -> `Settings` -> `Input`-> `RetroPad Binds` -> `Port 1 Controls` -> `Analog to Digital Type` -> `Left Analog`

> 之後記得存檔
>
> `RetroArch` -> `Configuration File `-> `Save Current Configuration`

```bash
# 可以查看
$ sudo nano /opt/retropie/configs/all/retroarch.cfg
input_player1_analog_dpad_mode = "1"
input_player2_analog_dpad_mode = "1"
input_player3_analog_dpad_mode = "1"
input_player4_analog_dpad_mode = "1"
input_player5_analog_dpad_mode = "1"
input_player6_analog_dpad_mode = "1"
input_player7_analog_dpad_mode = "1"
input_player8_analog_dpad_mode = "1"
```

### 4.3.2. Full screen

> `RetroArch` -> `Settings` -> `Video` -> `Scaling` -> `Aspect Ratio` -> `Fullscreen`

> 之後記得存檔
>
> `RetroArch` -> `Configuration File `-> `Save Current Configuration`

```bash
$ sudo nano /opt/retropie/configs/all/retroarch.cfg
video_fullscreen = "true"
video_force_aspect = "true"

video_scale = "3"
video_scale_integer = "false"
video_scale_integer_overscale = "false"
```

# 5. roms

> 這裏就需要存放相關的遊戲檔案，因避免版權的問題，遊戲就得自己想辦法。

> 至從手機流行後，1990 年後出生的不一定連紅白機是什麼都不知道，或是大型機台也沒見過。以前的遊戲都有一個故事做支撐，雖然沒有華麗的效果，但是玩起來有如角色，比較有成就感。說起來真的是時代的眼淚。

```bash
# /home/pi/RetroPie
$ tree -L 1 ~/RetroPie/
/home/pi/RetroPie/
├── BIOS
├── retropiemenu
├── roms
└── splashscreens

3 directories, 1 file
```

## 5.1. [mame](https://zh.wikipedia.org/wiki/MAME)

```bash
$ ll ~/RetroPie/roms/mame-libretro
```

## 5.2. [neogeo](https://zh.wikipedia.org/zh-tw/Neo_Geo)

```bash
$ ll ~/RetroPie/roms/neogeo
```

## 5.3. [nes](https://zh.wikipedia.org/wiki/红白机)

```bash
$ ll ~/RetroPie/roms/nes
```

## 5.4. [pcengine](https://zh.wikipedia.org/zh-tw/PC_Engine)

```bash
$ ll ~/RetroPie/roms/pcengine
```

# 6. Showtime

## 6.1. emulationstation

> 這個就是主程式

```bash
$ ps -aux | grep emulationstation
pi         563  0.0  0.3   7672  2776 tty1     S+   05:27   0:00 /bin/bash /usr/bin/emulationstation
pi         568  0.0  0.3   7672  2868 tty1     S+   05:27   0:00 /bin/sh /opt/retropie/supplementary/emulationstation/emulationstation.sh
pi         571 21.9 21.8 346760 166824 tty1    Sl+  05:27   1:25 /opt/retropie/supplementary/emulationstation/emulationstation
pi         958  0.0  0.0   7344   564 pts/0    S+   05:34   0:00 grep --color=auto emulationstation

# 從命令列或 SSH 停止
$ sudo kill $(pidof emulationstation)

# 啟動 GUI
$ emulationstation
```

## 6.2. Launch a game through the UI

> 先使用 UI 進入遊戲，選擇有 "Launch with verbose logging"

![](https://retropie.org.uk/docs/images/runcommand/runcommand-menu.png)

```bash
$ ll /dev/shm/
total 16
drwxrwxrwt  2 root root  120 Nov 22 22:46 ./
drwxr-xr-x 16 root root 3760 Nov 22 22:45 ../
-rw-r--r--  1 pi   pi     94 Nov 22 22:46 retroarch.cfg
-rw-r--r--  1 pi   pi      4 Nov 22 22:41 rp-splashscreen.pid
-rw-r--r--  1 pi   pi    310 Nov 22 22:46 runcommand.info
-rw-r--r--  1 pi   pi    349 Nov 22 22:46 runcommand.log

# 查看 log，就可以得知啟動的命令是什麼
$ cat /dev/shm/runcommand.log
Parameters:
Executing: /opt/retropie/emulators/retroarch/bin/retroarch -L /opt/retropie/libretrocores/lr-mame2003-plus/mame2003_plus_libretro.so --config /opt/retropie/configs/mame-libretro/retroarch.cfg "/home/pi/RetroPie/roms/mame-libretro/mslug2.zip" --appendconfig /dev/shm/retroarch.cfg'|'"/home/pi/RetroPie/roms/mame-libretro/mslug2.zip.cfg"
```

## 6.3. Run it and check the logs

> 使用 UI 執行遊戲，無法得知相關的問題；於是先關閉 emulationstation 然後用上章得到的命令來執行遊戲，方便查看是否欠缺什麼 BIOS 或是版本不支援。

```bash
$ /opt/retropie/emulators/retroarch/bin/retroarch -L /opt/retropie/libretrocores/lr-mame2016/mamearcade2016_libretro.so --config /opt/retropie/configs/mame-libretro/retroarch.cfg "/home/pi/RetroPie/roms/mame-libretro/mslug3.zip" --verbose --appendconfig /dev/shm/retroarch.cfg
[INFO] RetroArch 1.19.1 (Git 0832a8d)
[INFO] === Build =======================================
[INFO] CPU Model Name: ARMv7 Processor rev 4 (v7l)

[INFO] Capabilities: NEON VFPV3 VFPV4
[INFO] Version: 1.19.1
[INFO] Git: 0832a8d
[INFO] Built: May  6 2026
[INFO] =================================================
[INFO] [Input]: Found input driver: "udev".
[ERROR] Couldn't find any cloud sync driver named ""
[INFO] Available cloud sync drivers are:
[INFO]  webdav
[INFO]  null
[WARN] Going to default to first cloud sync driver...
[INFO] [Core]: Loading dynamic libretro core from: "/opt/retropie/libretrocores/lr-mame2016/mamearcade2016_libretro.so"
[INFO] [Config]: Loading config: "/opt/retropie/configs/mame-libretro/retroarch.cfg".
[INFO] [Config]: Appending config: "/dev/shm/retroarch.cfg".

```

# 7. Game Groups

## 7.1. PowerShell

### 7.1.1. Append PowerShell

> 這邊建立一個 PowerShell

#### A. Update Main Menu - es_systems.cfg

```bash
#$ vi /opt/retropie/configs/all/emulationstation/es_settings.cfg
# 建立一個程式群組 PowerShell，提供 UI 選擇
$ sudo vi /etc/emulationstation/es_systems.cfg
  <system>
    <name>powershell</name>
    <fullname>PowerShell</fullname>
    <path>~/RetroPie/roms/powershell</path>
    <extension>.sh .SH</extension>
    <command>bash %ROM%</command>
    <platform>linux</platform>
    <theme>powershell</theme>
  </system>

# 建立相對應的存放目錄
$ mkdir -p ~/RetroPie/roms/powershell
#$ cp ~/RetroPie/retropiemenu/DS4Battery.sh ~/RetroPie/roms/powershell
```

#### B. Append A Shellscript - DS4Battery.sh

```bash
# 新增 shellscript*1
# 此專門查詢 DS4 的電量
$ vi ~/RetroPie/roms/powershell/DS4Battery.sh
#!/bin/bash
clear
echo PS4 Dual-Shock Battery Level:
cat /sys/class/power_supply/*/capacity

echo "ress any key to exit (5 seconds timeout)..."
read -t 5 -n 1 key
clear

# 之後在 PowerShell 中就會多出一個 DS4Battery 選項
```

#### C. Update theme - scv720

> 因為個人使用 scv720，如果有合適的圖檔可以進行更換

```bash
$ cd /etc/emulationstation/themes/scv720
# 複製 retropie 來用
$ sudo cp -avr retropie powershell
$ cd /etc/emulationstation/themes/scv720/powershell
$ tree ./
./
├── _inc
│   ├── system_bg.png
│   └── system.svg
└── theme.xml

1 directory, 3 files
```

#### D. Restart EmulationStation

> 記得重新啟動 UI

## 7.2. RetroPie

### 7.2.1. Check Flows

#### A. Check Main Menu - es_systems.cfg

```bash
$ sudo vi /etc/emulationstation/es_systems.cfg
...
  <system>
    <name>retropie</name>
    <fullname>RetroPie</fullname>
    <path>/home/pi/RetroPie/retropiemenu</path>
    <extension>.rp .sh</extension>
    <command>sudo /home/pi/RetroPie-Setup/retropie_packages.sh retropiemenu launch %ROM% </command>
    <platform/>
    <theme>retropie</theme>
  </system>
```

#### B. retropiemenu

```bash
$ tree -L 1 ~/RetroPie/retropiemenu
/home/pi/RetroPie/retropiemenu
├── audiosettings.rp
├── bluetooth.rp
├── configedit.rp
├── esthemes.rp
├── filemanager.rp
├── icons
├── raspiconfig.rp
├── retroarch.rp
├── retronetplay.rp
├── rpsetup.rp
├── runcommand.rp
├── showip.rp
├── splashscreen.rp
└── wifi.rp

1 directory, 13 files
```

#### C. retropiemenu.sh

> 這邊找個範例 showip.rp

```shell
$ cat ~/RetroPie-Setup/scriptmodules/supplementary/retropiemenu.sh
...
        showip.rp)
            local ip="$(getIPAddress)"
            printMsgs "dialog" "Your IP is: ${ip:-(unknown)}\n\nOutput of 'ip addr show':\n\n$(ip addr show)"
            ;;
```

#### D. helpers.sh

> 這裏有 printMsgs

```bash
$ cat ~/RetroPie-Setup/scriptmodules/helpers.sh
....
## @fn printMsgs()
## @param type style of display to use - dialog, console or heading
## @param message string or array of messages to display
## @brief Prints messages in a variety of ways.
function printMsgs() {
...
```

# Appendix

# I. Study

## I.1. Official - [First Installation](https://retropie.org.uk/docs/First-Installation/)

# II. Debug

## II.1. Err:3 http://raspbian.raspberrypi.org/raspbian buster Release

```bash
$ sudo nano /etc/apt/sources.list
# replace http://raspbian.raspberrypi.org/raspbian https://legacy.raspbian.org/raspbian/
#deb http://raspbian.raspberrypi.org/raspbian/ buster main contrib non-free rpi
deb https://legacy.raspbian.org/raspbian/ buster main contrib non-free rpi
```

# III. Glossary

# IV. Tool Usage

# Author

> Created and designed by [Lanka Hsu](lankahsu@gmail.com).

# License

> [HelperX](https://github.com/lankahsu520/HelperX) is available under the BSD-3-Clause license. See the LICENSE file for more info.

