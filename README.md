<h1 align="center">ISAIxOG4_IW</h1>

<p align="center">
  Lightweight, interactive ASCII Eye live desktop wallpapers for Windows (<b>Crimson_Eye</b> &amp; <b>Sharingan_Eye</b>).<br/>
  Follows your mouse cursor in real time, blinks every 5 seconds, and runs ultra-lightweight.
</p>

<p align="center">
  <a href="https://github.com/isaiFGHJNBVF/ISAIxOG4_IW/raw/main/ISAIxOG4_WManager.bat">
    <strong>⬇️ Download ISAIxOG4_WManager.bat (All-in-One Installer &amp; Manager)</strong>
  </a>
  <br/>
  <sub>If it opens as text in your browser, press <b>Ctrl + S</b> (or right-click → <b>Save link as...</b>) to save it.</sub>
</p>

---

## 🎥 Previews

### 1. `Crimson_Eye.exe`
![Crimson_Eye Live Wallpaper Demo](assets/screen%20rec1.gif)

### 2. `Sharingan_Eye.exe`
![Sharingan_Eye Live Wallpaper Demo](assets/screen%20rec2.gif)

---

## ✨ Features

- **Real-Time Cursor Tracking:** Smoothly follows your mouse pointer across the screen.
- **Natural Blinking:** Blinks automatically every 5 seconds with procedural eyelids and eyelashes.
- **Native Desktop Integration:** Attaches behind your desktop icons (`WorkerW` on Windows 10/11 and `Progman` on Windows 11 24H2) so your icons remain clickable.
- **Lightweight:** Consumes only **~10.6 MB of RAM** and **~12.5% CPU** with zero disk or network usage.

![Task Manager Resource Usage](assets/the%20total%20usage%20of%20exe.png)

---

## 📥 Download & Quick Setup

Click below to download **`ISAIxOG4_WManager.bat`**, which lets you install, switch editions, start, stop, or uninstall **ISAIxOG4_IW** from one menu:

👉 **[Download ISAIxOG4_WManager.bat](https://github.com/isaiFGHJNBVF/ISAIxOG4_IW/raw/main/ISAIxOG4_WManager.bat)**  
*(If it opens as text, press **`Ctrl + S`** to save it as `ISAIxOG4_WManager.bat`.)*

---

## 🛠️ How to Use `ISAIxOG4_WManager.bat`

Double-click **`ISAIxOG4_WManager.bat`** to open the main menu:

![ISAIxOG4_WManager Main Menu](assets/bat%20file.png)

### `[1]` Install & Setup
Choose between **`[1]` Crimson_Eye** or **`[2]` Sharingan_Eye** — automatically downloads the `.exe` into `shell:startup` so it runs every time Windows starts.

![Select Wallpaper Edition](assets/installing%20and%20setup%20menu.png)

![Installing and Setup](assets/install%20and%20setup.png)

### `[2]` Start Now
Launches your installed wallpaper right away without needing to restart your PC.

![Start Now](assets/start%20now.png)

### `[3]` End Task
Stops the running wallpaper immediately without uninstalling it.

![End Task](assets/end%20task.png)

### `[4]` Uninstall
Stops the wallpaper and deletes it from `shell:startup`.

![Uninstall](assets/uninstal.png)

---

## 🌟 Source Code & Community Milestone

Currently, **ISAIxOG4_IW** is distributed as pre-built Windows executables (`exe/Crimson_Eye.exe` & `exe/Sharingan_Eye.exe`). **Once this repository reaches strong community support through Stars (⭐) and Downloads (⬇️), the complete Python source code will be officially published and open-sourced in this repository.**

If you enjoy using it, consider leaving a **⭐ Star** on the repository to help unlock the source code release!

---

## ⚠️ Antivirus & Windows SmartScreen Notice

Because `Crimson_Eye.exe` and `Sharingan_Eye.exe` are unsigned standalone executables packaged from Python and utilize native **Windows Win32 APIs** (`user32.dll` and `gdi32.dll`) to render behind desktop icons and track cursor coordinates, **Windows Defender, Windows SmartScreen, or third-party antivirus software may flag them (or `ISAIxOG4_WManager.bat`) as a false positive**.

- **If Windows SmartScreen appears** (*"Windows protected your PC"*): Click **More info** → **Run anyway**.
- **If your antivirus blocks the file:** You can safely restore it from quarantine or add an exclusion.
