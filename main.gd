extends Control

var quiz := [
    {"kana": "あ", "answer": "a", "choices": ["a", "i", "u"]},
    {"kana": "い", "answer": "i", "choices": ["e", "i", "o"]},
    {"kana": "う", "answer": "u", "choices": ["u", "a", "e"]},
    {"kana": "え", "answer": "e", "choices": ["o", "e", "i"]},
    {"kana": "お", "answer": "o", "choices": ["a", "u", "o"]}
]
var question := -1
var message := "Masuk ke Toko Donat untuk belajar Hiragana."
var score := 0

func _ready() -> void:
    render()

func add_label(parent: Control, value: String, position_xy: Vector2, size_px: int) -> void:
    var l := Label.new()
    l.text = value
    l.position = position_xy
    l.add_theme_font_size_override("font_size", size_px)
    l.add_theme_color_override("font_color", Color("#243a55"))
    parent.add_child(l)

func render() -> void:
    for child in get_children():
        remove_child(child)
        child.queue_free()
    var bg := ColorRect.new()
    bg.color = Color("#e3f4fb")
    bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(bg)
    add_label(self, "JAPAN SINAU - KOTA HIRAGANA", Vector2(220, 25), 30)
    shop(Vector2(80, 145), Vector2(320, 220), Color("#f3b2a1"), "ドーナツや", "Toko Donat", true)
    shop(Vector2(570, 165), Vector2(260, 200), Color("#9cdbb1"), "ジュースや", "Toko Jus", false)
    add_label(self, message, Vector2(90, 420), 20)
    if question >= 0:
        var panel := Panel.new()
        panel.position = Vector2(335, 70)
        panel.size = Vector2(300, 330)
        add_child(panel)
        add_label(panel, "Misi Toko Donat", Vector2(38, 16), 22)
        add_label(panel, quiz[question]["kana"], Vector2(115, 65), 72)
        for i in range(3):
            var b := Button.new()
            b.text = quiz[question]["choices"][i]
            b.position = Vector2(15 + 95 * i, 195)
            b.size = Vector2(85, 50)
            panel.add_child(b)
            var chosen: String = b.text
            b.pressed.connect(func(): answer(chosen))
        add_label(panel, "Skor: %d/5" % score, Vector2(90, 270), 20)

func shop(pos: Vector2, dimensions: Vector2, color: Color, jp: String, id: String, active: bool) -> void:
    var panel := Panel.new()
    panel.position = pos
    panel.size = dimensions
    var style := StyleBoxFlat.new()
    style.bg_color = color
    style.corner_radius_top_left = 42 if active else 3
    style.corner_radius_top_right = 42 if active else 3
    style.border_width_bottom = 8
    style.border_color = Color("#52657a")
    panel.add_theme_stylebox_override("panel", style)
    add_child(panel)
    var name_label := Label.new()
    name_label.text = jp
    name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    name_label.position = Vector2(0, 25)
    name_label.size = Vector2(dimensions.x, 48)
    name_label.add_theme_font_size_override("font_size", 28)
    name_label.add_theme_color_override("font_color", Color("#243a55"))
    panel.add_child(name_label)
    add_label(panel, id, Vector2(45, 85), 21)
    var button := Button.new()
    button.text = "MASUK" if active else "SEGERA HADIR"
    button.disabled = not active
    button.position = Vector2(40, dimensions.y - 70)
    button.size = Vector2(dimensions.x - 80, 45)
    panel.add_child(button)
    if active:
        button.pressed.connect(func(): question = 0; score = 0; message = "Pilih bunyi huruf yang benar."; render())

func answer(chosen: String) -> void:
    if chosen != quiz[question]["answer"]:
        message = "Belum tepat. Coba lagi!"
    else:
        score += 1
        question += 1
        message = "Bagus! Jawaban benar."
        if question == quiz.size():
            question = -1
            message = "Misi selesai! Skor %d/5. Toko Jus segera hadir." % score
    render()
