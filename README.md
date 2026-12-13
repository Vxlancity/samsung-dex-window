# Samsung DeX im Fenster (Windows)

Samsung DeX auf dem PC – über ein USB-Kabel. DeX läuft auf einem **eigenen Bildschirm**.
Das Telefon bleibt dabei normal nutzbar.

**Warum das nötig ist:** Samsung hat „DeX for PC" eingestellt. Ab One UI 8 rendert DeX
aber auf einem virtuellen Bildschirm. scrcpy erzeugt diesen Bildschirm und schickt das
Bild in ein Fenster. Dieses Tool macht die zwei Schritte automatisch.

## Voraussetzungen

- Windows 10 oder 11
- Samsung-Gerät mit **One UI 8 oder neuer** (Android 16). Ältere Versionen können DeX
  nicht auf einem virtuellen Bildschirm darstellen.
- USB-Kabel für Daten (kein reines Ladekabel)
- **USB-Debugging** am Telefon an: Einstellungen → Telefoninfo → Softwareinformationen →
  7× auf „Buildnummer" tippen, dann in den Entwickleroptionen einschalten.
- Beim ersten Stecken am PC „USB-Debugging zulassen?" am Telefon bestätigen.

## Installation

1. `setup.cmd` doppelklicken. Das lädt scrcpy 5.1 nach `tools\`.
2. `dex.cmd` doppelklicken.

Fertig. Das DeX-Fenster geht auf.

## Befehle

    dex.cmd                    DeX mit 1920x1080 starten
    dex.cmd 2560x1440/200      eigene Auflösung und DPI
    dex.cmd stop               DeX beenden
    dex.cmd status             Gerät und DeX-Status zeigen

Das Fenster schließen beendet DeX genauso.

## So funktioniert es

1. scrcpy startet mit `--new-display` und erzeugt einen virtuellen Bildschirm.
2. `dex-start.ps1` liest dessen Nummer aus dem scrcpy-Log.
3. Dann startet es DeX dort:
   `am start --display <Nummer> -n com.sec.android.app.launcher/com.honeyspace.dexservice.SecondaryLauncher`
4. scrcpy streamt diesen Bildschirm in das Fenster.

Den Paketnamen der DeX-Oberfläche gibt es in der alten Form (`com.sec.android.app.desktoplauncher`)
nicht mehr. Ab One UI 8 sitzt die DeX-Oberfläche im Samsung-Launcher als `SecondaryLauncher`
mit der Kategorie `SECONDARY_HOME`.

## Grenzen

- **Nur One UI 8 oder neuer.** One UI 7 und älter können DeX nicht auf einem virtuellen
  Bildschirm darstellen.
- DeX am PC braucht USB-Debugging. Manche Banking- und Streaming-Apps meckern darüber
  oder zeigen im Fenster ein schwarzes Bild.
- Bleibt das Fenster schwarz: schließen, `dex.cmd stop`, dann `dex.cmd` neu starten.
- Wird ein zweites Fenster geöffnet, schließt das Tool das erste. Zwei Fenster
  gleichzeitig gehen nicht.

## Getestet auf

Galaxy S23 Ultra (SM-S918B), Android 16 / One UI 8, Windows 10 (26300).

## Danke

- [scrcpy](https://github.com/Genymobile/scrcpy) von Genymobile (Apache-2.0). Ohne scrcpy
  geht hier nichts. Das Tool lädt es nur herunter und startet es.
- adb von Google (Teil der Android Platform Tools, kommt mit scrcpy).
- Die Idee „DeX auf einem virtuellen Bildschirm" ist nicht von mir. Sie steht in
  Berichten zu One UI 8.

## Dateien

- `dex.cmd` – Start, Stop, Status (Windows-Batch).
- `dex-start.ps1` – startet scrcpy, liest die Bildschirm-Nummer, startet DeX.
- `setup.cmd` – lädt scrcpy nach `tools\`.
