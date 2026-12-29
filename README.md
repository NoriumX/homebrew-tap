# Beholder

Download Beholder for macOS or Android here or from [apps.noriumx.org](https://apps.noriumx.org/). The files are served from `downloads.noriumx.org`, where both apps also check for updates. Each release has its own version and download links.

## macOS

**macOS downloads** 1.10.0 · [Apple Silicon](https://downloads.noriumx.org/beholder/macos-v1.10.0/Beholder_1.10.0_aarch64.dmg) · [Intel](https://downloads.noriumx.org/beholder/macos-v1.10.0/Beholder_1.10.0_x64.dmg)

to use 
```bash
xattr -cr /Applications/Beholder.app
```

Install with Homebrew.

```bash
brew install --cask NoriumX/tap/beholder
```

To update an existing Homebrew installation, run both commands.

```bash
brew update
brew upgrade --cask beholder
```

If you installed Beholder from `JavierGaMa/tap`, Homebrew switches to this tap on `brew update` and asks you to trust it again. Run this once.

```bash
brew trust --cask noriumx/tap/beholder
```

If you installed a DMG through version 1.7.0, replace Beholder in Applications with the new version once. After that you can update in the app. The DMGs are not notarized.

## Android

**Android download** [beholder-0.6.1.apk](https://downloads.noriumx.org/beholder/android-v0.6.1/beholder-0.6.1.apk)

Install the signed APK. If you have version 0.6.0 or earlier, install the new APK over your existing signed release once. Future updates are available in **Settings → App updates**.

## Releases

See [all releases](https://github.com/NoriumX/homebrew-tap/releases) for older builds. The archives, signatures and JSON files are for automatic updates.

The **Update downloads** workflow copies each stable release to `downloads.noriumx.org`, then refreshes the download links and the corresponding manifest. macOS releases also update the cask checksums. Versions up to macOS 1.7.2 and Android 0.6.1 read the manifests in `updates/`, so keep both places. To retry after a failure, run that workflow on `main` with the public tag, such as `macos-v1.7.1` or `android-v0.6.1`.

The upload needs the repository variable `R2_ENDPOINT` and, in the `beholder` environment, the secrets `R2_ACCESS_KEY_ID` and `R2_SECRET_ACCESS_KEY`, from an R2 token limited to **Object Read & Write** on the `noriumx-downloads` bucket.
