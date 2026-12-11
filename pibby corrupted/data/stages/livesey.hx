import flixel.FlxSprite;

var barrel:FlxSprite;
var photo:FlxSprite;
var ramka:FlxSprite;

function create() {
	var boat = new FlxSprite(0, 0, Paths.image("backgrounds/ivashkaBG/first_song/boat"));
	add(boat);

	barrel = new FlxSprite(950, 1314, Paths.image("backgrounds/ivashkaBG/first_song/barrel"));
	add(barrel);

	var candle = new FlxSprite(1510, 1765, Paths.image("backgrounds/ivashkaBG/first_song/candle"));
	add(candle);

	photo = new FlxSprite(610, 250, Paths.image("backgrounds/ivashkaBG/first_song/photo"));
	photo.visible = false;
	add(photo);

	ramka = new FlxSprite(0, 0, Paths.image("backgrounds/ivashkaBG/first_song/ramka"));
	ramka.visible = false;
	add(ramka);
}

function postCreate() {
	if (barrel != null && dadGroup != null) {
		var dadIdx = members.indexOf(dadGroup);
		if (dadIdx >= 0) {
			remove(barrel, false);
			insert(dadIdx + 1, barrel);
		}
	}

	var barrelIdx = barrel != null ? members.indexOf(barrel) : -1;
	if (barrelIdx >= 0) {
		if (gfGroup != null) {
			remove(gfGroup, false);
			insert(barrelIdx + 1, gfGroup);
		}
		if (boyfriendGroup != null) {
			remove(boyfriendGroup, false);
			insert(barrelIdx + 2, boyfriendGroup);
		}
	}
}