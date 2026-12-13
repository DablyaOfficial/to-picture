# Privacy policy

To Picture has no accounts, no analytics, no ads and no server of its own. The developer receives nothing from your computer.

## What the app connects to

| When | Where | What for |
|---|---|---|
| You paste a link or start a download | the site in the link, and the servers it uses for video and thumbnails | to show the preview and download the file |
| About once a day, and after some download errors | GitHub, through the bundled yt-dlp | to update yt-dlp, which breaks often when sites change |
| Only if you turn on “Sponsor segments” | the [SponsorBlock](https://sponsor.ajay.app) service | to find sponsor segments in the YouTube video |

These services see your IP address, like any site you open, and have their own privacy policies. If you set a proxy, the app passes it to the tools that make these connections.

## Sign-in data (cookies)

Some sites show a video only to signed-in users. The app can use your sign-in in three ways:

- **Browser extension.** When you click its button or menu item, it sends the link and the cookies that belong to the linked site (including its parent domain and subdomains) to the app on your computer. It sends nothing until you click.
- **Firefox.** If a site asks for sign-in and you have a Firefox profile on this computer, the app tries the cookies from that profile by itself, without asking. You can also choose Firefox in Settings to use them every time.
- **A cookies.txt file** that you choose in Settings. The app works with a copy.

The app sends cookies only to the sites they belong to. The sign-in received from the extension is kept on your computer, encrypted for your Windows account.

Unencrypted copies exist for a short time:

- The extension hands the link and cookies over through a file in the `inbox` folder of the app data. The app deletes the file as soon as it reads it. If the app cannot start, the file stays until the next start.
- While the app works with a link, a copy of the cookies is in your Windows temp folder. It is removed afterwards; if the app crashes, it is removed at a later start, once it is at least two days old.

## What is stored and how to delete it

Settings (including the proxy address, with its password if you entered one) and the saved sign-in are in `%APPDATA%\ToPicture` (portable version: the `data` folder next to the app). Uninstalling the app does not remove this folder. To erase the data, delete the folder; to erase only the saved sign-in, close the app and delete `logins.dat`.

## Questions

[Open an issue](https://github.com/DablyaOfficial/to-picture/issues). Please don't post cookies, passwords or private links there.
