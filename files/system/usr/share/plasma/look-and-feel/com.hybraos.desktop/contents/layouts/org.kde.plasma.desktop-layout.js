// Hybra OS default desktop: a slim top bar (menu, app menu, tray, clock, search)
// and a floating, centred dock at the bottom (macOS-style).

// ---------- top bar ----------
var top = new Panel;
top.location = "top";
top.height = 2 * Math.floor(gridUnit * 1.6 / 2);

// Launchpad-style full-screen app grid (KDE "Application Dashboard"), opened by the Win key
var kickoff = top.addWidget("org.kde.plasma.kickerdash");
kickoff.currentConfigGroup = ["General"];
kickoff.writeConfig("icon", "/usr/share/pixmaps/hybra-os-logo.png");
kickoff.currentConfigGroup = ["Shortcuts"];
kickoff.writeConfig("global", "Alt+F1");

top.addWidget("org.kde.plasma.appmenu");
top.addWidget("org.kde.plasma.panelspacer");
top.addWidget("org.kde.plasma.systemtray");
top.addWidget("org.kde.plasma.marginsseparator");
top.addWidget("org.kde.plasma.digitalclock");
top.addWidget("org.kde.milou");

// ---------- floating dock ----------
var dock = new Panel;
dock.location = "bottom";
dock.lengthMode = "fit";
dock.alignment = "center";
dock.hiding = "dodgewindows";
dock.floating = true;
dock.height = 2 * Math.floor(gridUnit * 4 / 2);

var tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
    "preferred://filemanager",
    "preferred://browser",
    "applications:org.kde.konsole.desktop",
    "applications:steam.desktop",
    "applications:io.github.kolunmi.Bazaar.desktop",
    "applications:systemsettings.desktop"
]);
tasks.writeConfig("iconSpacing", 2);

// ---------- macOS-style desktop widgets (top-left): big clock + music player ----------
var desks = desktopsForActivity(currentActivity());
if (desks.length > 0) {
    var home = desks[0];
    var g = gridUnit;
    var clock = home.addWidget("org.kde.plasma.digitalclock", 2 * g, 3 * g, 11 * g, 6 * g);
    clock.currentConfigGroup = ["Appearance"];
    clock.writeConfig("showDate", true);
    clock.writeConfig("dateFormat", "longDate");
    home.addWidget("org.kde.plasma.mediacontroller", 2 * g, 10 * g, 18 * g, 7 * g);
}

// ---------- wallpaper on every desktop ----------
desktopsForActivity(currentActivity()).forEach(function (d) {
    d.wallpaperPlugin = "org.kde.image";
    d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    d.writeConfig("Image", "file:///usr/share/wallpapers/HybraOS/");
});
