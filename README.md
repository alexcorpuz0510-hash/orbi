# Orbi

Your documents, money, dates, notes and files in one private place.

Orbi is a personal life organizer:

- **Home:** total funds, spending, savings, emergency fund, loans left, upcoming payments and events
- **Finance:** cards and accounts, transactions, transfers, loans (including ones relatives use in your name), bills, budgets, payday plan, money owed to you
- **Documents:** IDs, certificates and other records, with expiry reminders and attached files
- **Calendar:** events, multi-day events, due dates and document expiry in one view
- **Notes:** a vault for notes and logins, encrypted with a master password (AES-GCM), plus a Files library for photos, videos and any other file
- **Classes:** a weekly class schedule for teachers and students, with an alert and sound before each class
- **Orbi bot:** a little robot that walks around the screen and reminds you about payments, events and expiring documents. Say "Hey Orbi" hands-free, or talk to it by voice or text ("What's my next class?", "Remind me to check papers at 4pm"). Change its name, look, color and messages in Settings
- **Extras:** multiple users, joint accounts, a PIN lock, day and night mode, backup and restore

## Install on your iPad or phone

1. Open the Orbi website (see "Put it online" below) in **Safari**.
2. Tap **Share**, then **Add to Home Screen**.
3. Orbi opens full screen like a normal app and works offline.

On Android, open the site in Chrome and tap **Install app**. On a computer, Chrome and Edge show an install icon in the address bar.

## Android app (APK)

Every update builds an Android app automatically (see `.github/workflows/android.yml`).
Download **Orbi.apk** from the latest release: https://github.com/alexcorpuz0510-hash/orbi/releases/latest

On your Android phone, open the file and allow **Install unknown apps** for your browser if asked.

Every build is signed with the same development key (`android-assets/debug.keystore`, the standard Android debug password `android`), so a newer Orbi.apk installs over the old one and keeps your data. Because that key is public, only install Orbi.apk from this repository's Releases page.

## Put it online with GitHub Pages

1. Push this folder to a GitHub repository.
2. In the repository, go to **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**, pick `main` and `/ (root)`, then **Save**.
4. After a minute your app is live at `https://<your-username>.github.io/<repo-name>/`.

GitHub Pages on a free account needs a **public** repository. The code has no personal data in it, but anyone with the link can open an empty copy of the app.

## Orbi accounts (sync on every device)

Orbi can sync your data and files across your iPhone, iPad, Android and computer with a free Supabase account:

1. Create a free account at https://supabase.com and a new project called **orbi**.
2. In the project, open **SQL Editor → New query**, paste everything from `supabase-setup.sql`, and tap **Run**.
3. Open **Project Settings → API** and copy the **Project URL** and the **anon public** key into `config.js`.
4. In Orbi, go to **Settings → Orbi account** and create your account. Sign in with the same email on every device.

## Where your data lives

In this installed version, everything stays **on your device**, inside the browser's storage for the Orbi site:

- Your records are kept in local storage.
- Your files are kept in the browser's cache storage, which is served back by the service worker (`sw.js`).
- Nothing is uploaded to GitHub or any server.

This means:

- Each device has its own data; there is no sync between devices.
- Deleting Safari website data for the site, or removing the app, erases your data. Use **Settings → Backup** regularly and keep the backup file somewhere safe. (The backup holds your records but not your files.)
- iPhone and iPad may clear storage for web apps that are not on the Home Screen and haven't been opened for a few weeks. Adding Orbi to the Home Screen avoids this.

The version inside Claude syncs privately to your Claude account instead.

## Updating

`src/index.html` is the app as built in Claude. To rebuild the installable version:

```
python3 build.py src/index.html
```

This writes `index.html` with the install and offline extras added. Bump `SHELL` in `sw.js` (for example `orbi-shell-v2`) when you publish an update, so installed copies refresh.

## Files

| File | What it is |
| --- | --- |
| `index.html` | The installable app |
| `src/index.html` | Source, as built in Claude |
| `build.py` | Turns the source into the installable app |
| `sw.js` | Offline support and on-device file storage |
| `manifest.webmanifest` | App name, colors and icons for installing |
| `icons/` | App icons |
