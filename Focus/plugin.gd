extends Node

const ID = "com.rosepen.focus"

func start():
	Sidebar.add_tab("Focus", Icons.CHECKBOOK, load(PluginManager.get_plugin_filepath(ID) + "Focus.tscn"), ID)

	var event_ss = InputEventKey.new()
	event_ss.keycode = KEY_ENTER
	event_ss.command_or_control_autoremap = true
	HotkeyManager.register_hotkey("Start stop focus session", "⌘⏎", event_ss, [], ID)

	var event_pu = InputEventKey.new()
	event_pu.keycode = KEY_P
	event_pu.shift_pressed = true
	event_pu.command_or_control_autoremap = true
	HotkeyManager.register_hotkey("Pause unpause focus session", "⌘⇧P", event_pu, [], ID)

	var event_cp = InputEventKey.new()
	event_cp.keycode = KEY_N
	event_cp.shift_pressed = true
	event_cp.command_or_control_autoremap = true
	HotkeyManager.register_hotkey("Create focus project", "⌘⇧N", event_cp, [], ID)

	var event_eg = InputEventKey.new()
	event_eg.keycode = KEY_S
	event_eg.shift_pressed = true
	event_eg.command_or_control_autoremap = true
	HotkeyManager.register_hotkey("Edit focus goal", "⌘⇧P", event_eg, [], ID)

	var event_sp = InputEventKey.new()
	event_sp.keycode = KEY_P
	event_sp.shift_pressed = true
	HotkeyManager.register_hotkey("Select attached project", "⇧P", event_sp, [], ID)

	Debug.log("Loaded!", ID)

func stop():
	Debug.log("Unloading", ID)
	Sidebar.remove_tab(ID)

	if InputMap.has_action("start_stop_focus_session"):
		InputMap.erase_action("start_stop_focus_session")
	if InputMap.has_action("pause_unpause_focus_session"):
		InputMap.erase_action("pause_unpause_focus_session")
	if InputMap.has_action("create_focus_project"):
		InputMap.erase_action("create_focus_project")
	if InputMap.has_action("edit_focus_goal"):
		InputMap.erase_action("edit_focus_goal")
	if InputMap.has_action("select_attached_project"):
		InputMap.erase_action("select_attached_project")

	if CommandBar.command_exists(ID + "/Start Session"):
		CommandBar.remove_command(ID + "/Start Session")
	if CommandBar.command_exists(ID + "/Stop Session"):
		CommandBar.remove_command(ID + "/Stop Session")
	if CommandBar.command_exists(ID + "/Pause Session"):
		CommandBar.remove_command(ID + "/Pause Session")
	if CommandBar.command_exists(ID + "/Resume Session"):
		CommandBar.remove_command(ID + "/Resume Session")
