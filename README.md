# 16X Brains Homebrew tap

Homebrew packages for [DiskUse16x](https://github.com/engrmnaveed/diskuse16x), a free, read-only disk space analyzer: a native Mac app and a terminal explorer for macOS and Linux. It was called Space 16X before 1.0.

Also here: [Display 16X](https://github.com/engrmnaveed/macdisplay-16x), menu bar controls for display resolution, brightness and volume. See [Display 16X](#display-16x) below.

And [GameStudio16x](https://github.com/engrmnaveed/GameStudio16x), a desktop app where you see a game run, steer a coding agent and review what changed. See [GameStudio16x](#gamestudio16x) below.

Add the tap and trust it once. Homebrew 6 and later load casks and formulas only from taps you trust.

```sh
brew tap engrmnaveed/tap
brew trust engrmnaveed/tap
```

## The Mac app

```sh
brew install --cask engrmnaveed/tap/diskuse16x
```

The app is free and open source. It is ad hoc signed and not notarized by Apple, so macOS blocks its first launch until you allow it once:

1. Open DiskUse16x. When macOS says it can't verify the app, click **Done**. Don't click **Move to Trash**, which deletes the app.
2. Open **System Settings → Privacy & Security**.
3. Scroll to **Security**. Below **Allow applications from**, click **Open Anyway** next to the message about DiskUse16x.
4. Enter your password or use Touch ID, then click **Open Anyway** again.

**Open Anyway** appears only after you try to open the app, and for about an hour after that. If it's missing, open the app again and return. To skip this step entirely, install with [one command](https://github.com/engrmnaveed/diskuse16x/blob/main/docs/install.md#install-with-one-command) instead.

Upgrade with `brew upgrade --cask diskuse16x`. Remove the app with `brew uninstall --cask diskuse16x`, and add `--zap` to also remove its preferences.

## The command-line tool

```sh
brew install engrmnaveed/tap/du16x
```

`du16x` installs the Basic edition of the CLI, and `du16x-pro` installs Pro, on macOS and Linux. Both install the commands `diskuse16x` and `du16x`, so Homebrew keeps one edition at a time: uninstall one before installing the other. Upgrade with `brew upgrade du16x` and remove it with `brew uninstall du16x`, with `du16x-pro` for Pro.

## Coming from Space 16X

The `space16x` cask is now `diskuse16x`. `brew update` and `brew upgrade` move you over, and the app keeps your settings and saved scans. macOS sees a new app, so turn on Full Disk Access for **DiskUse16x** again if you use it. See [Upgrading from Space 16X](https://github.com/engrmnaveed/diskuse16x/blob/main/docs/install.md#upgrading-from-space-16x).

## Display 16X

```sh
brew install --cask engrmnaveed/tap/display16x
```

It needs an Apple silicon Mac with macOS 14 or later, and puts **Display 16X.app** in Applications and the `display16x` command in Homebrew's `bin`. It is not notarized by Apple, so macOS blocks its first launch until you allow it in **System Settings → Privacy & Security**, as for DiskUse16x above. The brightness and volume keys also need the Accessibility permission. The [installation guide](https://github.com/engrmnaveed/macdisplay-16x/blob/main/docs/install.md) has the steps, and what each update asks of you, which depends on how the release is signed.

Upgrade with `brew upgrade --cask display16x`. Remove it with `brew uninstall --cask display16x`, after the steps in [Remove Display 16X](https://github.com/engrmnaveed/macdisplay-16x/blob/main/docs/install.md#remove-display-16x), and add `--zap` to also remove its settings.

## GameStudio16x

```sh
brew install --cask engrmnaveed/tap/gamestudio16x
```

It puts **GameStudio16x.app** in Applications, for Apple silicon and Intel Macs. The cask follows the newest release, which today is a pre-release.

The studio does nothing without its engine, which is a separate download on each [release's page](https://github.com/engrmnaveed/GameStudio16x/releases). Unpack it, then on the studio's **Home** click **Choose the engine's program…** and pick the `rwgpu` program inside it.

The app is not notarized by Apple, so macOS blocks its first launch until you allow it in **System Settings → Privacy & Security**, as for DiskUse16x above. To skip this step, install with the one command in the release's text instead.

Upgrade with `brew upgrade --cask gamestudio16x`. Remove it with `brew uninstall --cask gamestudio16x`, and add `--zap` to also remove its settings.

## Maintenance

The [release workflow](https://github.com/engrmnaveed/diskuse16x/blob/main/.github/workflows/publish-cli.yml) renders `Casks/diskuse16x.rb`, `Formula/du16x.rb` and `Formula/du16x-pro.rb` for each version tag and commits them here, and keeps `cask_renames.json` mapping `space16x` to `diskuse16x`. See the [release runbook](https://github.com/engrmnaveed/diskuse16x/blob/main/docs/release.md#homebrew-tap).

Display 16X's [release workflow](https://github.com/engrmnaveed/macdisplay-16x/blob/main/.github/workflows/release.yml) renders `Casks/display16x.rb` for each version tag, commits it here, and then installs it from this tap on a clean Mac. See its [release runbook](https://github.com/engrmnaveed/macdisplay-16x/blob/main/docs/release.md#homebrew-tap).

`Casks/gamestudio16x.rb` is written by hand for each release of GameStudio16x for now, from the release's `.dmg` and the `.sha256` beside it. See its [release runbook](https://github.com/engrmnaveed/GameStudio16x/blob/main/docs/releasing.md).
