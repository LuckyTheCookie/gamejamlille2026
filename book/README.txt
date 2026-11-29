INTERACTIVE BOOK FOR GODOT 4 - made with Book Page Turn Maker 1.2 (antahonist.itch.io)

1. Copy the folder "book" into your project root (res://book/).
2. Instance Book.tscn anywhere (it is an AnimatedSprite2D, pixel-sharp, scale 2).
3. Run: the book opens, click the right half or press Right to turn forward,
   the left half or Left to turn back.

From code:  $Book.next_page()  $Book.prev_page()  $Book.go_to(3)  $Book.close_book()  $Book.open_book()
Signal:     page_changed(spread)  - show your own buttons, sounds or text when the spread changes.

3 spreads, 10 animations (spread_N = one still frame, turn_N = spread N -> N+1, played backwards for
the previous page, open / close / fade_N for the cover). Frames are 1x PNGs in book/frames.
