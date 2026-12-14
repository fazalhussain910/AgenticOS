// Agentic OS default desktop: a slim top bar (menu, app menu, tray, clock, search)
// and a floating, centred dock at the bottom (macOS-style).

// ---------- top bar ----------
var top = new Panel;
top.location = "top";
top.height = 2 * Math.floor(gridUnit * 1.6 / 2);

var kickoff = top.addWidget("org.kde.plasma.kickoff");
kickoff.currentConfigGroup = ["General"];
kickoff.writeConfig("icon", "/usr/share/pixmaps/agentic-os-logo.svg");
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
    "applications:org.gnome.Ptyxis.desktop",
    "applications:steam.desktop",
    "applications:io.github.kolunmi.Bazaar.desktop",
    "applications:systemsettings.desktop"
]);
tasks.writeConfig("iconSpacing", 2);

// ---------- wallpaper on every desktop ----------
desktopsForActivity(currentActivity()).forEach(function (d) {
    d.wallpaperPlugin = "org.kde.image";
    d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    d.writeConfig("Image", "file:///usr/share/wallpapers/AgenticOS/");
});
