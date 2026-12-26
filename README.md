# Bibliomancy

**Ask a question silently, draw one of 31,103 Bible verses at random, and read it as guidance — a digital oracle for the ancient practice of bibliomancy.**

**Live app:** <https://radius.center/bibliomancy/bibliomancy.html>
**Help & background:** [help.html](help.html) — how to use the oracle, what bibliomancy is, and its history

Current version: **1.5.0** — see [Version history](#version-history) and the [version badge on the help page](https://radius.center/bibliomancy/help.html).

## How to use the oracle

Bibliomancy is the old practice of letting a sacred text answer a question: you hold the question in mind, a passage is chosen by chance, and you read it as the reply. This app recreates the practice with the Bible — each press of **RELOAD** draws a verse at random from the whole book, for you to read and interpret as the answer to your question.

1. **Hold your question.** Settle yourself and silently frame one clear question or concern. Nothing is typed — the question stays between you and the page.
2. **Press RELOAD.** A single verse is drawn at random from all 31,103 verses of the Bible. The verse already on screen was drawn the same way.
3. **Read it slowly.** Notice the line that catches your attention, and ask how it might touch your question. Scripture rarely answers literally; look for the turn of thought, the warning, the comfort.
4. **Open the passage.** Tap the reference (for example, “Psalms 71:”) to read the whole chapter at BibleGateway, or tap the verse text to see it at BibleHub. Context often changes what a single verse seems to say.
5. **Return later.** If the verse does not speak to your question, let it rest and ask again another day. Reloading until an answer pleases you defeats the practice.

### A word of honesty

Bibliomancy is a contemplative practice, not a prediction engine. Every verse is equally likely; no verse is weighted, and nothing you ask is recorded. Read the verse as a prompt for reflection and judgment, never as a guarantee of an outcome — and never in place of medical, legal, or financial advice.

## Background: what bibliomancy is

This is sometimes termed *sortes Biblicae* or *sortes sanctorum*. The word Bible comes from the Latin *Biblia*, meaning “the books” or a collection of books. The practice consists in choosing verses or words of Scripture haphazardly: you first pose a question to the spirit realm, then trust it to guide your hand and your focus to the appropriate passage, where an answer to your question can be inferred. It could be done with any book, though, as long as the questioner believes the spirit will work through the chosen book.

It is done by setting the book on its spine and letting it fall open at random, or simply taking it in hand and opening it wherever feels right. Then, with eyes shut and the Bible open, either putting a finger on the exposed page and pricking the verses at random, or taking the first line of a verse settled upon beforehand — and from that drawing conclusions concerning the future.

A digital bibliomancy is worked the same way. Ask your question silently of the spirit realm, then let the app open the Bible at random and place its finger on the page for you. The verse that appears is the one to interpret as the answer — and because every verse is drawn afresh, the oracle never runs out of pages.

## A short history

Bibliomancy was prohibited under pain of excommunication as early as 465 A.D. by the Council of Vannes, and in the following century the Councils of Agde and Orléans ruled against it. Election by lot nevertheless continued in the Christian Church until the seventh century. The practice was introduced into England about the time of the Norman Conquest, and the custom of appealing to the Bible in this manner became common among all classes.

It will surprise many to learn that the Rev. John Wesley himself was much drawn to bibliomancy at one time, and allowed some of his proceedings to be determined by lot. His journal for 10 March 1739 records that, invited by Mr. Whitefield to go to Bristol, he was not eager to do so:

> Perhaps a little the less inclined to it because of the remarkable Scripture which opened as often as we inquired touching the consequences of this removal.

The following day he writes:

> My journey was proposed to our society in Fetter Lane, but my brother Charles would scarce bear the mention of it, till, appealing to the oracles of God, he received these words as spoken to himself: “Son of man, behold, I take from thee the desire of thine eyes with a stroke, yet shalt thou not mourn or weep, neither shall thy tears run down” [Ezekiel 24:16]. Our other brethren, however, continuing the dispute without any probability of their coming to one conclusion, at length agreed to decide it by lot. And by this it was determined I should go. Several, afterwards, desiring we might open the Bible concerning the issue of this, we did so.

### Elsewhere, and before

The impulse behind bibliomancy is older than Christianity and wider than the Bible. Roman readers opened Virgil at hazard — the *sortes Virgilianae* — or Homer, the *sortes Homericae*; Augustine’s conversion turned on a child’s voice chanting *tolle, lege*, “take up and read,” after which he opened Paul’s letters and read the first passage his eyes fell upon. The principle never changes: a book held sacred, a question held open, and a passage found rather than chosen.

### Kabbalah and Christianity: a parallel

Not necessarily related to bibliomancy itself, but a comparison of the holy scriptures of Kabbalah and Christianity:

| Kabbalah | Christianity |
| --- | --- |
| Holy Zohar | Holy Bible (New Testament) |
| Revelation of Tanakh | Explanation of Old Testament |
| Volume | Canon |
| Scroll | Books |
| Article | Chapter |
| Item | Verse |

## Project structure

| Path | Purpose |
| --- | --- |
| `bibliomancy.html` | The oracle — Tanakh backdrop, parchment panel, verse, RELOAD |
| `bibliomancy.js` | All 31,103 verses plus `displayRandomVerse()` |
| `help.html` | Illustrated help page: instructions, history, comparison table, and the version badge at the top |
| `index.html` | Redirect to `bibliomancy.html` |
| `VERSION` | Current app version (semantic `MAJOR.MINOR.PATCH`), read by the release process and Android build |
| `manifest.json`, `icons/` | Web app manifest and Android/PWA icons (192, 512, maskable 512) |
| `bibliomancy.apk` | Android Trusted Web Activity package of the live app |
| `bibliomancy.exe` | Desktop app for Windows (x64), standalone — no installer needed |
| `bibliomancy-arm64.exe` | Desktop app for Windows on ARM64, standalone |
| `bibliomancy`, `bibliomancy.deb`, `bibliomancy.rpm` | Desktop app for Linux x64 (binary, Debian/Ubuntu, Fedora/RHEL) |
| `bibliomancy-arm64`, `bibliomancy-arm64.deb`, `bibliomancy-arm64.rpm` | Desktop app for Linux ARM64 |
| `INSTALL.sh` | Installer for macOS and Linux |
| `INSTALL.ps1` | Installer for Windows |
| `.gitignore` | Keeps the local packaging projects (`bibliomancy-android/`, `bibliomancy-ios/`) and Tauri build output out of the repo |
| `Tanakh.jpg` | Background photograph |
| `parchment.jpg` | Parchment texture for the scroll panel |
| `analytics.js` | Page-view script |
| `tauri/` | Tauri 2 desktop project and build instructions (see [tauri/README.md](tauri/README.md)) |

## Running locally

There is no build step — it is plain HTML, CSS, and JavaScript.

Open `bibliomancy.html` directly in a browser, or serve the folder:

```sh
python -m http.server 8000
```

then visit <http://localhost:8000/bibliomancy.html>.

## Install it on your own web server

Bibliomancy is static HTML and JavaScript: it needs **no Node.js, PHP, or database** — only **Git** (to fetch the app from GitHub) and a **web server** (Apache or Nginx on macOS/Linux, IIS on Windows).

Two installers are included because Windows and Unix systems do not share a built-in scripting runtime — there is no single script that runs out of the box on all three:

| OS | Script | Run it with |
| --- | --- | --- |
| Windows | `INSTALL.ps1` | PowerShell (as Administrator, so IIS and `C:\inetpub` can be written): `powershell -ExecutionPolicy Bypass -File .\INSTALL.ps1` |
| macOS | `INSTALL.sh` | Terminal: `./INSTALL.sh` (or `bash INSTALL.sh`) |
| Linux | `INSTALL.sh` | Terminal: `./INSTALL.sh` (or `sudo bash INSTALL.sh`) |

Each script:

1. Detects the operating system and package manager (apt, dnf, yum, pacman, zypper, Homebrew, winget/Chocolatey, IIS on Windows).
2. Checks the pre-requirements — Git and a web server (Apache or Nginx on macOS/Linux, IIS on Windows).
3. If something is missing, explains that it is needed and asks before installing the latest stable version. If it is already installed, checks whether a newer stable version is available and asks whether you would like to upgrade — the upgrade is optional.
4. Clones the latest version of the app from `https://github.com/bumpper/Bibliomancy.git` and copies it into the web server's document root in a folder named `bibliomancy`, e.g. `/var/www/html/bibliomancy`, `/Library/WebServer/Documents/bibliomancy`, or `C:\inetpub\wwwroot\bibliomancy`.
5. Prints the installed version, folder, URL (`http://localhost/bibliomancy/bibliomancy.html`), help page and Android APK link when finished.

Options: `--yes` / `-Yes` accept the prompts non-interactively, `--dry-run` / `-DryRun` show what would happen without changing anything, and `--webroot DIR` / `-WebRoot DIR` override the detected document root. `INSTALL.sh` also accepts `--server apache|nginx`.

## Android app

`bibliomancy.apk` is the Bibliomancy web app wrapped as an Android Trusted Web Activity, pointing at `https://radius.center/bibliomancy/bibliomancy.html`. It opens full-screen without browser controls and always shows the live site, so web updates appear in the installed app automatically. The APK's `versionName` mirrors the web app's version (`VERSION`) and its `versionCode` is `major*10000 + minor*100 + patch`.

- Download or sideload: `https://radius.center/bibliomancy/bibliomancy.apk` — copy it to the phone and tap it, or `adb install bibliomancy.apk`.
- Package: `center.radius.bibliomancy`; signing certificate SHA-256 is verified through `https://radius.center/.well-known/assetlinks.json` (the entry to merge is written to `bibliomancy-android/assetlinks.json`).
- Rebuilt on every release: bump `VERSION`, update the version badge and README, then run `bibliomancy-android/build-apk.sh` from this folder, which reads `../VERSION` and `../manifest.json`, regenerates the APK, and copies it here as `bibliomancy.apk`.

## iOS app

`bibliomancy.ipa` is the iOS counterpart: a full-screen `WKWebView` wrapping `https://radius.center/bibliomancy/bibliomancy.html`, so web updates show up immediately and a new IPA is only needed to bump the iOS version. **`.ipa` files can only be built on macOS with Xcode**, so it is built separately on a Mac; releases built on Windows do not include it.

- The ready-to-run project lives in `bibliomancy-ios/` (XcodeGen `project.yml`, Swift wrapper, app icon, `build-ipa.sh`). It reads `../VERSION` and writes `../bibliomancy.ipa`.
- Bundle: `center.radius.bibliomancy`. Build on a Mac with `cd bibliomancy-ios && ./build-ipa.sh` (see `bibliomancy-ios/README.md`).
- On a phone without a build, install the PWA from Safari: open the app and choose **Share > Add to Home Screen**.

`bibliomancy-android/` and `bibliomancy-ios/` are local packaging projects inside this folder, kept out of the repository by `.gitignore`. **Never upload them to the web server** — `bibliomancy-android/` holds the Android signing keystore and its passwords.

## Desktop app (Windows, Linux, macOS)

The same web app is packaged as a native desktop application with [Tauri](https://tauri.app) 2.13.1, with the page, the verse data and the images embedded inside the binary, so it works fully offline. The Tauri project lives in `tauri/`; everything below is built from it and saved in this folder, next to `bibliomancy.html`.

| OS | Architecture | Files |
| --- | --- | --- |
| Windows | x64 | `bibliomancy.exe` — standalone executable, no installer |
| Windows | ARM64 | `bibliomancy-arm64.exe` — standalone executable |
| Linux | x64 | `bibliomancy` (binary), `bibliomancy.deb` (Debian/Ubuntu), `bibliomancy.rpm` (Fedora/RHEL) |
| Linux | ARM64 | `bibliomancy-arm64`, `bibliomancy-arm64.deb`, `bibliomancy-arm64.rpm` |
| macOS | Intel | `bibliomancy.dmg` — built on a Mac |
| macOS | Apple Silicon | `bibliomancy-arm64.dmg` — built on a Mac |

- ARM64 builds always carry the `-arm64` suffix.
- All desktop builds take their version from `VERSION` (via `tauri/scripts/sync-web.sh`), the same source of truth as the web app, APK and IPA.
- **Rebuilt on every release** so they stay in sync: `sync-web.sh`, then Windows `npm run build:windows` and `npm run build:windows:arm64`, then `tauri/scripts/build-linux-vps.sh` for Linux x64 + ARM64, and on a Mac `npm run build:macos:arm64` / `build:macos:x64` for the disk images.
- Install: run the `.exe` or the Linux binary directly; on Debian/Ubuntu `sudo apt install ./bibliomancy.deb` (or `./bibliomancy-arm64.deb`), on Fedora/RHEL `sudo dnf install ./bibliomancy.rpm` (or `./bibliomancy-arm64.rpm`); on macOS open the `.dmg` (unsigned: right-click → Open on first launch).
- **`.dmg` files can only be built on macOS**, so they are not present in releases built on Windows; the ready-to-run macOS instructions are in [tauri/README.md](tauri/README.md).

Full build instructions, including cross-compiling the Windows ARM64 `.exe` on Windows and the Linux builds on the VPS Docker container, are in [tauri/README.md](tauri/README.md).

## Version history

Versioning is semantic (`MAJOR.MINOR.PATCH`): new features bump the minor version, fixes and housekeeping bump the patch version. `VERSION` is the source of truth. On every update, the same number must be updated in all of these places:

1. `VERSION`
2. The **Current version** line at the top of this README (`Current version: **X.Y.Z**`) and a new row in the [Version history](#version-history) table
3. The version badge at the top of `help.html` and the `app-version` meta tags in `bibliomancy.html` and `help.html`
4. The Android `versionName` and `versionCode` (via `bibliomancy-android/build-apk.sh`, which reads `VERSION`) and the iOS build number (via `bibliomancy-ios/build-ipa.sh` on a Mac, which also reads `VERSION`)
5. The Tauri desktop builds: `tauri/scripts/sync-web.sh` copies the new web files and writes `VERSION` into the Tauri files; then rebuild `bibliomancy.exe`, `bibliomancy-arm64.exe` (Windows), the six Linux files (`tauri/scripts/build-linux-vps.sh` on the VPS) and, on a Mac, `bibliomancy.dmg` / `bibliomancy-arm64.dmg`. See [tauri/README.md](tauri/README.md).

| Version | Date | Changes |
| --- | --- | --- |
| 1.0.0 | 2025-10-03 | First release: the Bibliomancy oracle — Tanakh backdrop, parchment scroll, a verse drawn at random from all 31,103 Bible verses, RELOAD button; Tauri desktop wrapper |
| 1.0.1 | 2025-10-10 | Tauri configs |
| 1.0.2 | 2025-10-14 | Updated icon set |
| 1.0.3 | 2025-10-29 | Verse refresh |
| 1.0.4 | 2025-11-09 | Tauri package update |
| 1.1.0 | 2026-04-09 | Updated graphics |
| 1.2.0 | 2026-11-26 | Layout changes |
| 1.3.0 | 2026-12-06 | Enlarged verse, RELOAD and help button on phones; redesigned help page with instructions, background and history |
| 1.3.1 | 2026-12-07 | README, repository description and topics, SEO (structured data, social cards, canonical URLs) |
| 1.4.0 | 2026-12-23 | Version tracking (`VERSION` file and version badge on the help page), PWA manifest and icons, Android APK (`bibliomancy.apk`), and `INSTALL.sh` / `INSTALL.ps1` installers |
| 1.4.1 | 2026-12-23 | Moved the Android and iOS packaging projects inside the app folder and added them to `.gitignore`; added the iOS WKWebView project (`bibliomancy-ios/`); updated build scripts, docs and paths; rebuilt the Android APK |
| 1.5.0 | 2026-12-25 | Tauri desktop app upgraded to Tauri 2.13.1 with the current web app embedded; standalone Windows exe (`bibliomancy.exe`) and Windows ARM64 exe (`bibliomancy-arm64.exe`); Linux binary, `.deb` and `.rpm` for x64 and ARM64 built on the VPS; macOS build instructions (`bibliomancy.dmg`, `bibliomancy-arm64.dmg`); desktop builds synced from `VERSION` and rebuilt on every release; rebuilt the Android APK |

Earlier versions are reconstructed from the repository history before versioning was introduced; 1.4.0 is the first release with an explicit `VERSION` file.

## License

MIT — see [LICENSE](LICENSE).
