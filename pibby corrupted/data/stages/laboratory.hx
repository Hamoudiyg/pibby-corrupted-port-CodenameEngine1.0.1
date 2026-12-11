import flixel.FlxSprite;

var labSpr:FlxSprite;

function create() {
	labSpr = new FlxSprite(-150, -300, Paths.image("backgrounds/finnbg/laboratory"));
	labSpr.scale.set(1.2, 1.2);
	labSpr.updateHitbox();
	add(labSpr);
}