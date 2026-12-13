# Code signing policy

**Status:** releases are not signed yet. The project is preparing to apply to the SignPath Foundation, which signs open source programs for free.

Once the application is approved, this will apply to signed releases:

> Free code signing provided by [SignPath.io](https://about.signpath.io), certificate by [SignPath Foundation](https://signpath.org).

## Roles

- Committers and reviewers: [DablyaOfficial](https://github.com/DablyaOfficial)
- Approvers: [DablyaOfficial](https://github.com/DablyaOfficial)

## Rules

- Only files built from this repository are signed: `To Picture.exe` and the installer. Signed builds will be made by GitHub Actions, not on a personal computer.
- Changes from other people are reviewed before they are merged.
- Every signing request is approved by hand.
- yt-dlp and FFmpeg are included unmodified, as published by their authors, and yt-dlp updates itself from its own releases. They are not signed by this project; see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Privacy

See the [privacy policy](PRIVACY.md).

## Changes to the system

The installer needs no administrator rights. It adds the app to the Start menu and, if you keep the option checked, a registry entry that lets the browser extension reach the app. To remove the app, use **Settings → Apps** in Windows.

## Report a problem

If you think a signed file breaks these rules, [open an issue](https://github.com/DablyaOfficial/to-picture/issues) or write to support@signpath.io.
