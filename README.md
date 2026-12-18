# HopperLife – Android-App

Groundhopping-Game als Android-App. Das Spiel selbst liegt in `app/src/main/assets/index.html`,
die App zeigt es in einer WebView. Spielstand wird auf dem Handy gespeichert.

## Weg 1: APK automatisch bauen lassen (ohne eigenen PC-Aufwand)

1. Auf github.com ein neues **privates** Repository anlegen, z. B. `hopperlife`.
2. Den Inhalt dieses Ordners hochladen (auch den versteckten Ordner `.github`).
3. Unter **Actions** startet „HopperLife APK bauen“ automatisch (dauert ca. 3–5 Minuten).
4. Danach unter **Releases** die Datei `HopperLife.apk` direkt auf dem Handy herunterladen.
5. Beim Installieren „Installation aus unbekannten Quellen“ für den Browser erlauben.

## Weg 2: Android Studio

1. Ordner in Android Studio öffnen (`File > Open`).
2. `Build > Build App Bundle(s) / APK(s) > Build APK(s)`.
3. Die APK liegt in `app/build/outputs/apk/`.

## Icons ändern

Die Icons entstehen aus den SVG-Dateien in `icons/`. Nach einer Änderung `bash icons/render.sh` ausführen (braucht `rsvg-convert`).

## Updates

Neue Version des Spiels: `app/src/main/assets/index.html` ersetzen und in `app/build.gradle`
`versionCode` um 1 erhöhen. Durch den mitgelieferten Signierschlüssel (`app/hopperlife.keystore`)
lassen sich Updates über die alte Version installieren, ohne dass der Spielstand verloren geht.

**Wichtig:** Den Schlüssel gut aufbewahren und das Repository privat lassen. Für den
Google Play Store solltest du später einen eigenen Schlüssel mit sicherem Passwort anlegen.
