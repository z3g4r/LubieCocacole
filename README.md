# basys3_lubie_cocacole_vhdl

Target: Digilent Basys 3, Vivado part `xc7a35tcpg236-1`.

No `.xpr` file is included. Open Vivado, set the Tcl Console directory to this folder, and run:

```tcl
source scripts/create_project.tcl
```

The project uses VHDL only for the top design.

The design scrolls `Lubie Cocacole` across the four active-low seven-segment digits.

Controls:

- `btnU`: fast scroll
- `btnD`: standard scroll
- `btnR`: left-to-right scroll
- `btnL`: right-to-left scroll

Default mode is standard speed and left-to-right scrolling.
