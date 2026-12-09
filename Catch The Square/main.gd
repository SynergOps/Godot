# Το script επεκτείνει τον κόμβο Node2D (βασικός 2D κόμβος της σκηνής)
extends Node2D

# Μεταβλητή που αποθηκεύει το τρέχον σκορ του παίκτη, ξεκινώντας από το 0
var score = 0

# Συνάρτηση που εκτελείται όταν το Target συγκρουστεί με κάποιο άλλο Area2D (π.χ. τον Player)
func _on_target_area_entered(area: Area2D) -> void:
	# Αυξάνει το σκορ κατά 1
	score += 1
	# Ενημερώνει το κείμενο του κόμβου ScoreLabel μετατρέποντας το score σε συμβολοσειρά (string)
	$ScoreLabel.text = "Score: " + str(score)
	# Καλεί τη μέθοδο reset() του κόμβου Target για να επανεμφανιστεί στην κορυφή
	$Target.reset()
