{ config, ... }:
let
  colors = config.lib.stylix.colors;
  opacity = config.stylix.opacity;
  cursor = config.stylix.cursor;
  font = config.stylix.fonts.monospace.name;
  fontsize = config.stylix.fonts.sizes.applications;
in
{
  activeWindowBorderColour = "rgba(${colors.base0D}e6)";
  inactiveWindowBorderColour = "rgba(${colors.base03}11)";
  shadowColour = "rgba(${colors.base00}d4)";
  backgroundColor = "rgb(${colors.base02})";
  fontFamily = font;
  fontSize = fontsize;

  terminal = "foot";
  browser = "zen-beta";
  editor = "zeditor";
  fileExplorer = "foot yazi";

  # ── Input ──
  cursorSize = cursor.size;
  cursorTheme = cursor.name;
  kbOptions = "grp:caps_toggle";
  touchpadDisableTyping = true;
  touchpadScrollFactor = 0.3;

  # ── Layout ──
  windowBorderSize = 3;
  windowGapsIn = 10;
  windowGapsOut = 40;
  workspaceGaps = 20;
  windowRounding = 10;
  singleWindowGapsOut = 20;
  windowOpacity = opacity.desktop;

  # ── Blur ──
  blurEnabled = true;
  blurInputMethods = true;
  blurPasses = 2;
  blurPopups = true;
  blurSize = 8;
  blurSpecialWs = false;
  blurXray = false;

  # ── Shadow ──
  shadowEnabled = true;
  shadowRange = 10;
  shadowRenderPower = 2;

  # ── Media ──
  volumeStep = 10;

  # ── Gestures ──
  gestureFingers = 3;
  gestureFingersMore = 4;
  workspaceSwipeFingers = 4;

  # ── Клавиши (строки, переиспользуются) ──
  kbSession = "SUPER + ALT + Delete";
  kbShowPanels = "SUPER + K";
  kbLock = "SUPER + L";
  kbToggleSpecialWs = "SUPER + S";
  kbCloseWindow = "SUPER + Q";
  kbSystemMonitor = "CTRL + SHIFT + Escape";
  kbMusic = "SUPER + M";
  kbCommunication = "SUPER + D";
  kbTodo = "SUPER + R";
  kbTerminal = "SUPER + T";
  kbBrowser = "SUPER + W";
  kbEditor = "SUPER + C";
  kbFileExplorer = "SUPER + E";
  kbPrevWs = "CTRL + SUPER + left";
  kbNextWs = "CTRL + SUPER + right";
  kbWindowGroupCycleNext = "ALT + Tab";
  kbWindowGroupCyclePrev = "SHIFT + ALT + Tab";
  kbClearNotifs = "CTRL + ALT + C";
  kbRestoreLock = "SUPER + ALT + L";
  kbMoveWindow = "SUPER + Z";
  kbResizeWindow = "SUPER + X";
  kbPinWindow = "SUPER + P";
  kbWindowPip = "SUPER + ALT + Backslash";
  kbWindowFullscreen = "SUPER + F";
  kbWindowBorderedFullscreen = "SUPER + SHIFT + F";
  kbToggleWindowFloating = "SUPER + ALT + Space";
  kbToggleGroup = "SUPER + Comma";
  kbUngroup = "SUPER + U";
  kbGoToWs = "SUPER";
  kbMoveWinToWs = "SUPER + ALT";
}
