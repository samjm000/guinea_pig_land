extends RefCounted

const LEGACY_PATH := "user://carrot-route.cfg"
const FORMAT := 1

var directory := "user://worlds"


func list_worlds() -> Array[Dictionary]:
	var worlds: Array[Dictionary] = []
	for file in DirAccess.get_files_at(directory):
		if file.get_extension() != "cfg":
			continue
		var path := directory.path_join(file)
		var data := ConfigFile.new()
		var error := data.load(path)
		var readable: bool = error == OK and data.get_value("world", "version", 0) == FORMAT
		worlds.append({
			"path": path,
			"name": data.get_value("world", "name", file.get_basename()) if readable else file.get_basename(),
			"readable": readable,
			"fed": data.get_value("care", "fed", false) if readable else false,
			"modified": FileAccess.get_modified_time(path),
		})
	worlds.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if a.modified == b.modified:
			return a.path < b.path
		return a.modified > b.modified)
	return worlds


func create_world(title: String, starting_care: ConfigFile = null) -> Dictionary:
	var name := title.strip_edges()
	if name.is_empty() or name.length() > 32:
		return {"error": ERR_INVALID_PARAMETER}
	var error := DirAccess.make_dir_recursive_absolute(directory)
	if error != OK:
		return {"error": error}
	var file := Crypto.new().generate_random_bytes(16).hex_encode() + ".cfg"
	if starting_care != null:
		file = "imported-carrot-route.cfg"
	var path := directory.path_join(file)
	if FileAccess.file_exists(path):
		return {"error": ERR_ALREADY_EXISTS}
	var data := ConfigFile.new()
	data.set_value("world", "version", FORMAT)
	data.set_value("world", "name", name)
	data.set_value("care", "fed", starting_care != null and starting_care.get_value("care", "fed", false) == true)
	data.set_value("care", "carrot", starting_care != null and starting_care.get_value("care", "carrot", false) == true)
	error = write(path, data)
	return {"error": error, "path": path, "name": name}


static func write(path: String, data: ConfigFile) -> Error:
	var pending := path + ".tmp"
	var error := data.save(pending)
	if error == OK:
		error = DirAccess.rename_absolute(pending, path)
	return error
