set project_name "lubie_cocacole_at_basys3"
set root_dir [file normalize [file join [file dirname [info script]] ".."]]
set project_file [file join $root_dir "vivado_project" "$project_name.xpr"]

open_project $project_file
launch_runs synth_1 -jobs 4
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
puts "Bitstream run finished"
