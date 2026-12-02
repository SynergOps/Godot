# Catch the Square

Ένα απλό 2D παιχνίδι σε **Godot Engine 4**, σχεδιασμένο για **εκπαιδευτικούς σκοπούς** ως εισαγωγή στην ανάπτυξη παιχνιδιών (Game Development) με **GDScript**.

## Εκπαιδευτικοί Στόχοι

Μέσα από αυτό το project οι φοιτητές εξοικειώνονται με βασικές έννοιες της Godot:

- **Scene Tree & Nodes**: Οργάνωση κόμβων (`Node2D`, `Area2D`, `ColorRect`, `CollisionShape2D`, `Label`).
- **Game Loop & `delta`**: Κίνηση ανεξάρτητη από το frame rate μέσω της `_process(delta)`.
- **Είσοδος Χρήστη (Input)**: Ανάγνωση θέσης ποντικιού με `get_global_mouse_position()`.
- **Ανίχνευση Συγκρούσεων (Collisions)**: Χρήση `Area2D` και `CollisionShape2D`.
- **Σήματα (Signals)**: Σύνδεση του σήματος `area_entered` του `Target` με συνάρτηση στο `Main`.
- **Τυχαιότητα & UI**: Τυχαία τοποθέτηση με `randf_range()` και δυναμική ενημέρωση κειμένου σε `Label`.

---

## Πώς παίζεται

- Μετακίνησε το **ποντίκι** οριζόντια για να ελέγξεις την μπλε μπάρα (`Player`).
- Πιάσε το κόκκινο τετράγωνο (`Target`) που πέφτει από πάνω για να κερδίσεις πόντους.
- Αν το τετράγωνο φτάσει στο κάτω μέρος της οθόνης, επανεμφανίζεται σε νέα τυχαία θέση στην κορυφή.

---

## Δομή Project & Σκηνής

### Αρχεία

| Αρχείο | Περιγραφή |
| --- | --- |
| `project.godot` | Ρυθμίσεις του project της Godot |
| `main.tscn` | Η κύρια σκηνή του παιχνιδιού |
| `main.gd` | Διαχείριση σκορ και χειρισμός σύγκρουσης (`_on_target_area_entered`) |
| `player.gd` | Οριζόντια κίνηση του παίκτη με βάση το ποντίκι |
| `target.gd` | Πτώση του στόχου και επαναφορά (`reset`) σε τυχαία θέση |

### Δέντρο Σκηνής (`main.tscn`)

```text
Main (Node2D) - main.gd
├── ScoreLabel (Label)
├── Player (Area2D) - player.gd
│   ├── ColorRect
│   └── CollisionShape2D
└── Target (Area2D) - target.gd
    ├── ColorRect
    └── CollisionShape2D
```

---

## Εκτέλεση

1. Εγκατέστησε την **Godot Engine 4.7** (ή συμβατή έκδοση 4.x).
2. Κάνε clone **μόνο** τον φάκελο αυτού του παιχνιδιού (χωρίς να κατέβει όλο το repository):
   ```bash
   git clone --filter=blob:none --no-checkout --depth=1 https://github.com/SynergOps/Godot.git
   cd Godot
   git sparse-checkout set --no-cone "/Catch The Square/**"
   git checkout
   ```
3. Άνοιξε την Godot, επίλεξε **Import** και διάλεξε το αρχείο `Catch The Square/project.godot`.
4. Πάτησε **F5** (ή το κουμπί **Play**) για να ξεκινήσει το παιχνίδι.
