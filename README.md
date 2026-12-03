<h1 align="center">
  <img src="docs/images/windows-session.svg" width="100%" alt="Mosh for Windows. A laptop switches from Wi-Fi to a hotspot and stays connected to the same server.">
</h1>

<p align="center"><strong>Keep your remote shell when your network changes.</strong><br>
A native Windows port of <a href="https://mosh.org/">Mosh</a>, the mobile shell.<br>
Connect out from PowerShell, or host a shell on your Windows PC.</p>

<p align="center">
  <a href="#chocolatey"><img alt="choco install mosh-windows" src="https://img.shields.io/badge/choco%20install-mosh--windows-c9f97b?style=for-the-badge&amp;logo=chocolatey&amp;logoColor=c9f97b&amp;labelColor=1b302e"></a>
  <a href="https://github.com/Yuanpeng-Li/mosh-windows/releases/latest"><img alt="Download the Windows x64 ZIP" src="https://img.shields.io/badge/Download-Windows%20x64%20ZIP-c9f97b?style=for-the-badge&amp;labelColor=1b302e"></a>
</p>

<p align="center">
  <a href="https://github.com/Yuanpeng-Li/mosh-windows/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/Yuanpeng-Li/mosh-windows?label=release&amp;color=315052"></a>
  <img alt="Windows 10 1809+ and Windows 11, x64" src="https://img.shields.io/badge/Windows-10%201809%2B%20%7C%2011%20x64-315052">
  <a href="https://github.com/Yuanpeng-Li/mosh-windows/actions/workflows/windows.yml"><img alt="Windows build and tests" src="https://github.com/Yuanpeng-Li/mosh-windows/actions/workflows/windows.yml/badge.svg?branch=windows"></a>
  <a href="COPYING"><img alt="License: GPLv3 or later" src="https://img.shields.io/badge/license-GPLv3%2B-315052"></a>
</p>

<p align="center">
  <a href="#install">Install</a> &nbsp;·&nbsp;
  <a href="#connect">Connect</a> &nbsp;·&nbsp;
  <a href="README.windows.md#connecting-in">Host on Windows</a> &nbsp;·&nbsp;
  <a href="README.windows.md#troubleshooting">Troubleshooting</a> &nbsp;·&nbsp;
  <a href="https://github.com/Yuanpeng-Li/mosh-windows/issues/new?template=windows-bug.md">Report a Windows bug</a>
</p>

## Install

You need Windows 10 version 1809 or newer, or Windows 11, on x64. Pick one of the three ways below. Each one gives you `mosh`, `mosh-client` and `mosh-server`.

<h3 id="chocolatey"><img src="docs/images/install-chocolatey.svg" width="28" height="28" align="top" alt=""> Chocolatey</h3>

