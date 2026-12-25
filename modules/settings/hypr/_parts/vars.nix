{ config, ... }:
let
  c = config.lib.stylix.colors;
in
{
  # ── Цвета (base16 из Stylix → caelestia-маппинг) ──
  # base00 = background, base02 = surfaceContainer, base03 = outlineVariant,
  # base05 = onSurface, base0D = primary (accent), base08 = red
  activeWindowBorderColour   = "rgba(${c.base0D}e6)";
  inactiveWindowBorderColour = "rgba(${c.base03}11)";
  shadowColour               = "rgba(${c.base00}d4)";
  backgroundColor            = "rgb(${c.base02})";  # для misc.background_color

  # ── Приложения ──
  terminal     = "foot";
  browser      = "firefox";
  editor       = "codium";
  fileExplorer = "thunar";

  # ── Input ──
  cursorSize            = 24;
  cursorTheme           = "Sweet-cursors";
  kbOptions             = "grp:caps_toggle";
  touchpadDisableTyping = true;
  touchpadScrollFactor  = 0.3;

  # ── Layout ──
  windowBorderSize    = 3;
  windowGapsIn        = 10;
  windowGapsOut       = 40;
  workspaceGaps       = 20;
  windowRounding      = 10;
  singleWindowGapsOut = 20;
  windowOpacity       = 0.95;

  # ── Blur ──
  blurEnabled      = true;
  blurInputMethods = true;
  blurPasses       = 2;
  blurPopups       = true;
  blurSize         = 8;
  blurSpecialWs    = false;
  blurXray         = false;

  # ── Shadow ──
  shadowEnabled     = true;
  shadowRange       = 20;
  shadowRenderPower = 3;

  # ── Media ──
  volumeStep = 10;

  # ── Gestures ──
  gestureFingers        = 3;
  gestureFingersMore    = 4;
  workspaceSwipeFingers = 4;

  # ── Клавиши (строки, переиспользуются) ──
  kbSession                  = "SUPER + ALT + Delete";
  kbShowPanels               = "SUPER + K";
  kbLock                     = "SUPER + L";
  kbToggleSpecialWs          = "SUPER + S";
  kbCloseWindow              = "SUPER + Q";
  kbSystemMonitor            = "CTRL + SHIFT + Escape";
  kbMusic                    = "SUPER + M";
  kbCommunication            = "SUPER + D";
  kbTodo                     = "SUPER + R";
  kbTerminal                 = "SUPER + T";
  kbBrowser                  = "SUPER + W";
  kbEditor                   = "SUPER + C";
  kbFileExplorer             = "SUPER + E";
  kbPrevWs                   = "CTRL + SUPER + left";
  kbNextWs                   = "CTRL + SUPER + right";
  kbWindowGroupCycleNext     = "ALT + Tab";
  kbWindowGroupCyclePrev     = "SHIFT + ALT + Tab";
  kbClearNotifs              = "CTRL + ALT + C";
  kbRestoreLock              = "SUPER + ALT + L";
  kbMoveWindow               = "SUPER + Z";
  kbResizeWindow             = "SUPER + X";
  kbPinWindow                = "SUPER + P";
  kbWindowPip                = "SUPER + ALT + Backslash";
  kbWindowFullscreen         = "SUPER + F";
  kbWindowBorderedFullscreen = "SUPER + SHIFT + F";
  kbToggleWindowFloating     = "SUPER + ALT + Space";
  kbToggleGroup              = "SUPER + Comma";
  kbUngroup                  = "SUPER + U";
  kbGoToWs                   = "SUPER";
  kbMoveWinToWs              = "SUPER + ALT";
}
