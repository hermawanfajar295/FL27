extends SceneTree
## Jalankan: godot --headless --path . --script res://tests/run_tests.gd
## Tes dasar database + save system. Hasil: exit code 0 = lulus.

var failed := 0


func _check(cond: bool, msg: String) -> void:
	if cond:
		print("PASS  ", msg)
	else:
		print("FAIL  ", msg)
		failed += 1


func _initialize() -> void:
	var f := FileAccess.open("res://database/teams.json", FileAccess.READ)
	_check(f != null, "teams.json bisa dibuka")
	if f != null:
		var d = JSON.parse_string(f.get_as_text())
		_check(typeof(d) == TYPE_DICTIONARY and d["teams"].size() >= 2, "teams.json valid, >= 2 tim")
		for t in d["teams"]:
			for k in ["id", "name", "short", "rating", "kit_main", "kit_second", "gk_main", "gk_second"]:
				_check(t.has(k), "tim %s punya field %s" % [t.get("id", "?"), k])
	var ss = load("res://scripts/core/save_system.gd").new()
	DirAccess.make_dir_recursive_absolute("user://saves/")
	var data := {"career": {"player": {"name": "Tes", "position": "ST", "level": 1}, "stats": {"matches": 0, "goals": 0}}}
	_check(ss.save_slot(3, data), "save_slot menulis file")
	var r: Dictionary = ss.load_slot(3)
	_check(r["ok"] and r["data"]["career"]["player"]["name"] == "Tes", "load_slot membaca kembali data")
	ss.save_slot(3, data)  # membuat .bak
	var fw := FileAccess.open(ss.slot_path(3), FileAccess.WRITE)
	fw.store_string("rusak")
	fw.close()
	var r2: Dictionary = ss.load_slot(3)
	_check(r2["ok"] and r2["recovered"], "save rusak dipulihkan dari backup")
	_test_database()
	_test_season()
	_test_market()
	_test_national()
	quit(1 if failed > 0 else 0)


func _test_database() -> void:
	var db = load("res://scripts/core/database.gd").new()
	db.load_all()
	_check(db.squads.size() >= 55, "database memuat >= 55 skuad (%d)" % db.squads.size())
	_check(db.best_xi("mancity").size() == 11, "best_xi mancity = 11 pemain")
	var bad := {"format": 1, "version": 999, "squads": {"tidak_ada": {"players": []}}}
	_check(db.validate_package(bad).size() > 0, "paket tidak valid ditolak")
	_check(db.validate_package({"format": 1, "version": 0}).size() > 0, "versi lama ditolak")
	var ok := {"format": 1, "version": 999, "transfers": [{"status": "rumour", "player_id": "x", "from": "a", "to": "b"}]}
	_check(db.validate_package(ok).size() == 0, "paket minimal valid diterima validasi")
	db.free()


func _test_season() -> void:
	var S = load("res://scripts/core/season.gd")
	var sea: Dictionary = S.create("mancity")
	_check(sea["rounds"].size() == 38, "musim Premier League = 38 putaran (%d)" % sea["rounds"].size())
	_check(sea["table"].size() == 20, "20 klub di klasemen")
	_check(not S.next_fixture(sea).is_empty(), "klub pengguna punya laga di putaran 1")
	S.play_round(sea, 2, 1)
	_check(sea["round"] == 1 and sea["results"].size() == 10, "play_round memainkan 10 laga")
	var rows: Array = S.sorted_table(sea)
	_check(rows.size() == 20 and rows[0]["pos"] == 1, "klasemen terurut")
	for i in 37:
		S.play_round(sea)
	_check(S.finished(sea), "musim selesai setelah 38 putaran")
	var total := 0
	for r in S.sorted_table(sea):
		total += int(r["p"])
	_check(total == 20 * 38, "setiap klub main 38 laga")


func _test_market() -> void:
	var M = load("res://scripts/core/transfer_market.gd")
	var c: Dictionary = Game.create_career("Tes", "ST", 9, "mancity")
	_check(c["contract"]["wage_weekly"] >= 500 and M.player_value(c) > 0, "kontrak awal & nilai pasar valid")
	var rng := RandomNumberGenerator.new()
	rng.seed = 7
	for i in 40:
		M.update_after_round(c, rng)
	_check(c["offers"].size() > 0, "tawaran terbentuk setelah beberapa putaran (%d)" % c["offers"].size())
	for o in c["offers"]:
		_check(o["status"] != "official", "tawaran baru tidak langsung resmi")
	for r in c["rumours"]:
		_check(r["status"] == "rumour", "rumor tetap berstatus rumour")
	var target := {}
	for o in c["offers"]:
		if o["status"] == "negotiation" and o["type"] == "permanent":
			target = o
			break
	if not target.is_empty():
		M.negotiate(c, target, 0, rng)
		_check(target["status"] == "agreement", "terima langsung -> sepakat")
		var old: String = c["club_id"]
		var msg: String = M.complete(c, target)
		_check(target["status"] == "official" and c["club_id"] != old, "transfer resmi mengganti klub: " + msg)
		_check(c["transfers"].size() == 1, "riwayat transfer tercatat")


func _test_national() -> void:
	_check(Game.national_ids.size() >= 20, "tim nasional dimuat (%d)" % Game.national_ids.size())
	var c: Dictionary = Game.create_career("Tes", "ST", 9, "mancity", "nt_idn")
	_check(c["nat"]["country"] == "nt_idn" and c["nat"]["group"]["rounds"].size() == 6, "grup kualifikasi 4 tim = 6 putaran")
	c["nat"]["pending"] = true
	var fx: Dictionary = Game.SeasonScript.next_fixture(c["nat"]["group"])
	_check(not fx.is_empty(), "timnas punya laga di grup")
	c["nat"]["pending_opp"] = fx["away"] if fx["user_home"] else fx["home"]
	var ms: Dictionary = Game.NatScript.match_setup(c)
	_check(ms["mode"] == "national" and ms["home"] == "nt_idn", "match_setup timnas valid")
	Game.NatScript.apply_result(c, 1, 0, 2, 1)
	_check(c["nat"]["caps"] == 1 and c["nat"]["goals"] == 1 and not c["nat"]["pending"], "caps/gol timnas tercatat")
	_check(Game.team_ids.size() > 0 and not Game.team_ids.has("nt_idn"), "tim nasional tidak masuk daftar klub")
