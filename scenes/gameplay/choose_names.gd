extends VBoxContainer

func name_boxes():
	for i in %ChoosePlayers.users:
		create_box(true)

	for j in %ChoosePlayers.bots:
		create_box(false)

func create_box(editable: bool):
	var b = TextEdit.new()
	b.editable = editable
	b.placeholder_text = "Ej"
