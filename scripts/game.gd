extends Node2D

signal give_card(card: int, current_player: int)
signal clear_table()
signal update_cell(cell: int, new_text : String)
signal dic_created()
signal update_menu()
signal clear_menu()

@onready var deal_timer: Timer = $DealTimer
@export var texture: Texture2D
@onready var dic_ready := false
@onready var players_pos = $Card.players_pos

var num_players := 7
var num_humans := 3
var num_bots := 0
var player_names := ["Victor", "Botardo", "Paco", "Pocus", "Cochinillo", "Cuck", "S"]
var players := {}
var starting_money := 5
var deck: Array = []
var playing := true
var current_player := 0
var card_index := 0
var deaths: Array = []

func _ready() -> void:

	give_card.connect($Card.give_card)
	clear_table.connect($Card.clear_table)
	update_cell.connect($CanvasLayer/InGameInfo/InfoMenu/MarginContainer/VBoxContainer/GameStatsMenu.update_cell)
	update_menu.connect($CanvasLayer/InGameInfo/InfoMenu/MarginContainer/VBoxContainer/GameStatsMenu.update_menu)
	clear_menu.connect($CanvasLayer/InGameInfo/InfoMenu/MarginContainer/VBoxContainer/GameStatsMenu.clear_menu)

	GlobalController.num_players = num_players

	for i in num_players:
		players[player_names[i]] = {"money": starting_money, "round_points": 0, "bet": 0}

	bet_choice()
	dic_ready = true
	dic_created.emit()
	auto_round()

func _draw() -> void:
	for i in num_players:
		var pos: Vector2 = players_pos[i]
		draw_texture(texture, pos - texture.get_size() / 2)

func _unhandled_input(event: InputEvent) -> void:

	if playing:

		if event.is_action_pressed("pass"):
			current_player += 1
			if current_player >= num_players:
				current_player -= 1
				playing = false
				round_result()
				dead_checker()
				clear_table.emit()
				bet_choice()
				clear_menu.emit()
				update_menu.emit()
				if num_players > 1:
					auto_round()
				else:
					deaths.append(player_names[0])
					GlobalController.players = players
					GlobalController.deaths = deaths
					get_tree().change_scene_to_file("res://scenes/gameplay/end_game.tscn")

		if event.is_action_pressed("one_more"):
			if players[player_names[current_player]]["round_points"] < 7.5:
				card_index = deck.pop_back()
				players[player_names[current_player]]["round_points"] += card_value(card_index)
				give_card.emit(card_index, current_player)
				update_cell.emit(current_player + num_players * 2 + 3, str(players[player_names[current_player]]["round_points"]))

func auto_round() -> void:
	playing = false
	deck = range(40)
	deck.shuffle()

	for i in num_players:
		card_index = deck.pop_back()
		players[player_names[i]]["round_points"] = 0
		players[player_names[i]]["round_points"] += card_value(card_index)
		give_card.emit(card_index, i)
		update_cell.emit(i + num_players * 2 + 3, str(players[player_names[i]]["round_points"]))
		deal_timer.start()
		await deal_timer.timeout
	play_round()

func play_round() -> void:
	current_player = 0
	playing = true

func card_value(card: int) -> float:
	if card % 10 > 6:
		return 0.5
	else:
		return card % 10 + 1

func bet_choice():
	for i in num_players - 1:
		players[player_names[i]]["bet"] = 5
	players[player_names[num_players - 1]]["bet"] = 0

func round_result():

	var bank = players[player_names[num_players - 1]]
	var new_bank := ""

	for i in num_players - 1:
		var reg = players[player_names[i]]
		var income := -1

		if reg["round_points"] > 7.5:
			if bank["round_points"] > 7.5:
				income = 0
		elif bank["round_points"] > 7.5 or reg["round_points"] > bank["round_points"]:
			income = 1
			if reg["round_points"] == 7.5:
				income = 2
				if new_bank == "":
					new_bank = player_names[i]

		var payment: int = reg["bet"] * income

		if payment > 0:
			payment = mini(payment, bank["money"])

		reg["money"] += payment
		update_cell.emit(i + num_players + 2, str(reg["money"]))
		bank["money"] -= payment
		update_cell.emit(num_players * 2 + 1, str(bank["money"]))

	if new_bank != "":
		bank_switch(new_bank)

func bank_switch(player: String):

	var index = player_names.find(player)
	player_names[index] = player_names[num_players - 1]
	player_names[num_players - 1] = player

func dead_checker():
	var to_delete: Array = []
	for i in num_players:
		if players[player_names[i]]["money"] <= 0:
			to_delete.append(player_names[i])
			deaths.append(player_names[i])
	for i in len(to_delete):
		player_names.erase(to_delete[i])
	num_players -= len(to_delete)

	$Card.set_positions()
	queue_redraw()
