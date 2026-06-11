# lubie_cocacole_at_basys3

VHDL project for Digilent Basys 3, Artix-7 XC7A35T-CPG236-1.

The design scrolls `Lubie Cocacole` on the four-digit seven-segment display.

Controls:

- btnU selects fast scrolling
- btnD selects standard scrolling
- btnR selects left-to-right scrolling
- btnL selects right-to-left scrolling

Project structure:

- src/top.vhd connects the blocks and board ports
- src/scroll_controller.vhd handles speed, direction, scroll timer, and offset
- src/display_mux.vhd refreshes the four display digits and generates an/place
- src/window_index.vhd calculates the visible character index
- src/message_rom.vhd stores the circular message
- src/sevenseg_decoder.vhd converts characters to segment patterns
- constraints/basys3.xdc contains Basys 3 pin constraints
- scripts/create_project.tcl recreates the Vivado project
- scripts/build_bitstream.tcl runs synthesis, implementation, and bitstream generation

Create the project in Vivado Tcl Console:

```tcl
cd C:/path/to/lubie_cocacole_at_basys3
source scripts/create_project.tcl
```

Then open:

```text
vivado_project/lubie_cocacole_at_basys3.xpr
```

No .xpr file is included in this archive. Vivado creates it locally from the Tcl script.
