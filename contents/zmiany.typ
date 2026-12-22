// Ustaw false, aby wyłączyć niebieskie oznaczenia w całej pracy.
#let pokaz-zmiany = true
#let zmiana(body) = if pokaz-zmiany { text(fill: rgb("#0050c8"), body) } else { body }