If you already use [Chocolatey](https://chocolatey.org/install), run this in an **administrator** PowerShell. The [mosh-windows package](https://community.chocolatey.org/packages/mosh-windows) puts `mosh` on your PATH, and `choco upgrade` keeps it current.

```powershell
choco install mosh-windows
```

<h3 id="installer"><img src="docs/images/install-script.svg" width="28" height="28" align="top" alt=""> Installer script, no admin needed</h3>

Download the script, read it, then run it. It installs into `%LOCALAPPDATA%\Programs\mosh`, adds that folder to your user PATH, and includes `mosh-uninstall`.

```powershell
irm https://raw.githubusercontent.com/Yuanpeng-Li/mosh-windows/windows/scripts/install.ps1 -OutFile install.ps1
notepad install.ps1
.\install.ps1
```

<h3 id="portable"><img src="docs/images/install-zip.svg" width="28" height="28" align="top" alt=""> Portable ZIP</h3>

Download `mosh-windows-x64-vX.Y.Z.zip` from the [latest release](https://github.com/Yuanpeng-Li/mosh-windows/releases/latest) and extract it anywhere. Open PowerShell in the extracted `mosh` folder and type `.\mosh.exe` wherever this page says `mosh`.

## Connect

Open a **new** PowerShell window so it picks up the updated PATH. First, check the install on this PC alone. This opens a second shell through Mosh, without SSH. Type `exit` to return.

```powershell
mosh --local localhost
```

Then connect to another machine. Replace `dev@lab` with your SSH login.

```powershell
mosh dev@lab
```

SSH handles the login, then Mosh carries the terminal over encrypted UDP. The host needs SSH, `mosh-server`, and an open inbound UDP port in the default range **60000–61000**.

## Try switching networks

In the remote shell, print its process ID. Switch your **laptop** from Wi-Fi to a hotspot that can reach the same server. Once Mosh reconnects, run the command again. The same ID means you're still in the original shell, with its working directory and running programs.

| If the remote prompt is… | Run before and after switching |
| --- | --- |
| PowerShell on Windows | `$PID` |
| Bash or Zsh on Linux or macOS | `echo $$` |

On a slow link, you can also see Mosh's local echo in action. It predicts ordinary keystrokes and reconciles the display when the server replies.

## Choose your connection

| From | To | Setup |
| --- | --- | --- |
| Windows | Linux or macOS | Install this port on the client and the distribution's Mosh package on the host. Connect with `mosh user@host`. [Client guide](README.windows.md#connecting-out) |
| Windows | Windows | Install this port on both machines. Enable OpenSSH Server and allow inbound UDP for the host's `mosh-server.exe`. [Host setup](README.windows.md#connecting-in) |
| Linux or macOS | Windows | Use your packaged client with `mosh --no-ssh-pty user@windows-box`. The [Unix launcher](README.windows.md#your-linux-or-macos-client-needs-one-thing) handles this automatically. |

<details>
<summary><strong>Connection recipes</strong> — SSH aliases, custom ports, and tmux</summary>

After installing on PATH, you can use your usual SSH alias. Set the SSH port and the Mosh UDP port independently.

```powershell
mosh lab                         # Host lab in your SSH config
mosh --ssh="ssh -p 2222" dev@lab # SSH login on TCP 2222
mosh -p 60010 dev@lab            # Mosh traffic on UDP 60010
```

You can also attach to an existing tmux session on a Unix host.

```powershell
mosh dev@lab tmux attach
```

</details>

## Updates

Update with the same tool you installed with.

| Installed with | Check | Update |
| --- | --- | --- |
| Chocolatey | `choco outdated` | `choco upgrade mosh-windows` |
| Installer script or ZIP | `mosh update --check` | `mosh update` |

`mosh update` verifies the release ZIP's SHA-256, then replaces the programs and scripts together. It ships with **v0.3.0 and later**. On v0.2.0 or earlier, rerun the installer or extract the latest ZIP once to get it.

To remove Mosh, run `choco uninstall mosh-windows` or `mosh-uninstall`. For the ZIP, delete the folder.

<details>
<summary><strong>Which release file should I download?</strong></summary>

| Asset | Purpose |
| --- | --- |
| `mosh-windows-x64-vX.Y.Z.zip` | Complete installation with the matching programs and scripts. |
| `mosh.exe` | Launcher for packagers. It needs the matching scripts from the ZIP. |
| `mosh-client.exe` · `mosh-server.exe` | Individual native binaries for integration. |
| `SHA256SUMS` | Compare a download's digest with `Get-FileHash -Algorithm SHA256 <file>`. |

Individual EXEs and checksums are available from v0.3.0 onward.

</details>

## Development

The Windows port uses **MSVC, CMake, vcpkg, and ConPTY**. The tests exercise the terminal, protocol, and Windows loopback sessions.

This repository maintains the Windows client, server, installer, and updater. When preparing a release, review upstream Mosh fixes and check connections in both directions between Windows and a packaged Linux or macOS Mosh installation.

[Build on Windows](README.windows.md#build-it-yourself) · [CMake options](docs/cmake-build.md) · [Browse Windows issues](https://github.com/Yuanpeng-Li/mosh-windows/issues)

Mosh was created by Keith Winstein and the Mosh developers. This independent fork adds native Windows support and retains the upstream GPLv3-or-later license and OpenSSL linking exception. [Upstream Mosh](https://mosh.org/) · [Source](https://github.com/mobile-shell/mosh) · [License](COPYING)
