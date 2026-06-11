set project_name "lubie_cocacole_at_basys3"
set root_dir [file normalize [file join [file dirname [info script]] ".."]]
set project_dir [file join $root_dir "vivado_project"]
set src_dir [file join $root_dir "src"]
set xdc_dir [file join $root_dir "constraints"]

create_project $project_name $project_dir -part xc7a35tcpg236-1 -force

set_property target_language VHDL [current_project]
set_property simulator_language Mixed [current_project]

add_files -fileset sources_1 [file join $src_dir "scroll_controller.vhd"]
add_files -fileset sources_1 [file join $src_dir "display_mux.vhd"]
add_files -fileset sources_1 [file join $src_dir "window_index.vhd"]
add_files -fileset sources_1 [file join $src_dir "message_rom.vhd"]
add_files -fileset sources_1 [file join $src_dir "sevenseg_decoder.vhd"]
add_files -fileset sources_1 [file join $src_dir "top.vhd"]

add_files -fileset constrs_1 [file join $xdc_dir "basys3.xdc"]

set_property top top [current_fileset]
update_compile_order -fileset sources_1

puts "Project created: $project_name"
puts "Open file: [file join $project_dir $project_name.xpr]"
