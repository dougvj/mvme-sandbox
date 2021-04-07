.set HSTBASE, 0xF0E00000
.set HSTADRL, 0x0
.set HSTADRH, 0x2
.set HSTDATA, 0x4
.set HSTCTRL, 0x6

  move.l #HSTBASE, %a0
  move.w #0x0000, HSTADRL(%a0)
  move.w #0x0200, HSTADRH(%a0)
  move.w #0x0800, HSTCTRL(%a0)
  move.w #0x7FFF, %d0
  move.w #0x8, %d1
write:
  move.w %d0, HSTDATA(%a0)
  dbra %d0, write
  dbra %d1, write
  trap #15
  .short 0x0063
