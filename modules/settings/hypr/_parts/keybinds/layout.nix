{ vars, ... }:
[
  {
    key = vars.kb.layout.resize.shrink;
    handler = "hl.dsp.layout('splitratio -0.1')";
    repeating = true;
  }
  {
    key = vars.kb.layout.resize.grow;
    handler = "hl.dsp.layout('splitratio +0.1')";
    repeating = true;
  }
]
