set project_name lubie_cocacole_at_basys3
set project_dir [file normalize [file join [file dirname [info script]] .. vivado_project]]
set src_dir [file normalize [file join [file dirname [info script]] .. src]]
set xdc_dir [file normalize [file join [file dirname [info script]] .. constraints]]

create_project $project_name $project_dir -part xc7a35tcpg236-1 -force
set_property target_language VHDL [current_project]
add_files [file join $src_dir top.vhd]
add_files -fileset constrs_1 [file join $xdc_dir basys3.xdc]
set_property top top [current_fileset]
update_compile_order -fileset sources_1
