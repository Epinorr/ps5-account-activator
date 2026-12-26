<div align="center">

<img src="assets/banner.png" alt="EPINOR PS5 Account Activator" width="100%">

# AIO-Activator

**Offline account activation + NP Fake Signin for PS5, in a single payload.**

[![Build](https://img.shields.io/github/actions/workflow/status/Epinorr/ps5-account-activator/ps5.yml?branch=main&style=for-the-badge&logo=github&label=Build)](../../actions)
[![Release](https://img.shields.io/github/v/release/Epinorr/ps5-account-activator?style=for-the-badge&logo=playstation&label=Release&color=003791)](../../releases/latest)
[![Firmware](https://img.shields.io/badge/Firmware-up%20to%2014.42-6f42c1?style=for-the-badge)](#-requirements)
[![License](https://img.shields.io/badge/License-GPLv3-blue?style=for-the-badge)](LICENSE)

[**Download**](../../releases/latest) · [**Quick Start**](#-quick-start) · [**How It Works**](#-how-it-works) · [**Build**](#️-building-from-source) · [**Troubleshooting**](#-troubleshooting)

</div>

---

## ✨ Features

| | |
| :--- | :--- |
| ⚡ **One shot** | Activation and fake sign-in with one ELF |
| 🧠 **State aware** | Skips the steps your account has already completed |
| 🌍 **Auto region** | Sets country, language and locale from the system language |
| 🔔 **Clear feedback** | Reports the result with an on-screen notification |
| 🪶 **Lightweight** | PS5 only, with unused sections removed at link time |

## 📋 Requirements

- A jailbroken **PlayStation 5**. The bundled SDK revision includes firmware support up to **14.42**.
- An ELF loader listening on your console (commonly port `9021`).

## 🚀 Quick Start

1. Download `AIO-Activator.elf` from the [latest release](../../releases/latest).
2. Log in to the user profile you want to activate.
3. Send the payload:

   ```bash
   nc <PS5_IP> 9021 < AIO-Activator.elf
   ```

4. Wait for the notification, then **reboot** the console.

> [!TIP]
> Each release includes `SHA256SUMS.txt`. Verify your download with `sha256sum -c SHA256SUMS.txt`.

## 🔍 How It Works

```mermaid
flowchart TD
    A([Run payload]) --> B[Detect foreground user]
    B --> C{Account activated?}
    C -- No --> D[Write offline Account ID]
    C -- Yes --> E{Already signed in?}
    D --> E
    E -- Yes --> H([Done])
    E -- No --> F[Write auth.dat and config.dat]
    F --> G[Update NP registry keys]
    G --> H
```

| Account | Sign-in | Action | Notification |
| :--- | :--- | :--- | :--- |
| Not activated | Signed out | Activate and sign in | `Activated + Signed in🐈` |
| Activated | Signed out | Sign in | `Signed in🐈` |
| Activated | Signed in | Nothing to change | `Already Activated + Signed in🐈` |

## 🩺 Troubleshooting

| Notification | Meaning |
| :--- | :--- |
| `Failed to get foreground user❌` | No active user was found. Log in and run the payload again. |
| `Activation Failed (Err: N)❌` | The account could not be activated. Include the code when reporting it. |
| `Failed to write NP files❌` | `auth.dat` or `config.dat` could not be written. |
| `Failed to update registry❌` | The sign-in flag could not be saved. |

## ⚠️ Disclaimer

This payload modifies the system registry and user files. Use it only on a console you own, at your own risk. On consoles with several users, note that the NP registry keys of account slot 1 are also updated.

This project is not affiliated with or endorsed by Sony Interactive Entertainment.

## 🛠️ Building from Source

**Dependencies (Ubuntu / Debian)**

```bash
sudo apt-get update
sudo apt-get install -y clang-18 lld-18 llvm-18 git make
```

**Install the PS5 Payload SDK**

```bash
git clone https://github.com/ps5-payload-dev/sdk.git
git -C sdk checkout dfcd88c5b30c6afd60a8ee771e46fef23e6a6aa0
make -C sdk DESTDIR=/tmp/ps5-payload-sdk install
export PS5_PAYLOAD_SDK=/tmp/ps5-payload-sdk
```

**Build the payload**

```bash
git clone https://github.com/Epinorr/ps5-account-activator.git
cd ps5-account-activator
make
```

The output is `AIO-Activator.elf` in the project root.

## 📁 Project Structure

```text
├── .github/workflows/ps5.yml   # CI build and GitHub release
├── assets/                     # README artwork
├── include/
│   ├── account_activator.h     # Activation definitions
│   ├── auth_dat.h              # Signed auth.dat (np-fake-signin)
│   ├── config_dat.h            # config.dat template (np-fake-signin)
│   ├── notification.h          # Notification wrapper
│   └── registry.h              # Registry manager declarations
├── src/
│   ├── account_activator.c     # Offline activation
│   ├── main.c                  # Entry point and NP Fake Signin
│   └── notification.c          # Notification sender
├── Makefile
└── VERSION
```

## 🤝 Credits

- [earthonion/np-fake-signin](https://github.com/earthonion/np-fake-signin): NP Fake Signin research and `.dat` templates
- [etaHEN](https://github.com/etaHEN/etaHEN) and [OffAct](https://github.com/ps5-payload-dev/offact): offline activation logic and registry mappings
- [ps5-payload-dev/sdk](https://github.com/ps5-payload-dev/sdk): toolchain and libraries

## 📄 License

Released under the [GNU GPL v3.0](LICENSE).

---

<div align="center">

**Coded by EPINOR**

</div>