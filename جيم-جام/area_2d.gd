extends Area2D

# إشعار عند دخول أي جسم لمنطقة الـ Area2D
func _on_Area2D_body_entered(body):
	# التحقق من أن الجسم هو اللاعب (أو أي جسم آخر تريد التفاعل معه)
	if body.is_in_group("player"):  # تأكد أن اللاعب في مجموعة "player"
		# إذا كان اللاعب دخل المنطقة، نقوم بتغيير المشهد
		print("Player entered the area. Changing scene...")
		get_tree().change_scene("res://node_2da.tscn")  # ضع مسار المشهد الثاني هنا
