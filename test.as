.set HSTBASE, 0xF0E00000
.set HSTADRL, 0xF0E00000
.set HSTADRH, 0xF0E00002
.set HSTDATA, 0xF0E00004
.set HSTCTRL, 0xF0E00006

  move.l #HSTADRL, %a0
  move.l #HSTADRH, %a1
  move.l #HSTDATA, %a2
  move.l #HSTCTRL, %a3
  move.w #0x0000, (%a0)
  move.w #0x0200, (%a1)
  move.w #0x0800, (%a3)
  move.w #0x7FFF, %d0
  move.w #0x8, %d1
write:
  move.w %d0, (%a2)
  dbra %d0, write
  dbra %d1, write
  trap #15
  .short 0x0063
