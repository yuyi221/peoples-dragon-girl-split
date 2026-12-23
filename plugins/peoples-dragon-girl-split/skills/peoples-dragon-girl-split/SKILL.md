---
name: peoples-dragon-girl-split
description: Diagnose the public Windows VPN split edition of The People's Dragon Girl (人民的龙娘 VPN 分流版). Check the desktop pet. Verify the separate Foo&Friends installation, local port 7890 and launcher files, or explain Singapore exit errors.
---

# 人民的龙娘 · 分流助手

Answer in the user's language. This is a local diagnostic companion for the public Windows launcher, version 1.2.0. Installing this skill alone adds no overlay. It does not require any credentials.

## Inspect the selected installation

For usage questions, respond from the guidance below. For an inspection, use the user's specified local extraction folder containing the bilingual EXE and the 程序 directory. Ask for the folder if it is unknown. Do not scan other project folders. If the Windows package is absent, explain that the user needs the Split Windows x64 ZIP from the author's peoples-dragon-girl-split GitHub release.

On Windows, run `scripts/Inspect.ps1` relative to this skill with Windows PowerShell 5.1. Pass the selected folder as a literal argument to `-Folder`. Do not execute scripts or binaries from the inspected folder. Never bypass execution policy. If blocked, give manual checks. No administration is required.

Report the edition, mismatched or missing files, .NET 8 Desktop x64 availability, OpenAI.Codex desktop availability and relevant settings. Hashes refer to version 1.2.0. A different version may explain mismatches. Treat unknown fields as inconclusive. Never post logs or environment values to a service. Do not change files, handle passwords, launch applications or alter system settings.

## Local routing checks

Use the [official Foo&Friends release](https://github.com/zhxddddd/fnf-releases/releases/tag/fnf-official-client-windows-v1.1.2-fnf1) for the separately installed Windows x64 client at `C:\Program Files\Foo&Friends`. If fewer than 71 files match, ask the user to check their installation of 1.1.2 Build 1 before using the launcher. The inspection never reads subscription or account files.

The expected listener on local port 7890 is fnfCore. No listener can simply mean the client is stopped. A different listener is a conflict. Do not stop it. Explain that the user chooses Singapore, silent mode, mixed port 7890, no TUN, no auto-connect, no global proxy or PAC. If a managed policy needs those settings, recommend the standard edition. Only the separate launcher performs a live region check. A local match cannot prove an SG exit or successful routing.

## Session behavior

The bilingual launcher starts the animations and overlay. Opening the desktop app from another shortcut skips them. Fully quit existing ChatGPT instances from the system tray before switching editions. The ending waits about 1.65 seconds after the last ChatGPT process exits. Minimizing to the tray leaves it running. Click the animation or press Esc, Space or Enter to skip it.

## Desktop pet

The Windows launcher includes DragonPet.exe and the dragon girl's final sprite sheet. The Codex companion only inspects these files. Explain the Pet result. Enabled controls automatic launch, and Scale is 50, 75 or 100 percent. The user can click to jump, drag to reposition, and right-click to wave, pause, resize or disable Show on launch. A standalone pet can be opened from the 桌宠 folder. To avoid two pets, disable automatic launch and select Quit pet if a native ChatGPT companion is already visible. Never change account settings.