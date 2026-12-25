{ vars, hl, ... }:
[
  {
    key = vars.kbTerminal;
    handler = hl.dsp.exec_cmd "app2unit -- ${vars.terminal}";
  }
  {
    key = vars.kbBrowser;
    handler = hl.dsp.exec_cmd "app2unit -- ${vars.browser}";
  }
  {
    key = vars.kbEditor;
    handler = hl.dsp.exec_cmd "app2unit -- ${vars.editor}";
  }
  {
    key = vars.kbFileExplorer;
    handler = hl.dsp.exec_cmd "app2unit -- ${vars.fileExplorer}";
  }
  {
    key = "SUPER + G";
    handler = hl.dsp.exec_cmd "app2unit -- github-desktop";
  }
  {
    key = "SUPER + ALT + E";
    handler = hl.dsp.exec_cmd "app2unit -- nemo";
  }
  {
    key = "CTRL + ALT + Escape";
    handler = hl.dsp.exec_cmd "app2unit -- qps";
  }
  {
    key = "CTRL + ALT + V";
    handler = hl.dsp.exec_cmd "app2unit -- pavucontrol";
  }
  {
    key = "SUPER + F1";
    handler = hl.dsp.exec_cmd "hyprkcs";
  }
  {
    key = "SUPER + SPACE";
    handler = hl.dsp.exec_cmd "fuzzel";
  }
  {
    key = "SUPER + SHIFT + SPACE";
    handler = hl.dsp.exec_cmd "caelestia shell drawers toggle launcher";
  }
  {
    key = vars.kbSystemMonitor;
    handler = hl.dsp.exec_cmd "caelestia toggle sysmon";
  }
  {
    key = vars.kbMusic;
    handler = hl.dsp.exec_cmd "caelestia toggle music";
  }
  {
    key = vars.kbCommunication;
    handler = hl.dsp.exec_cmd "caelestia toggle communication";
  }
  {
    key = vars.kbTodo;
    handler = hl.dsp.exec_cmd "caelestia toggle todo";
  }
]
